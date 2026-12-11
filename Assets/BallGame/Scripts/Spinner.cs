using UnityEngine;

namespace BallGame
{
    /// <summary>Rotates a spinner (red bar + hub) around its vertical axis.</summary>
    public class Spinner : MonoBehaviour
    {
        public float degreesPerSecond = 90f;
        Rigidbody rb;

        void Awake() => rb = GetComponent<Rigidbody>();

        void FixedUpdate()
        {
            Quaternion step = Quaternion.Euler(0f, degreesPerSecond * Time.fixedDeltaTime, 0f);
            if (rb != null) rb.MoveRotation(rb.rotation * step);
            else transform.rotation *= step;
        }
    }
}
