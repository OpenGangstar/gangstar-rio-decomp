// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern bool g_devCheat;

class SpawnPoint {
public:
    static void spawn(int metatype);
};

// Debug command: spawns a tank next to the player.
void SpawnATank(bool)
{
    if (g_devCheat)
        SpawnPoint::spawn(491);
}
