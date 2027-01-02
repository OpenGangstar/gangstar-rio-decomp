#ifndef RIO_MISSIONS_CHECKPOINT_H
#define RIO_MISSIONS_CHECKPOINT_H

#include "../characters/Transformation.h"
#include "../world/GameObjectType.h"

class DataStream {
public:
    int ReadInt();
    bool ReadBoolean();
};

namespace Structs {

struct Checkpoint : Marker {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64 = stream.ReadInt();
        unknown_68 = stream.ReadInt();
        unknown_6c = stream.ReadBoolean();
        unknown_6d = stream.ReadBoolean();
        radius = stream.ReadInt();
        unknown_74 = stream.ReadInt();
        unknown_78 = stream.ReadBoolean();
    }

    int unknown_64;
    int unknown_68;
    bool unknown_6c;
    bool unknown_6d;
    int radius;
    int unknown_74;
    bool unknown_78;
};

}

// A marker that missions place in the world.
class Checkpoint : public Transformation {
public:
    Checkpoint(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void enable();
    virtual ~Checkpoint() {}
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual bool isDead() const { return false; }
    virtual void Update(int elapsed);
    virtual void show();
    virtual void hide();

    static Checkpoint *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::Checkpoint &data, bool unknown);
    void Load(const Structs::Checkpoint &data);
    int getRadius() const { return radius; }

    static const glf::Rtti sRtti;

protected:
    int radius;
    int unknown_8c;
    int unknown_90;
    bool unknown_94;
    bool unknown_95;
    bool active; // Update does nothing when false.
    bool unknown_97;
    static GameObjectType::Enum sType;
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject *object, bool unknown);
    void deregisterForMapTracking(LevelObject *object);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    static void displayOnMinimap(LevelObject *object, bool visible, bool unknown);

    unsigned char unknown_00[0xc8];
    MiniMap *miniMap;
};

namespace glitch {
namespace scene {
class ICameraSceneNode : public ISceneNode {
};
}
}

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ICameraSceneNode *getCamera() const;
};

class GameObjectManager {
public:
    void Add(LevelObject *object, int layer);
    LevelObject *Remove(LevelObject *object);
    void enable(LevelObject *object);
    LevelObject *disable(LevelObject *object, bool unknown);

    static GameObjectManager sGom;
};

class Script {
public:
    enum eType { TYPE_0 }; // Name unknown.

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScript(int id, Script::eType type) const;
    static LevelObject *findObject(const GameString &name);

    unsigned char unknown_000[1448];
    bool isInCutscene; // Name uncertain.
};

#endif
