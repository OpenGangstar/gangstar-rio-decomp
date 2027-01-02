// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-dce
// ContactFilter::ShouldCollide; the destructors are in ContactFilter.cpp. Without -fno-tree-dce only the operand order
// of the last subtraction differs from retail.
//
// The class shape and the filter tests follow gangstar-mv-decomp src/game/world/PhysicAttributes.cpp;
// the rest of ShouldCollide differs in Rio. Members named unknown have no known meaning, and the
// role of the objects with type flag 2 is inferred from the use of their fields only.

typedef unsigned long long uint64;

void operator delete(void* pointer);

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Body {
public:
    void* GetUserData() const { return userData; }

private:
    unsigned char unknown0[164];
    void* userData;  // +164
};

class b2Fixture {
public:
    const b2Filter& GetFilterData() const { return filter; }
    const b2Body* GetBody() const { return body; }

private:
    unsigned char unknown0[32];
    b2Body* body;  // +32
    unsigned char unknown36[16];
    b2Filter filter;  // +52
};

class b2ContactFilter {
public:
    virtual ~b2ContactFilter() {}
    virtual bool ShouldCollide(b2Fixture* first, b2Fixture* second);
};

// Shared description of an object type.
struct ObjectTypeInfo {
    unsigned char unknown0[16];
    int type;  // +16
    int unknown20;
    uint64 flags;  // +24
    bool unknown32;
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
template <typename T> class vector3d;
}

namespace collada {
class CColladaFactory;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObjectBasic;
}

class Character;
class LevelObject;
class Rtti;
class Vehicle;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    enum { TYPE_OWNED = 20 };
    enum { FLAG_CARRIER = 2 };

    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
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
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    int getType() const { return info->type; }
    bool isCarrier() const { return (info->flags & FLAG_CARRIER) != 0; }
    bool canBeCarried() const { return info->unknown32; }

private:
    unsigned char unknown4[72];
    const ObjectTypeInfo* info;  // +76
};

class OwnedObject : public LevelObject {
public:
    const LevelObject* getOwner() const { return owner; }

private:
    unsigned char unknown80[36];
    const LevelObject* owner;  // +116
};

class Vehicle : public LevelObject {
public:
    bool isUnknown156() const { return unknown156 != 0; }
    bool hasUnknown2012() const
    {
        if (unknown2000 <= 0)
            return false;
        return *unknown2012 != 0;
    }

private:
    unsigned char unknown80[76];
    const void* unknown156;  // a pointer: GCC expects it to be set
    unsigned char unknown160[1840];
    int unknown2000;
    unsigned char unknown2004[8];
    const int* unknown2012;
};

class Character : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle* getVehicle() const;

    bool hasState(uint64 mask) const { return (states & mask) == mask; }
    bool isUnknown2735() const { return unknown2735; }

private:
    unsigned char unknown80[2152];
    uint64 states;  // +2232
    unsigned char unknown2240[495];
    bool unknown2735;
};

struct PhysicsBodyData {
    LevelObject* owner;
};

class ContactFilter : public b2ContactFilter {
public:
    // Defined in the class in retail, where the symbol is weak; ContactFilter.cpp holds the matching copy.
    virtual inline ~ContactFilter();
    virtual bool ShouldCollide(b2Fixture* first, b2Fixture* second);
};

// The name is inferred. The attribute keeps a copy of the function, so that GCC inlines it into ShouldCollide late; that
// gives the retail registers and the second "return true" at the end.
__attribute__((used)) inline bool shouldObjectsCollide(const PhysicsBodyData* info1, const PhysicsBodyData* info2)
{
    if (info1->owner && info2->owner) {
        Character* carrier = 0;
        Vehicle* carried = 0;
        if (info1->owner->isCarrier() && info2->owner->canBeCarried()) {
            carried = static_cast<Vehicle*>(info2->owner);
            carrier = static_cast<Character*>(info1->owner);
        } else if (info2->owner->isCarrier() && info1->owner->canBeCarried()) {
            carried = static_cast<Vehicle*>(info1->owner);
            carrier = static_cast<Character*>(info2->owner);
        }
        if (carrier) {
            if (carried == carrier->getVehicle() && carrier->hasState(2ULL << 32))
                return false;
            if (carried->isUnknown156() && !carried->hasUnknown2012() && carrier->isUnknown2735())
                return false;
        }
        if (info1->owner->getType() == LevelObject::TYPE_OWNED) {
            const LevelObject* owner = static_cast<const OwnedObject*>(info1->owner)->getOwner();
            if (owner && owner == info2->owner)
                return false;
        }
        if (info2->owner->getType() == LevelObject::TYPE_OWNED) {
            const LevelObject* owner = static_cast<const OwnedObject*>(info2->owner)->getOwner();
            if (owner && owner == info1->owner)
                return false;
        }
    }
    return true;
}

bool ContactFilter::ShouldCollide(b2Fixture* first, b2Fixture* second)
{
    const b2Filter& filter1 = first->GetFilterData();
    const b2Filter& filter2 = second->GetFilterData();
    if (filter1.categoryBits == 0 && filter1.groupIndex == 0 && filter1.maskBits == 0)
        return false;
    if (filter2.categoryBits == 0 && filter2.groupIndex == 0 && filter2.maskBits == 0)
        return false;
    const bool collide = ((filter1.categoryBits == 0 || filter2.categoryBits == 0) && filter1.groupIndex == filter2.groupIndex)
        || ((filter1.maskBits & filter2.categoryBits) != 0 && (filter1.categoryBits & filter2.maskBits) != 0);
    if (!collide)
        return false;

    const PhysicsBodyData* info1 = static_cast<const PhysicsBodyData*>(first->GetBody()->GetUserData());
    if (!info1)
        return true;
    const PhysicsBodyData* info2 = static_cast<const PhysicsBodyData*>(second->GetBody()->GetUserData());
    if (!info2)
        return true;
    return shouldObjectsCollide(info1, info2);
}
