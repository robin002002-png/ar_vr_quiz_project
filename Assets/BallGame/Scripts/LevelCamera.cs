using UnityEngine;

namespace BallGame
{
    /// <summary>Places the camera so the whole level floor fits on screen, for any window size.</summary>
    [RequireComponent(typeof(Camera))]
    public class LevelCamera : MonoBehaviour
    {
        public Renderer focus;
        public float padding = 1.12f;

        Camera cam;
        float lastAspect = -1f;

        void Awake()
        {
            cam = GetComponent<Camera>();
            Fit();
        }

        void LateUpdate()
        {
            if (!Mathf.Approximately(cam.aspect, lastAspect)) Fit();
        }

        public void Fit()
        {
            if (cam == null) cam = GetComponent<Camera>();
            if (focus == null) return;
            lastAspect = cam.aspect;

            Bounds b = focus.bounds;
            b.SetMinMax(b.min, new Vector3(b.max.x, b.max.y + 1f, b.max.z)); // include wall height

            Quaternion inv = Quaternion.Inverse(transform.rotation);
            float tanV = Mathf.Tan(cam.fieldOfView * 0.5f * Mathf.Deg2Rad);
            float tanH = tanV * cam.aspect;
            float dist = 0f;
            for (int i = 0; i < 8; i++)
            {
                Vector3 corner = new Vector3(
                    (i & 1) == 0 ? b.min.x : b.max.x,
                    (i & 2) == 0 ? b.min.y : b.max.y,
                    (i & 4) == 0 ? b.min.z : b.max.z);
                Vector3 p = inv * (corner - b.center);
                dist = Mathf.Max(dist, Mathf.Abs(p.x) * padding / tanH - p.z, Mathf.Abs(p.y) * padding / tanV - p.z);
            }
            transform.position = b.center - transform.forward * dist;
        }
    }
}
