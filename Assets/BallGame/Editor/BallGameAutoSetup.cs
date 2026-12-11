using System.IO;
using UnityEditor;
using UnityEngine;

namespace BallGame.EditorTools
{
    /// <summary>
    /// When the editor loads: (re)builds the game scenes if they are missing or were built with different
    /// size/speed settings, and makes the Play button always start from the Main Menu.
    /// </summary>
    [InitializeOnLoad]
    static class BallGameAutoSetup
    {
        static BallGameAutoSetup()
        {
            EditorApplication.delayCall += Run;
        }

        static void Run()
        {
            if (Application.isBatchMode || EditorApplication.isPlayingOrWillChangePlaymode) return;

            if (!BallGameBuilder.ScenesAreUpToDate && File.Exists("Assets/Level1.ma"))
            {
                Debug.Log("[Ball Game] Game scenes are missing or out of date, rebuilding them now...");
                BallGameBuilder.BuildGame();
            }
            BallGameBuilder.UseMenuAsPlayStartScene();
        }
    }
}
