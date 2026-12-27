// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
struct WorldPart {
    char unknown_0[0x28];
    int streamingAlgorithm;
};

class World {
public:
    static World sWorld;
    WorldPart *getWorldPart();
};

int getCurrentStreamingAlgo()
{
    if (!World::sWorld.getWorldPart())
        return 0;
    return World::sWorld.getWorldPart()->streamingAlgorithm;
}
