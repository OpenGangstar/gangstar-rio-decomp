// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
struct WorldPart {
    char unknown_0[0x2c];
    int lodStreamingAlgorithm;
};

class World {
public:
    static World sWorld;
    WorldPart *getWorldPart();
};

int getCurrentLodStreamingAlgo()
{
    return World::sWorld.getWorldPart()->lodStreamingAlgorithm;
}
