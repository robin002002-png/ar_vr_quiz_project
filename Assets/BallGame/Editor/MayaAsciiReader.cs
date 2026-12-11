using System.Collections.Generic;
using System.Globalization;
using System.Text;
using UnityEngine;

namespace BallGame.EditorTools
{
    /// <summary>
    /// Minimal reader for Maya ASCII (.ma) files: transforms, polygon meshes, lambert/blinn colors and
    /// shading assignments. Enough to rebuild the level files without Maya installed.
    /// </summary>
    public class MayaAsciiReader
    {
        public class Node
        {
            public string Name, Type, Parent;
            public bool IsDefault;          // created with -s (persp/top/front/side cameras)
            public Vector3 T, R, S = Vector3.one;
            public bool Intermediate;
            public Color Color = new Color(0.5f, 0.5f, 0.5f);
            public readonly List<float> Verts = new List<float>();
            public readonly List<int> Edges = new List<int>();
            public readonly List<int[]> Faces = new List<int[]>();
        }

        public readonly List<Node> Nodes = new List<Node>();
        public readonly Dictionary<string, Node> ByName = new Dictionary<string, Node>();
        readonly Dictionary<string, string> shapeToSG = new Dictionary<string, string>();
        readonly Dictionary<string, string> sgToMaterial = new Dictionary<string, string>();

        struct Tok { public string S; public bool Quoted; }

        public static MayaAsciiReader Load(string text)
        {
            var r = new MayaAsciiReader();
            Node current = null;
            foreach (var stmt in SplitStatements(text))
            {
                var toks = Tokenize(stmt);
                if (toks.Count == 0) continue;
                switch (toks[0].S)
                {
                    case "createNode": current = r.CreateNode(toks); break;
                    case "setAttr": if (current != null) SetAttr(current, toks); break;
                    case "connectAttr": r.Connect(toks); break;
                    case "select": current = null; break;
                }
            }
            return r;
        }

        public string MaterialOf(Node shape)
        {
            return shapeToSG.TryGetValue(shape.Name, out var sg) && sgToMaterial.TryGetValue(sg, out var mat) ? mat : null;
        }

        public Node Find(string name) => ByName.TryGetValue(name, out var n) ? n : null;

        // ------------------------------------------------------------------

        Node CreateNode(List<Tok> t)
        {
            var n = new Node { Type = t.Count > 1 ? t[1].S : "" };
            for (int i = 2; i < t.Count; i++)
            {
                if (t[i].S == "-n" && i + 1 < t.Count) n.Name = t[++i].S;
                else if (t[i].S == "-p" && i + 1 < t.Count) n.Parent = LastPathPart(t[++i].S);
                else if (t[i].S == "-s" && !t[i].Quoted) n.IsDefault = true;
            }
            if (string.IsNullOrEmpty(n.Name)) return null;
            Nodes.Add(n);
            ByName[n.Name] = n;
            return n;
        }

        void Connect(List<Tok> t)
        {
            if (t.Count < 3) return;
            string src = t[1].S, dst = t[2].S;
            int iog = src.IndexOf(".iog");
            if (iog > 0 && dst.EndsWith(".dsm"))
            {
                string shape = LastPathPart(src.Substring(0, iog));
                string sg = LastPathPart(dst.Substring(0, dst.Length - 4));
                if (!shapeToSG.ContainsKey(shape)) shapeToSG[shape] = sg;
            }
            else if (src.EndsWith(".oc") && dst.EndsWith(".ss"))
            {
                sgToMaterial[LastPathPart(dst.Substring(0, dst.Length - 3))] = LastPathPart(src.Substring(0, src.Length - 3));
            }
        }

        static void SetAttr(Node n, List<Tok> t)
        {
            int a = -1;
            for (int i = 1; i < t.Count; i++)
                if (t[i].Quoted && t[i].S.StartsWith(".")) { a = i; break; }
            if (a < 0) return;

            string attr = t[a].S;
            int start = 0;
            int br = attr.IndexOf('[');
            if (br >= 0)
            {
                string range = attr.Substring(br + 1, attr.IndexOf(']') - br - 1);
                int colon = range.IndexOf(':');
                int.TryParse(colon >= 0 ? range.Substring(0, colon) : range, out start);
                attr = attr.Substring(0, br);
            }

            var vals = new List<string>();
            for (int i = a + 1; i < t.Count; i++)
            {
                if (!t[i].Quoted && t[i].S == "-type") { i++; continue; }
                vals.Add(t[i].S);
            }

            switch (attr)
            {
                case ".t": n.T = Vec(vals, n.T); break;
                case ".r": n.R = Vec(vals, n.R); break;
                case ".s": n.S = Vec(vals, n.S); break;
                case ".io": n.Intermediate = vals.Count > 0 && vals[0] == "yes"; break;
                case ".c":
                    if (vals.Count >= 3) n.Color = new Color(F(vals[0]), F(vals[1]), F(vals[2]));
                    break;
                case ".vt": Place(n.Verts, start * 3, vals, F); break;
                case ".ed": Place(n.Edges, start * 3, vals, I); break;
                case ".fc": ReadFaces(n, vals); break;
            }
        }

        static void ReadFaces(Node n, List<string> v)
        {
            int i = 0;
            while (i < v.Count)
            {
                string k = v[i++];
                if (k == "f" || k == "h")
                {
                    int count = I(v[i++]);
                    var face = new int[count];
                    for (int j = 0; j < count; j++) face[j] = I(v[i++]);
                    if (k == "f") n.Faces.Add(face); // holes ("h") are ignored
                }
                else if (k == "mu" || k == "mc")
                {
                    i++; // uv/color set index
                    int count = I(v[i++]);
                    i += count;
                }
                else if (k == "fc" || k == "mf")
                {
                    int count = I(v[i++]);
                    i += count;
                }
            }
        }

        static void Place<T>(List<T> list, int offset, List<string> vals, System.Func<string, T> parse)
        {
            while (list.Count < offset) list.Add(default);
            for (int i = 0; i < vals.Count; i++)
            {
                T value = parse(vals[i]);
                if (offset + i < list.Count) list[offset + i] = value;
                else list.Add(value);
            }
        }

        static Vector3 Vec(List<string> v, Vector3 fallback) =>
            v.Count >= 3 ? new Vector3(F(v[0]), F(v[1]), F(v[2])) : fallback;

        static float F(string s) => float.Parse(s, NumberStyles.Float, CultureInfo.InvariantCulture);
        static int I(string s) => int.Parse(s, NumberStyles.Integer, CultureInfo.InvariantCulture);

        static string LastPathPart(string s)
        {
            int bar = s.LastIndexOf('|');
            return bar >= 0 ? s.Substring(bar + 1) : s;
        }

        static IEnumerable<string> SplitStatements(string text)
        {
            var sb = new StringBuilder();
            bool inQuote = false, lineStart = true;
            for (int i = 0; i < text.Length; i++)
            {
                char c = text[i];
                if (!inQuote && lineStart && c == '/' && i + 1 < text.Length && text[i + 1] == '/')
                {
                    while (i < text.Length && text[i] != '\n') i++; // comment line
                    continue;
                }
                lineStart = c == '\n' || (lineStart && (c == ' ' || c == '\t' || c == '\r'));

                if (inQuote && c == '\\' && i + 1 < text.Length) { sb.Append(c).Append(text[++i]); continue; }
                if (c == '"') inQuote = !inQuote;
                if (c == ';' && !inQuote)
                {
                    yield return sb.ToString();
                    sb.Clear();
                    continue;
                }
                sb.Append(c);
            }
        }

        static List<Tok> Tokenize(string s)
        {
            var list = new List<Tok>();
            int i = 0;
            while (i < s.Length)
            {
                char c = s[i];
                if (char.IsWhiteSpace(c)) { i++; continue; }
                if (c == '"')
                {
                    var sb = new StringBuilder();
                    i++;
                    while (i < s.Length && s[i] != '"')
                    {
                        if (s[i] == '\\' && i + 1 < s.Length) i++;
                        sb.Append(s[i++]);
                    }
                    i++;
                    list.Add(new Tok { S = sb.ToString(), Quoted = true });
                }
                else
                {
                    int st = i;
                    while (i < s.Length && !char.IsWhiteSpace(s[i])) i++;
                    list.Add(new Tok { S = s.Substring(st, i - st), Quoted = false });
                }
            }
            return list;
        }
    }
}
