// FLAGS: -fno-strict-aliasing -fsigned-char
#include "../missions/Checkpoint.h"
#include "GameObjectType.h"

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

namespace Structs {
struct CheckpointTeleport : Checkpoint {
};
}

class Teleport;

struct TeleportList {
    unsigned int size() const { return last - first; }
    void clear()
    {
        if (size() != 0)
            last = first;
    }

    Teleport **first;
    Teleport **last;
    Teleport **limit;
};

// A checkpoint that runs a script and moves the player to its partner.
class Teleport : public Checkpoint {
public:
    Teleport(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    __attribute__((used)) virtual ~Teleport() {}
    virtual void Release();
    virtual void Update(int elapsed);

    static Teleport *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::CheckpointTeleport &data, bool unknown);
    void Load(const Structs::CheckpointTeleport &data);
    void lock();
    void unlock();
    bool unlocked() const;
    void trigger(bool unknown);
    bool triggered() const;
    int getId();

    static const glf::Rtti sRtti;
    static TeleportList s_teleports;

private:
    // Unnamed in retail; appends to s_teleports.
    static void addToList(Teleport *const &teleport);

    enum { METATYPE_TRACKED = 103 }; // Meaning uncertain.

    int unknown_98;
    int scriptId;
    bool isTriggered;
    bool armed;
    Teleport *partner;
    static GameObjectType::Enum sType;
};

Teleport *Teleport::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Teleport(unknown);
}

LevelObject *Teleport::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::CheckpointTeleport data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *Teleport::NewAndLoad(const Structs::CheckpointTeleport &data, bool unknown)
{
    Teleport *object = New(unknown);
    object->Load(data);
    object->WarmUp();
    return object;
}

Teleport::Teleport(bool unknown) : Checkpoint(unknown), isTriggered(false), armed(true), partner(0)
{
    addToList(this);
}

void Teleport::Release()
{
    MiniMap *miniMap = CHudManager::getInstance()->miniMap;
    if (miniMap)
        miniMap->deregisterForMapTracking(this);
    s_teleports.clear();
    LevelObject::Release();
}

void Teleport::Load(const Structs::CheckpointTeleport &data)
{
    Checkpoint::Load(data);
    radius = data.radius;
    if (metatype == METATYPE_TRACKED) {
        MiniMap *miniMap = CHudManager::getInstance()->miniMap;
        if (miniMap)
            miniMap->registerForMapTracking(this, false);
    }
    World::sWorld.GetObjectRoot()->removeChild(sceneNode);
    scriptId = data.unknown_74;
}

void Teleport::lock()
{
    MiniMap *miniMap = CHudManager::getInstance()->miniMap;
    if (miniMap)
        miniMap->deregisterForMapTracking(this);
    disable();
}

void Teleport::unlock()
{
    glitch::core::vector3d<float> offset =
        GetPosition() - CameraManager::getInstance()->getCamera()->getPosition();
    if (offset.getLengthSQ() > 400000000.0f) {
        GameObjectManager &objects = GameObjectManager::sGom;
        flags |= FLAG_ENABLED;
        objects.Remove(this);
        objects.Add(this, 1);
    } else {
        enable();
    }
    MiniMap *miniMap = CHudManager::getInstance()->miniMap;
    if (miniMap)
        miniMap->registerForMapTracking(this, false);
}

bool Teleport::unlocked() const
{
    return flags & FLAG_ENABLED;
}

void Teleport::trigger(bool)
{
}

bool Teleport::triggered() const
{
    return isTriggered;
}

int Teleport::getId()
{
    return 0;
}

GameObjectType::Enum Teleport::sType = GameObjectType::TELEPORT;
