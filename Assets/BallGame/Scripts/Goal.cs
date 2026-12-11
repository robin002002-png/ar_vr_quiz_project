using UnityEngine;

namespace BallGame
{
    /// <summary>Green box. Touching it finishes the level.</summary>
    public class Goal : MonoBehaviour
    {
        void OnTriggerEnter(Collider other)
        {
            if (other.GetComponentInParent<BallController>() != null && GameManager.Instance != null)
                GameManager.Instance.OnGoalReached();
        }

        void Update() => transform.Rotate(0f, 40f * Time.deltaTime, 0f, Space.World);
    }
}
