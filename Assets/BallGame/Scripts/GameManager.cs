using System.Collections;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

namespace BallGame
{
    /// <summary>
    /// Runs one level: checkpoints (yellow), red-bar hits, the goal (green), the HUD and the win screen.
    /// Rules:
    ///  - Green box  -> next level (after Level 3: YOU WIN).
    ///  - Yellow bar -> checkpoint; touching a red bar puts the ball back at the last yellow bar (or the start).
    ///  - Red bar touched 3 times in a level -> the game starts again from Level 1.
    /// </summary>
    public class GameManager : MonoBehaviour
    {
        public const int TotalLevels = 3;
        public const string MenuScene = "MainMenu";
        public static string LevelScene(int n) => "Level" + n;

        public static GameManager Instance { get; private set; }

        [Header("Level")]
        public int levelNumber = 1;
        public BallController ball;

        [Header("Rules")]
        [Tooltip("How many red-bar hits are allowed before the game goes back to Level 1.")]
        public int maxHits = 3;
        public float fallLimitY = -3f;

        enum State { Playing, Respawning, LevelComplete, GameOver, Won }

        static readonly Color Yellow = new Color(1f, 0.86f, 0.1f);
        static readonly Color Red = new Color(1f, 0.3f, 0.3f);
        static readonly Color Green = new Color(0.35f, 1f, 0.35f);

        State state = State.Playing;
        Vector3 startPoint;
        Checkpoint checkpoint;
        int hits;
        float invulnerableUntil;

        Text levelText, livesText, checkpointText, messageText;
        GameObject winPanel;
        Coroutine messageRoutine;

        void Awake()
        {
            Instance = this;
            if (ball == null) ball = FindAnyObjectByType<BallController>();
            startPoint = ball.transform.position;
            BuildHud();
            UpdateHud();
        }

        void OnDestroy()
        {
            if (Instance == this) Instance = null;
        }

        void Start() => ShowMessage("Level " + levelNumber, Color.white, 1.5f);

        void Update()
        {
            var kb = Keyboard.current;
            if (kb != null && kb.escapeKey.wasPressedThisFrame)
            {
                SceneManager.LoadScene(MenuScene);
                return;
            }

            if (state == State.Playing && ball.transform.position.y < fallLimitY)
            {
                ball.Teleport(RespawnPoint);
                ShowMessage("Fell off! Back to checkpoint", Color.white, 1.5f);
            }
        }

        Vector3 RespawnPoint => checkpoint != null ? checkpoint.GetRespawnPoint(startPoint.y) : startPoint;

        // ---------- called by level pieces ----------

        public bool SetCheckpoint(Checkpoint cp)
        {
            if (state != State.Playing) return false;
            checkpoint = cp;
            UpdateHud();
            ShowMessage("Checkpoint!", Yellow, 1.2f);
            return true;
        }

        public void OnHazardHit()
        {
            if (state != State.Playing || Time.time < invulnerableUntil) return;
            hits++;
            UpdateHud();
            if (hits >= maxHits) StartCoroutine(GameOverRoutine());
            else StartCoroutine(HitRoutine());
        }

        public void OnGoalReached()
        {
            if (state != State.Playing) return;
            if (levelNumber >= TotalLevels)
            {
                state = State.Won;
                ball.Freeze(true);
                ShowWinPanel();
            }
            else
            {
                StartCoroutine(NextLevelRoutine());
            }
        }

        // ---------- flow ----------

        IEnumerator HitRoutine()
        {
            state = State.Respawning;
            ball.Freeze(true);
            int left = maxHits - hits;
            ShowMessage($"Hit the red bar!\n{left} {(left == 1 ? "life" : "lives")} left", Red, 1.6f);
            yield return new WaitForSeconds(0.7f);
            ball.Teleport(RespawnPoint);
            ball.Freeze(false);
            invulnerableUntil = Time.time + 1f;
            state = State.Playing;
        }

        IEnumerator GameOverRoutine()
        {
            state = State.GameOver;
            ball.Freeze(true);
            ShowMessage($"You hit the red bar {maxHits} times!\nStarting again from Level 1", Red, 99f);
            yield return new WaitForSeconds(2.5f);
            SceneManager.LoadScene(LevelScene(1));
        }

        IEnumerator NextLevelRoutine()
        {
            state = State.LevelComplete;
            ball.Freeze(true);
            ShowMessage($"Level {levelNumber} Complete!", Green, 99f);
            yield return new WaitForSeconds(2f);
            SceneManager.LoadScene(LevelScene(levelNumber + 1));
        }

        // ---------- UI ----------

        void BuildHud()
        {
            var canvas = UIKit.CreateCanvas("HUD");
            var root = canvas.transform;

            levelText = UIKit.CreateText(root, "", 48, Color.white, TextAnchor.UpperLeft);
            UIKit.SetRect(levelText, new Vector2(0, 1), new Vector2(0, 1), new Vector2(330, -60), new Vector2(600, 70));

            livesText = UIKit.CreateText(root, "", 48, Red, TextAnchor.UpperRight);
            UIKit.SetRect(livesText, new Vector2(1, 1), new Vector2(1, 1), new Vector2(-330, -60), new Vector2(600, 70));

            checkpointText = UIKit.CreateText(root, "", 34, Yellow, TextAnchor.UpperLeft);
            UIKit.SetRect(checkpointText, new Vector2(0, 1), new Vector2(0, 1), new Vector2(330, -120), new Vector2(600, 50));

            var help = UIKit.CreateText(root, "Move: WASD / Arrow keys     Menu: Esc", 30, new Color(1, 1, 1, 0.8f), TextAnchor.LowerCenter);
            UIKit.SetRect(help, new Vector2(0.5f, 0), new Vector2(0.5f, 0), new Vector2(0, 45), new Vector2(1200, 50));

            messageText = UIKit.CreateText(root, "", 80, Color.white);
            UIKit.SetRect(messageText, new Vector2(0.5f, 0.5f), new Vector2(0.5f, 0.5f), new Vector2(0, 80), new Vector2(1600, 300));

            // Win screen (hidden until Level 3 is finished)
            var panel = UIKit.CreatePanel(root, new Color(0.05f, 0.08f, 0.15f, 0.88f));
            winPanel = panel.gameObject;
            var title = UIKit.CreateText(panel.transform, "YOU WIN!", 160, Green);
            UIKit.SetRect(title, new Vector2(0.5f, 0.5f), new Vector2(0.5f, 0.5f), new Vector2(0, 220), new Vector2(1400, 220));
            var sub = UIKit.CreateText(panel.transform, "You finished all 3 levels!", 54, Color.white);
            UIKit.SetRect(sub, new Vector2(0.5f, 0.5f), new Vector2(0.5f, 0.5f), new Vector2(0, 80), new Vector2(1400, 80));
            UIKit.CreateButton(panel.transform, "Play Again", new Vector2(0, -60), new Color(0.15f, 0.65f, 0.25f),
                () => SceneManager.LoadScene(LevelScene(1)));
            UIKit.CreateButton(panel.transform, "Main Menu", new Vector2(0, -200), new Color(0.25f, 0.35f, 0.6f),
                () => SceneManager.LoadScene(MenuScene));
            winPanel.SetActive(false);
        }

        void UpdateHud()
        {
            levelText.text = $"Level {levelNumber} / {TotalLevels}";
            livesText.text = $"Lives: {Mathf.Max(0, maxHits - hits)} / {maxHits}";
            checkpointText.text = checkpoint != null ? "Checkpoint saved" : "";
        }

        void ShowMessage(string text, Color color, float seconds)
        {
            if (messageRoutine != null) StopCoroutine(messageRoutine);
            messageRoutine = StartCoroutine(MessageRoutine(text, color, seconds));
        }

        IEnumerator MessageRoutine(string text, Color color, float seconds)
        {
            messageText.text = text;
            messageText.color = color;
            yield return new WaitForSeconds(seconds);
            messageText.text = "";
        }

        void ShowWinPanel()
        {
            if (messageRoutine != null) StopCoroutine(messageRoutine);
            messageText.text = "";
            winPanel.SetActive(true);
        }
    }
}
