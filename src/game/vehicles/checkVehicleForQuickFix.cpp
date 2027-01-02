namespace glitch {
namespace core {
class quaternion;
template <typename T> class vector3d;
}

namespace scene {
class ISceneNode;
}
}

class LevelObject;
class Rtti;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// Only the call of getHealth (vtable offset 0x94) is observed here.
// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class Vehicle {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    void repair(bool unknown);
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_00[2956];
    Vehicle *lastVehicle;
};

void checkVehicleForQuickFix()
{
    Vehicle *vehicle = Player::s_player->lastVehicle;
    if (vehicle && vehicle->getHealth() < 10)
        vehicle->repair(true);
}
