// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace scene {
class IMesh;
}
}

class WorldPart {
public:
    unsigned char unknown_00[0x20];
    glitch::scene::IMesh *streamedBatchMesh; // Type and name inferred from the caller's name.
};

class World {
public:
    static World sWorld;

    WorldPart *getWorldPart();
};

glitch::scene::IMesh *getCurrentStreamedBatchMesh()
{
    return World::sWorld.getWorldPart()->streamedBatchMesh;
}
