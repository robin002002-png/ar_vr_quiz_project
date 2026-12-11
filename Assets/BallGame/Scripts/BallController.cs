using UnityEngine;
using UnityEngine.InputSystem;

namespace BallGame
{
    /// <summary>Rolls the ball with WASD / arrow keys / gamepad stick, relative to the camera view.</summary>
    [RequireComponent(typeof(Rigidbody))]
    public class BallController : MonoBehaviour
    {
        public float acceleration = 14f;
        public float maxSpeed = 4f;

        Rigidbody rb;
        Camera cam;
        bool frozen;

        void Awake()
        {
            rb = GetComponent<Rigidbody>();
        }

        void FixedUpdate()
        {
            if (frozen) return;

            Vector2 input = ReadInput();
            if (input.sqrMagnitude < 0.0001f) return;

            if (cam == null) cam = Camera.main;
            Vector3 forward = Vector3.forward, right = Vector3.right;
            if (cam != null)
            {
                forward = Vector3.ProjectOnPlane(cam.transform.forward, Vector3.up).normalized;
                right = Vector3.ProjectOnPlane(cam.transform.right, Vector3.up).normalized;
            }

            Vector3 dir = forward * input.y + right * input.x;
            rb.AddForce(dir * acceleration, ForceMode.Acceleration);

            Vector3 v = rb.linearVelocity;
            Vector3 flat = new Vector3(v.x, 0f, v.z);
            if (flat.magnitude > maxSpeed)
            {
                flat = flat.normalized * maxSpeed;
                rb.linearVelocity = new Vector3(flat.x, v.y, flat.z);
            }
        }

        static Vector2 ReadInput()
        {
            Vector2 v = Vector2.zero;
            var k = Keyboard.current;
            if (k != null)
            {
                if (k.wKey.isPressed || k.upArrowKey.isPressed) v.y += 1;
                if (k.sKey.isPressed || k.downArrowKey.isPressed) v.y -= 1;
                if (k.dKey.isPressed || k.rightArrowKey.isPressed) v.x += 1;
                if (k.aKey.isPressed || k.leftArrowKey.isPressed) v.x -= 1;
            }
            var g = Gamepad.current;
            if (g != null) v += g.leftStick.ReadValue();
            return Vector2.ClampMagnitude(v, 1f);
        }

        /// <summary>Stops the ball and ignores input (true), or gives control back (false).</summary>
        public void Freeze(bool freeze)
        {
            frozen = freeze;
            if (freeze)
            {
                if (!rb.isKinematic)
                {
                    rb.linearVelocity = Vector3.zero;
                    rb.angularVelocity = Vector3.zero;
                }
                rb.isKinematic = true;
            }
            else
            {
                rb.isKinematic = false;
                rb.linearVelocity = Vector3.zero;
                rb.angularVelocity = Vector3.zero;
            }
        }

        public void Teleport(Vector3 position)
        {
            if (!rb.isKinematic)
            {
                rb.linearVelocity = Vector3.zero;
                rb.angularVelocity = Vector3.zero;
            }
            rb.position = position;
            transform.position = position;
        }

        void OnCollisionEnter(Collision collision)
        {
            if (collision.collider.GetComponent<Hazard>() != null && GameManager.Instance != null)
                GameManager.Instance.OnHazardHit();
        }
    }
}
