// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.
void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        void dispose()
        {
            if (this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }
    const Char *c_str() const { return data; }

private:
    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
struct Rtti;
}

class b2Body {
public:
    void SetTransformZ(float z, const float *normal);
    void SetActive(bool active);
};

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
    virtual void onDelete();
};

template <typename T>
inline void intrusive_ptr_add_ref(const T *object)
{
    object->grab();
}
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {

template <typename T>
struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d &other) const
    {
        const T x = X - other.X;
        const T y = Y - other.Y;
        const T z = Z - other.Z;
        return x * x + y * y + z * z;
    }

    T X, Y, Z;
};

class quaternion;

}

namespace video {
class IVideoDriver;
}

namespace collada {
class CColladaFactory;
}

namespace scene {

// Virtual functions that this file does not call have unverified signatures.
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);
};

}
}

class DataStream;

namespace Structs {

// Partial layouts; only the members with constructors are observed.
struct GameObjectBasic {
    GameObjectBasic() : unknown_0c(0), unknown_10(0), unknown_14(0) {}
    ~GameObjectBasic();

    int unknown_00;
    GameString unknown_04;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    int unknown_18[4];
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
};

struct GameObject : GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_38[14];
    int parameter1; // Meaning depends on the object type.
    int parameter2;
    int unknown_78[19];
};

struct GasTank : GameObject {
};

}

class LevelObject;
class Character;

// The two bases own the virtual tables at +0 and +4; their retail names are not known.
class LevelObjectInterface {
public:
    virtual const glf::Rtti * GetRtti() const;
};

class LevelObjectListener {
public:
    virtual void notify(int, LevelObject *);
};

// Virtual functions follow the retail table. Return types that this file does not use are void.
class LevelObject : public LevelObjectInterface, public LevelObjectListener {
public:
    virtual glitch::scene::ISceneNode * grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual void getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
    virtual void getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual void getSpawnType();
    virtual void getReputationReward() const;
    virtual void getHighlightOffset() const;
    virtual void GetMeshID() const;
    virtual void GetMatID() const;
    virtual void GetTriID() const;
    virtual void GetTriUID() const;
    virtual void IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void GetRotation() const;
    virtual void GetRight() const;
    virtual void GetFront() const;
    virtual void SetPosition(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual b2Body * getBody() const;
    virtual void getMaxHealth() const;
    virtual void getHealth() const;
    virtual bool isDead() const;
    virtual void isAlive() const;
    virtual void getSpeed() const;
    virtual void getLinearVelocity() const;
    virtual void getHeight() const;
    virtual void getLockScale() const;
    virtual void getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual void getSkinMesh();
    virtual void getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual void hasLod() const;
    virtual void canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    LevelObject(bool unknown);

    int flags; // +0x08
    unsigned char unknown_0c[104];
};

class CollisionMesh {
public:
    ~CollisionMesh();

private:
    unsigned char unknown_00[60];
};

// Drives the animation of the object; slot names follow from the arguments.
class AnimationControl {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void setAnimation(const char *name);
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void setLoop(bool loop);
    virtual void unknown_48();
    virtual void setSpeed(float speed);
};

class GameObject : public LevelObject {
public:
    enum Event { EVENT_DESTROY = 4 };

    GameObject(bool unknown);
    virtual ~GameObject() {}
    virtual void enable();
    virtual void disable();
    virtual void Update(int);
    virtual void clean();
    virtual void CreateBody();
    virtual void Load(Structs::GameObject const&, glitch::collada::CColladaFactory*);
    virtual void setMaxHealth(int);
    virtual void setHealth(int);
    virtual void addHealth(int, bool);
    virtual void isDestroyed() const;
    virtual float isPersistent() const;
    virtual void getThreatFactor() const;
    virtual void getAttacker() const;
    virtual void OnEvent(Event, void*);
    virtual void use(Character*);
    virtual void clearGOFlags();
    virtual void show();
    virtual void hide();
    virtual void repair(bool);
    virtual void setDestroyedState(bool);
    virtual void tagForKill(bool, bool);
    virtual void isTaggedForKill();
    virtual bool isTargetable();

    CollisionMesh collision; // +0x74
    b2Body *body;            // +0xb0
    unsigned int object_flags;
    int health;              // +0xb8
    int unknown_bc;
    int max_health;          // +0xc0
    unsigned char unknown_c4[60];
    AnimationControl *animation; // +0x100
    int unknown_104;
};

namespace vox {

class EmitterHandle {
public:
    virtual ~EmitterHandle();

private:
    long long identifier; // the handle is aligned to eight bytes
    unsigned char unknown_10[24];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(const char *name, float fade);
    // Not named in retail; the name and the parameter names are inferred.
    vox::EmitterHandle playAt(const char *name, const glitch::core::vector3d<float> &position, bool loop, int unknown,
                              float fade);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class Player : public GameObject {
public:
    static Player *s_player;
};

class Explosion {
public:
    static void applyExplosionDamage(LevelObject *source, LevelObject *attacker, glitch::core::vector3d<float> position,
                                     float damage, int radius, int unknown);
};

class GasTank : public GameObject {
public:
    static const glf::Rtti sRtti;

    static GasTank *New(bool unknown);
    static GasTank *NewAndLoad(DataStream &stream, bool unknown);
    static GasTank *NewAndLoad(const Structs::GasTank &data, bool unknown);

    GasTank(bool unknown);
    __attribute__((used)) virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual void Update(int elapsed);
    virtual void clean();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void OnEvent(GameObject::Event event, void *data);
    virtual void repair(bool force);

private:
    int damage; // +0x108
    int radius;
};

GasTank *GasTank::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) GasTank(unknown);
}

GasTank *GasTank::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::GasTank data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

GasTank *GasTank::NewAndLoad(const Structs::GasTank &data, bool unknown)
{
    GasTank *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

GasTank::GasTank(bool unknown) : GameObject(unknown), damage(0), radius(0)
{
}

// Plays the leak sound while a damaged tank is near the player.
void GasTank::Update(int elapsed)
{
    const float AUDIBLE_DISTANCE_SQ = 4000000.0f;

    GameObject::Update(elapsed);
    if (!isDead())
        return;
    SoundManager *sound = SoundManager::getInstance();
    if (GetPosition().getDistanceFromSQ(Player::s_player->GetPosition()) < AUDIBLE_DISTANCE_SQ)
        sound->playAt("sfx_propane_fume_loop", GetPosition(), true, 1, 1.0f);
    else
        sound->stop("sfx_propane_fume_loop", 1.0f);
}

void GasTank::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    GameObject::Load(data, factory);
    radius = data.parameter1;
    damage = data.parameter2;
}

void GasTank::OnEvent(GameObject::Event event, void *)
{
    if (event != EVENT_DESTROY)
        return;

    if (animation) {
        animation->setLoop(false);
        animation->setAnimation("explosion");
    }
    if (object_flags & 0x10000) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
    }
    SoundManager::getInstance()->playAt("sfx_propane_explosion", GetPosition(), false, 1, 0.0f);
    Explosion::applyExplosionDamage(this, this, GetPosition(), damage, radius, -1);
}

void GasTank::clean()
{
    GameObject::clean();
}

void GasTank::repair(bool force)
{
    GameObject::repair(force);
}
