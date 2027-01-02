// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

class LevelObject;
class Vector3;
class b2Body;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

// FLAGS: -fno-strict-aliasing
// Slots 0-37 are not observed here.
class NPC {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~NPC();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead();
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

// Fails the mission when the protected character dies.
class MissionConditionProtectNPC : public IMissionCondition {
public:
    MissionConditionProtectNPC(NPC *npc, int failureCause);
    virtual ~MissionConditionProtectNPC();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    NPC *npc;
    int failureCause;
};

MissionConditionProtectNPC::MissionConditionProtectNPC(NPC *npc, int failureCause)
    : npc(npc), failureCause(failureCause)
{
}

MissionConditionProtectNPC::~MissionConditionProtectNPC()
{
}

bool MissionConditionProtectNPC::evaluate(int)
{
    return !npc->isDead();
}

void MissionConditionProtectNPC::draw()
{
}

int MissionConditionProtectNPC::cause() const
{
    return failureCause;
}
