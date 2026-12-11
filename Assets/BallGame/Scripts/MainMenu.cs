using UnityEngine;
using UnityEngine.SceneManagement;

namespace BallGame
{
    /// <summary>Start screen with the Play button.</summary>
    public class MainMenu : MonoBehaviour
    {
        void Start()
        {
            var canvas = UIKit.CreateCanvas("Menu");
            var root = canvas.transform;

            UIKit.CreatePanel(root, new Color(0.07f, 0.1f, 0.18f, 1f));

            var title = UIKit.CreateText(root, "BALL MAZE", 150, new Color(1f, 0.86f, 0.1f));
            UIKit.SetRect(title, new Vector2(0.5f, 0.5f), new Vector2(0.5f, 0.5f), new Vector2(0, 300), new Vector2(1400, 200));

            var rules = UIKit.CreateText(root,
                "Roll the ball with WASD / Arrow keys\n" +
                "Green box = finish the level\n" +
                "Yellow bar = checkpoint\n" +
                "Red bar = back to checkpoint  (3 hits = back to Level 1)",
                38, Color.white);
            UIKit.SetRect(rules, new Vector2(0.5f, 0.5f), new Vector2(0.5f, 0.5f), new Vector2(0, 90), new Vector2(1400, 220));

            var play = UIKit.CreateButton(root, "PLAY", new Vector2(0, -130), new Color(0.15f, 0.65f, 0.25f),
                () => SceneManager.LoadScene(GameManager.LevelScene(1)));
            UIKit.CreateButton(root, "QUIT", new Vector2(0, -270), new Color(0.7f, 0.2f, 0.2f), Quit);

            play.Select();
        }

        static void Quit()
        {
#if UNITY_EDITOR
            UnityEditor.EditorApplication.isPlaying = false;
#else
            Application.Quit();
#endif
        }
    }
}
