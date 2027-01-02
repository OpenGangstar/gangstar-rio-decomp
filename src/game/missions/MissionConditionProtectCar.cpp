// FLAGS: -fno-strict-aliasing
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
class CHudManager {
public:
    static CHudManager *getInstance();
    void useDriveBadBGInSpyGauge();
    void useSpyBGInSpyGauge();
};

class LevelObject;
class Rtti;
class b2Body;
namespace glitch {
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

class Vehicle {
public:
    // Slot names follow the exported Vehicle virtual table where it names them.
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Vehicle();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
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
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &position);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;

    unsigned char unknown_004[1385];
    bool unknown_56d;
};

class MissionCondition {
public:
    virtual ~MissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

class MissionConditionProtectCar : public MissionCondition {
public:
    MissionConditionProtectCar(Vehicle *vehicle, int cause);
    virtual ~MissionConditionProtectCar();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;

private:
    Vehicle *vehicle;
    int failureCause;
};

MissionConditionProtectCar::MissionConditionProtectCar(Vehicle *vehicle, int cause)
    : vehicle(vehicle), failureCause(cause)
{
    CHudManager::getInstance()->useDriveBadBGInSpyGauge();
}

MissionConditionProtectCar::~MissionConditionProtectCar()
{
    CHudManager::getInstance()->useSpyBGInSpyGauge();
}

bool MissionConditionProtectCar::evaluate(int)
{
    return !vehicle->isDead() || !vehicle->unknown_56d;
}

void MissionConditionProtectCar::draw()
{
}

int MissionConditionProtectCar::cause() const
{
    return failureCause;
}
