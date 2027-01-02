// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=2 --param large-unit-insns=10
//
// The parameters stand for the size of the retail unit, which leaves the destructor of the scene node pointer out of
// line after its first use. The source follows the Miami Vindication function of the same name.
//
// Partial layouts: virtual functions named slot_ and members named unknown_ have no confirmed use here. The virtual
// functions of LevelObject have retail names and parameters, with inferred return types. ISceneNode is
// declared here because removeChild returns bool; Transformation.h has it as void, and the compiler then joins the
// tails of two calls that retail keeps apart.

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};

}

namespace glitch {
namespace core {

template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T getDistanceFromSQ(const vector3d<T> &other) const;

    T X;
    T Y;
    T Z;
};

}

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual const core::vector3d<float> &getPosition() const;
};

}
}

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
}
}

class Character;
class Rtti;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

class LevelObject {
public:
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
    virtual void Update(int elapsed);
    virtual void Stop();

    enum { FLAG_VISIBLE = 2 };

    unsigned char unknown_04[4];
    unsigned int flags;
    unsigned char unknown_0c[0x24 - 0x0c];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknown_28[0x88 - 0x28];
};

class Checkpoint : public LevelObject {
public:
    virtual void Update(int elapsed);

protected:
    int radius;
    unsigned char unknown_8c[0x97 - 0x8c];
    bool unknown_97; // Hides the checkpoint while the player is out of the water; name unknown.
};

class Teleport;
class Vehicle;

class Character : public LevelObject {
public:
    // Bits of the state word; the same as in Character.h.
    static const unsigned long long STATE_IN_VEHICLE = 0x100ULL;
    static const unsigned long long STATE_ENTERING_VEHICLE = 0x80000000ULL;
    static const unsigned long long STATE_EXITING_VEHICLE = 0x100000000ULL;
    static const unsigned long long STATE_THROWN_OUT = 0x400000000ULL;

    bool isInWater() const;
    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }
    bool isInAVehicle() const { return vehicle && hasState(STATE_IN_VEHICLE); }

    // One function for both states; retail's order of the blocks out of line needs it.
    bool isChangingVehicle() const { return hasState(STATE_ENTERING_VEHICLE) || hasState(STATE_EXITING_VEHICLE); }

    unsigned char unknown_88[0x884 - 0x88];
    Vehicle *vehicle;
    unsigned char unknown_888[0x8b8 - 0x888];
    unsigned long long stateFlags;
};

class Player : public Character {
public:
    static Player *s_player;

    unsigned char unknown_8c0[0xbec - 0x8c0];
    Teleport *teleport;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ISceneNode *getCamera() const;
};

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

class Timer {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual unsigned int getTime();
};

struct Device {
    unsigned char unknown_00[0x1c];
    Timer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[0x17abc];
    Device *device;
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

    unsigned char unknown_000[0x5a8];
    bool isInCutscene; // Name uncertain.
};

extern bool s_teleportGateOpen;
extern unsigned int s_teleportTimer;
extern unsigned int s_teleportTime;

// A checkpoint that runs a script and moves the player to its partner.
class Teleport : public Checkpoint {
public:
    virtual ~Teleport();
    virtual void Update(int elapsed);

private:
    static bool isGateOpen()
    {
        return s_teleportGateOpen
            && Application::GetInstance()->device->timer->getTime() - s_teleportTimer < s_teleportTime;
    }

    int unknown_98;
    int scriptId;
    bool isTriggered;
    bool armed;
    Teleport *partner;
};

// Whether the camera, at this squared distance, is too far away to show the marker. Inferred; the two returns keep the
// removal of the marker in line.
static inline bool isFarAway(float distance)
{
    if (distance > 25000000.0f)
        return true;
    return false;
}

// Shows the marker when the camera comes within 5,000 units and starts the script when the player steps on it.
void Teleport::Update(int elapsed)
{
    if (ScriptManager::getInstance()->isInCutscene) {
        if (flags & FLAG_VISIBLE) {
            flags &= ~FLAG_VISIBLE;
            World::sWorld.GetObjectRoot()->removeChild(sceneNode);
        }
        return;
    }

    const glitch::core::vector3d<float> position = GetPosition();
    const glitch::core::vector3d<float> &camera = CameraManager::getInstance()->getCamera()->getPosition();
    // Named coordinates: the registers of the two y values depend on them.
    const float positionX = position.X;
    const float positionY = position.Y;
    const float positionZ = position.Z;
    const float x = positionX - camera.X;
    const float y = positionY - camera.Y;
    const float z = positionZ - camera.Z;

    if (unknown_97 && !Player::s_player->isInWater()) {
        flags &= ~FLAG_VISIBLE;
        World::sWorld.GetObjectRoot()->removeChild(sceneNode);
        armed = false;
        s_teleportGateOpen = false;
    } else {
        const float cameraDistance = x * x + y * y + z * z;
        if (flags & FLAG_VISIBLE) {
            if (isFarAway(cameraDistance)) {
                flags &= ~FLAG_VISIBLE;
                World::sWorld.GetObjectRoot()->removeChild(sceneNode);
            }
        } else if (cameraDistance <= 25000000.0f) {
            flags |= FLAG_VISIBLE;
            World::sWorld.GetObjectRoot()->addChild(sceneNode);
        }
    }
    if (!(flags & FLAG_VISIBLE))
        return;

    Checkpoint::Update(elapsed);
    const float playerDistance = Player::s_player->GetPosition().getDistanceFromSQ(GetPosition());
    if (flags & FLAG_VISIBLE) {
        if (playerDistance < radius * radius) {
            partner->armed = false;
            if (armed && !Player::s_player->isInAVehicle()
                && !Player::s_player->isChangingVehicle()
                && !Player::s_player->hasState(Character::STATE_THROWN_OUT)) {
                s_teleportGateOpen = true;
                s_teleportTimer = Application::GetInstance()->device->timer->getTime();
                armed = false;
                Player::s_player->Stop();
                Player::s_player->teleport = partner;
                Script *const script = ScriptManager::getInstance()->getScript(scriptId, Script::TYPE_0);
                script->run();
                script->update(0);
            }
        } else {
            armed = true;
        }
    }
    if (!isGateOpen())
        s_teleportGateOpen = false;
}
