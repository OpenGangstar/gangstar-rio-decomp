// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace scene {
class ISceneNode;
}
}

class WorldPart {
public:
    unsigned char unknown_00[0x24];
    glitch::scene::ISceneNode *streamedBatchSceneNode; // Type and name inferred from the caller's name.
};

class World {
public:
    static World sWorld;

    WorldPart *getWorldPart();
};

glitch::scene::ISceneNode *getCurrentStreamedBatchSceneNode()
{
    return World::sWorld.getWorldPart()->streamedBatchSceneNode;
}
