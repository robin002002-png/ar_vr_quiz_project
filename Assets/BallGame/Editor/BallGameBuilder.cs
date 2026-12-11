using System.Collections.Generic;
using System.IO;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.SceneManagement;
using Node = BallGame.EditorTools.MayaAsciiReader.Node;

namespace BallGame.EditorTools
{
    /// <summary>
    /// Menu: Tools > Ball Game > Build Game.
    /// Reads Assets/Level1.ma, Level2.ma, Level3.ma and creates the MainMenu + Level1..3 scenes,
    /// with physics, game logic, materials and Build Settings already set up.
    /// </summary>
    public static class BallGameBuilder
    {
        const string Root = "Assets/BallGame";
        const string SceneDir = Root + "/Scenes";
        const string MatDir = Root + "/Materials";
        const string MeshDir = Root + "/Generated";

        static readonly Dictionary<string, Material> materials = new Dictionary<string, Material>();

        // ---- Difficulty tuning (change these, then run Tools > Ball Game > Build Game) ----
        /// <summary>Ball size compared to the Maya model (1 = original).</summary>
        public const float BallScale = 0.6f;
        /// <summary>Red bar length compared to the Maya model (1 = original).</summary>
        public const float RedBarLength = 0.45f;
        /// <summary>Spinner speed in degrees per second for Level 1; each later level adds SpinnerSpeedPerLevel.</summary>
        public const float SpinnerSpeed = 45f;
        public const float SpinnerSpeedPerLevel = 10f;

        const string SettingsStampPath = MeshDir + "/BuildSettings.txt";
        /// <summary>Text describing the tuning values; the scenes are rebuilt automatically when it changes.</summary>
        public static string SettingsStamp =>
            System.FormattableString.Invariant($"ball={BallScale} bar={RedBarLength} spin={SpinnerSpeed}+{SpinnerSpeedPerLevel} v2");
        public static bool ScenesAreUpToDate =>
            File.Exists(MenuScenePath) && File.Exists(SettingsStampPath) && File.ReadAllText(SettingsStampPath).Trim() == SettingsStamp;

        [MenuItem("Tools/Ball Game/Build Game (scenes from Level1-3.ma)", priority = 0)]
        public static void BuildGame()
        {
            if (!EditorSceneManager.SaveCurrentModifiedScenesIfUserWantsTo()) return;

            Directory.CreateDirectory(SceneDir);
            Directory.CreateDirectory(MatDir);
            Directory.CreateDirectory(MeshDir);
            materials.Clear();

            var scenes = new List<EditorBuildSettingsScene>();
            try
            {
                EditorUtility.DisplayProgressBar("Ball Game", "Main menu", 0f);
                scenes.Add(new EditorBuildSettingsScene(BuildMenuScene(), true));

                for (int level = 1; level <= GameManager.TotalLevels; level++)
                {
                    EditorUtility.DisplayProgressBar("Ball Game", "Level " + level, level / 4f);
                    string ma = $"Assets/Level{level}.ma";
                    if (!File.Exists(ma))
                    {
                        Debug.LogError($"[Ball Game] Missing {ma}");
                        continue;
                    }
                    scenes.Add(new EditorBuildSettingsScene(BuildLevelScene(level, ma), true));
                }
            }
            finally
            {
                EditorUtility.ClearProgressBar();
            }

            EditorBuildSettings.scenes = scenes.ToArray();
            File.WriteAllText(SettingsStampPath, SettingsStamp);
            AssetDatabase.SaveAssets();
            AssetDatabase.Refresh();
            if (!Application.isBatchMode) EditorSceneManager.OpenScene(MenuScenePath);
            UseMenuAsPlayStartScene();
            Debug.Log("[Ball Game] Done! MainMenu, Level1, Level2, Level3 created and added to Build Settings. Press Play.");
        }

        public const string MenuScenePath = SceneDir + "/MainMenu.unity";

        /// <summary>Press Play in any scene and the game starts from the main menu.</summary>
        public static void UseMenuAsPlayStartScene()
        {
            var menu = AssetDatabase.LoadAssetAtPath<SceneAsset>(MenuScenePath);
            if (menu != null) EditorSceneManager.playModeStartScene = menu;
        }

        /// <summary>Command line entry point (Unity -batchmode -executeMethod ...).</summary>
        public static void BuildGameBatch()
        {
            BuildGame();
            BuildWindowsPlayer();
        }

        [MenuItem("Tools/Ball Game/Build Windows Game (Build/BallMaze.exe)", priority = 2)]
        public static void BuildWindowsPlayer()
        {
            if (!File.Exists(MenuScenePath)) BuildGame();
            var options = new BuildPlayerOptions
            {
                scenes = new[] { MenuScenePath, SceneDir + "/Level1.unity", SceneDir + "/Level2.unity", SceneDir + "/Level3.unity" },
                locationPathName = "Build/BallMaze.exe",
                target = BuildTarget.StandaloneWindows64,
                options = BuildOptions.None,
            };
            var report = BuildPipeline.BuildPlayer(options);
            Debug.Log($"[Ball Game] Windows build: {report.summary.result}, {report.summary.totalErrors} error(s) -> {options.locationPathName}");
            if (Application.isBatchMode && report.summary.result != UnityEditor.Build.Reporting.BuildResult.Succeeded)
                EditorApplication.Exit(1);
        }

        [MenuItem("Tools/Ball Game/Open Main Menu Scene", priority = 1)]
        public static void OpenMenu()
        {
            if (EditorSceneManager.SaveCurrentModifiedScenesIfUserWantsTo())
                EditorSceneManager.OpenScene(MenuScenePath);
        }

        // ------------------------------------------------------------------ scenes

        static string BuildMenuScene()
        {
            var scene = EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);
            var cam = CreateCamera();
            cam.transform.SetPositionAndRotation(new Vector3(0, 1, -10), Quaternion.identity);
            new GameObject("Main Menu").AddComponent<MainMenu>();
            string path = SceneDir + "/MainMenu.unity";
            EditorSceneManager.SaveScene(scene, path);
            return path;
        }

        static string BuildLevelScene(int level, string maPath)
        {
            var maya = MayaAsciiReader.Load(File.ReadAllText(maPath));
            var scene = EditorSceneManager.NewScene(NewSceneSetup.EmptyScene, NewSceneMode.Single);

            // Lighting
            RenderSettings.ambientMode = AmbientMode.Flat;
            RenderSettings.ambientLight = new Color(0.45f, 0.47f, 0.52f);
            var sun = new GameObject("Sun").AddComponent<Light>();
            sun.type = LightType.Directional;
            sun.intensity = 1.3f;
            sun.shadows = LightShadows.Soft;
            sun.transform.rotation = Quaternion.Euler(55f, -35f, 0f);

            // Mesh container asset for this level
            string meshPath = $"{MeshDir}/Level{level}_Meshes.asset";
            AssetDatabase.DeleteAsset(meshPath);
            Object meshContainer = null;

            // Level geometry (everything under the "LevelN" root transform)
            var created = new Dictionary<string, GameObject>();
            GameObject levelRoot = null;
            foreach (var n in maya.Nodes)
            {
                if (n.Type != "transform" || n.IsDefault) continue;
                bool isRoot = n.Parent == null && n.Name.StartsWith("Level");
                if (!isRoot && (n.Parent == null || !created.ContainsKey(n.Parent))) continue;

                var go = new GameObject(n.Name);
                if (!isRoot) go.transform.SetParent(created[n.Parent].transform, false);
                else levelRoot = go;
                go.transform.localPosition = Mirror(n.T);
                go.transform.localRotation = MirrorRotation(MayaRotation(n.R));
                go.transform.localScale = n.S;
                created[n.Name] = go;
            }
            if (levelRoot == null)
            {
                Debug.LogError($"[Ball Game] No 'Level' root transform found in {maPath}");
                return SaveLevel(scene, level);
            }

            // Meshes
            foreach (var n in maya.Nodes)
            {
                if (n.Type != "mesh" || n.Intermediate || n.Parent == null || !created.TryGetValue(n.Parent, out var go)) continue;
                var mesh = BuildMesh(n, go.name);
                if (mesh == null) continue;
                if (meshContainer == null) { AssetDatabase.CreateAsset(mesh, meshPath); meshContainer = mesh; }
                else AssetDatabase.AddObjectToAsset(mesh, meshContainer);

                go.AddComponent<MeshFilter>().sharedMesh = mesh;
                var mr = go.AddComponent<MeshRenderer>();
                string matName = maya.MaterialOf(n);
                var matNode = matName != null ? maya.Find(matName) : null;
                mr.sharedMaterial = GetMaterial(matName ?? "Default_MAT", matNode != null ? matNode.Color : Color.gray);
            }

            // Game logic
            BallController ball = null;
            Renderer floor = null;
            int spinnerIndex = 0;
            foreach (var go in created.Values)
            {
                string name = go.name;
                if (name == "Floor")
                {
                    floor = go.GetComponent<Renderer>();
                    AddMeshCollider(go);
                }
                else if (name.StartsWith("Wall_") || name.StartsWith("Pillar_"))
                {
                    AddMeshCollider(go);
                }
                else if (name == "Ball")
                {
                    // smaller ball: shrink it and lower it so it still sits on the floor
                    float radius = go.GetComponent<MeshFilter>().sharedMesh.bounds.extents.y;
                    go.transform.localScale *= BallScale;
                    go.transform.position = new Vector3(go.transform.position.x, radius * BallScale + 0.02f, go.transform.position.z);
                    ball = SetupBall(go);
                }
                else if (name == "Goal")
                {
                    var box = AddBox(go, true);
                    if (box != null) box.size += new Vector3(0.1f, 0.1f, 0.1f);
                    go.AddComponent<Goal>();
                }
                else if (name.StartsWith("Gate_"))
                {
                    var box = AddBox(go, true);
                    if (box != null)
                    {
                        // tall, slightly thicker trigger so the ball always "passes" the yellow bar
                        float bottom = -go.transform.position.y;
                        box.center = new Vector3(box.center.x, (bottom + 1.2f) * 0.5f, box.center.z);
                        box.size = new Vector3(Mathf.Max(box.size.x, 0.5f), 1.2f - bottom, Mathf.Max(box.size.z, 0.5f));
                    }
                    go.AddComponent<Checkpoint>();
                }
                else if (name.StartsWith("Spinner_") && name.EndsWith("_Bar"))
                {
                    // shorter red bar (it is long along its local X axis)
                    var s = go.transform.localScale;
                    go.transform.localScale = new Vector3(s.x * RedBarLength, s.y, s.z);
                    AddBox(go, false);
                    go.AddComponent<Hazard>();
                }
                else if (name.StartsWith("Spinner_") && name.EndsWith("_Hub"))
                {
                    AddBox(go, false);
                }
                else if (name.StartsWith("Spinner_"))
                {
                    var rb = go.AddComponent<Rigidbody>();
                    rb.isKinematic = true;
                    rb.interpolation = RigidbodyInterpolation.Interpolate;
                    var spin = go.AddComponent<Spinner>();
                    spin.degreesPerSecond = (SpinnerSpeed + SpinnerSpeedPerLevel * (level - 1)) * (spinnerIndex++ % 2 == 0 ? 1f : -1f);
                }
            }

            // Camera, taken from the Maya preview camera's angle and auto-fitted to the floor
            var cam = CreateCamera();
            var camNode = maya.Find("Preview_CAM1");
            Quaternion camRot = Quaternion.Euler(55f, 180f, 0f);
            if (camNode != null)
            {
                Quaternion q = WorldMayaRotation(maya, camNode);
                Vector3 fwd = Mirror(q * Vector3.back), up = Mirror(q * Vector3.up);
                camRot = Quaternion.LookRotation(fwd, up);
            }
            cam.transform.rotation = camRot;
            cam.fieldOfView = 45f;
            var fit = cam.gameObject.AddComponent<LevelCamera>();
            fit.focus = floor;
            if (floor != null)
            {
                fit.Fit();
            }

            // Manager
            var gm = new GameObject("Game Manager").AddComponent<GameManager>();
            gm.levelNumber = level;
            gm.ball = ball;
            if (ball == null) Debug.LogError($"[Ball Game] No 'Ball' object found in {maPath}");

            return SaveLevel(scene, level);
        }

        static string SaveLevel(Scene scene, int level)
        {
            string path = $"{SceneDir}/Level{level}.unity";
            EditorSceneManager.SaveScene(scene, path);
            return path;
        }

        static Camera CreateCamera()
        {
            var go = new GameObject("Main Camera");
            go.tag = "MainCamera";
            var cam = go.AddComponent<Camera>();
            cam.clearFlags = CameraClearFlags.SolidColor;
            cam.backgroundColor = new Color(0.09f, 0.11f, 0.17f);
            cam.nearClipPlane = 0.1f;
            cam.farClipPlane = 200f;
            go.AddComponent<AudioListener>();
            return cam;
        }

        // ------------------------------------------------------------------ physics helpers

        static BallController SetupBall(GameObject go)
        {
            var mf = go.GetComponent<MeshFilter>();
            var sphere = go.AddComponent<SphereCollider>();
            if (mf != null)
            {
                var b = mf.sharedMesh.bounds;
                sphere.center = b.center;
                sphere.radius = Mathf.Max(b.extents.x, b.extents.y, b.extents.z);
            }
            string pmPath = MatDir + "/Ball_Physics.asset";
            var pm = AssetDatabase.LoadAssetAtPath<PhysicsMaterial>(pmPath);
            if (pm == null)
            {
                pm = new PhysicsMaterial("Ball_Physics") { bounciness = 0.15f, dynamicFriction = 0.6f, staticFriction = 0.6f };
                AssetDatabase.CreateAsset(pm, pmPath);
            }
            sphere.sharedMaterial = pm;

            var rb = go.AddComponent<Rigidbody>();
            rb.mass = 1f;
            rb.linearDamping = 0.3f;
            rb.angularDamping = 0.5f;
            rb.interpolation = RigidbodyInterpolation.Interpolate;
            rb.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;

            go.tag = "Player";
            return go.AddComponent<BallController>();
        }

        static void AddMeshCollider(GameObject go)
        {
            var mf = go.GetComponent<MeshFilter>();
            if (mf != null) go.AddComponent<MeshCollider>().sharedMesh = mf.sharedMesh;
        }

        static BoxCollider AddBox(GameObject go, bool trigger)
        {
            var mf = go.GetComponent<MeshFilter>();
            var box = go.AddComponent<BoxCollider>();
            if (mf != null)
            {
                box.center = mf.sharedMesh.bounds.center;
                box.size = mf.sharedMesh.bounds.size;
            }
            box.isTrigger = trigger;
            return box;
        }

        // ------------------------------------------------------------------ materials

        static Material GetMaterial(string name, Color color)
        {
            if (materials.TryGetValue(name, out var cached)) return cached;

            string path = $"{MatDir}/{name}.mat";
            var shader = Shader.Find("Universal Render Pipeline/Lit") ?? Shader.Find("Standard");
            var mat = AssetDatabase.LoadAssetAtPath<Material>(path);
            if (mat == null)
            {
                mat = new Material(shader);
                AssetDatabase.CreateAsset(mat, path);
            }
            else mat.shader = shader;

            mat.SetColor("_BaseColor", color);
            mat.SetColor("_Color", color);
            mat.SetFloat("_Smoothness", name.StartsWith("Ball") ? 0.8f : 0.25f);

            // make the gameplay colors glow a little so they read clearly
            if (name.StartsWith("Goal") || name.StartsWith("Gate") || name.StartsWith("Spinner"))
            {
                mat.EnableKeyword("_EMISSION");
                mat.globalIlluminationFlags = MaterialGlobalIlluminationFlags.None;
                mat.SetColor("_EmissionColor", color * 0.35f);
            }
            EditorUtility.SetDirty(mat);
            materials[name] = mat;
            return mat;
        }

        // ------------------------------------------------------------------ Maya -> Unity conversion
        // Maya is right-handed, Unity left-handed: mirror X (same as Unity's FBX importer).

        static Vector3 Mirror(Vector3 v) => new Vector3(-v.x, v.y, v.z);
        static Quaternion MirrorRotation(Quaternion q) => new Quaternion(q.x, -q.y, -q.z, q.w);

        // Maya default rotate order XYZ: X applied first, then Y, then Z.
        static Quaternion MayaRotation(Vector3 euler) =>
            Quaternion.AngleAxis(euler.z, Vector3.forward) *
            Quaternion.AngleAxis(euler.y, Vector3.up) *
            Quaternion.AngleAxis(euler.x, Vector3.right);

        static Quaternion WorldMayaRotation(MayaAsciiReader maya, Node n)
        {
            Quaternion q = Quaternion.identity;
            for (var cur = n; cur != null; cur = cur.Parent != null ? maya.Find(cur.Parent) : null)
                q = MayaRotation(cur.R) * q;
            return q;
        }

        static Mesh BuildMesh(Node n, string name)
        {
            int vCount = n.Verts.Count / 3;
            if (vCount == 0 || n.Faces.Count == 0) return null;

            // vertex index lists per polygon (Maya faces reference edges; negative = reversed edge)
            var polys = new List<int[]>();
            foreach (var f in n.Faces)
            {
                var poly = new int[f.Length];
                for (int i = 0; i < f.Length; i++)
                {
                    int e = f[i];
                    poly[i] = e >= 0 ? n.Edges[e * 3] : n.Edges[(-e - 1) * 3 + 1];
                }
                polys.Add(poly);
            }

            var pos = new Vector3[vCount];
            for (int i = 0; i < vCount; i++)
                pos[i] = Mirror(new Vector3(n.Verts[i * 3], n.Verts[i * 3 + 1], n.Verts[i * 3 + 2]));

            // face normals (winding is reversed because of the mirror)
            var faceNormals = new Vector3[polys.Count];
            var facesOfVertex = new List<int>[vCount];
            for (int f = 0; f < polys.Count; f++)
            {
                var p = polys[f];
                Vector3 sum = Vector3.zero;
                for (int i = 1; i + 1 < p.Length; i++)
                    sum += Vector3.Cross(pos[p[i + 1]] - pos[p[0]], pos[p[i]] - pos[p[0]]);
                faceNormals[f] = sum.normalized;
                foreach (int v in p) (facesOfVertex[v] ??= new List<int>()).Add(f);
            }

            // split vertices per face and smooth normals across faces under 50 degrees apart
            float cosLimit = Mathf.Cos(50f * Mathf.Deg2Rad);
            var verts = new List<Vector3>();
            var normals = new List<Vector3>();
            var tris = new List<int>();
            for (int f = 0; f < polys.Count; f++)
            {
                var p = polys[f];
                int baseIndex = verts.Count;
                foreach (int v in p)
                {
                    Vector3 nrm = Vector3.zero;
                    foreach (int other in facesOfVertex[v])
                        if (Vector3.Dot(faceNormals[other], faceNormals[f]) >= cosLimit) nrm += faceNormals[other];
                    verts.Add(pos[v]);
                    normals.Add(nrm.sqrMagnitude > 0 ? nrm.normalized : faceNormals[f]);
                }
                for (int i = 1; i + 1 < p.Length; i++)
                {
                    tris.Add(baseIndex);
                    tris.Add(baseIndex + i + 1);
                    tris.Add(baseIndex + i);
                }
            }

            var mesh = new Mesh { name = name };
            if (verts.Count > 65000) mesh.indexFormat = IndexFormat.UInt32;
            mesh.SetVertices(verts);
            mesh.SetNormals(normals);
            mesh.SetTriangles(tris, 0);
            mesh.RecalculateBounds();
            return mesh;
        }
    }
}
