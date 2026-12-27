// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class LevelObject;

class SpawnPoint {
public:
    static LevelObject *spawn(int metatype);
};

extern bool g_devCheat;

// Debug command: spawns a boat next to the player.
void SpawnABoat(bool)
{
    const int BOAT = 54;

    if (g_devCheat)
        SpawnPoint::spawn(BOAT);
}
