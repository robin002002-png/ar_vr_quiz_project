using UnityEngine;

namespace BallGame
{
    /// <summary>Yellow bar. When the ball passes it, it becomes the respawn point.</summary>
    public class Checkpoint : MonoBehaviour
    {
        static readonly Color ReachedColor = new Color(1f, 1f, 0.55f);
        bool reached;

        void OnTriggerEnter(Collider other)
        {
            if (reached || other.GetComponentInParent<BallController>() == null || GameManager.Instance == null) return;
            if (!GameManager.Instance.SetCheckpoint(this)) return;
            reached = true;

            var rend = GetComponent<Renderer>();
            if (rend != null)
            {
                var mat = rend.material; // per-object copy
                if (mat.HasProperty("_BaseColor")) mat.SetColor("_BaseColor", ReachedColor);
                if (mat.HasProperty("_EmissionColor"))
                {
                    mat.EnableKeyword("_EMISSION");
                    mat.SetColor("_EmissionColor", new Color(1f, 0.85f, 0.1f) * 2f);
                }
            }
        }

        public Vector3 GetRespawnPoint(float height) => new Vector3(transform.position.x, height, transform.position.z);
    }
}
