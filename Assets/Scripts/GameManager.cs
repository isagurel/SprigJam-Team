using UnityEngine;

namespace SprigJam
{
    /// <summary>
    /// Jam için merkezi oyun yöneticisi (3D). Sahneye boş bir GameObject ekleyip bu scripti bağlayın.
    /// </summary>
    public class GameManager : MonoBehaviour
    {
        public static GameManager Instance { get; private set; }

        [SerializeField] private bool dontDestroyOnLoad = true;

        private void Awake()
        {
            if (Instance != null && Instance != this)
            {
                Destroy(gameObject);
                return;
            }

            Instance = this;

            if (dontDestroyOnLoad)
                DontDestroyOnLoad(gameObject);
        }
    }
}
