// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/core/SceneCamera.cpp and its
// gangstar-wch original; layouts and logic follow the Rio bytes.

#include "../world/GameObjectType.h"
void operator delete(void *) throw();

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);

inline void *operator new(unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

class GameAllocatorTag;
template <class T> class GameAllocator {};

namespace std {
template <class C> struct char_traits;

// The subset of the libstdc++ copy-on-write string that is used here.
template <class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *characters() { return reinterpret_cast<C *>(this + 1); }
    };

    C *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d sum(*this);
        sum.X += other.X;
        sum.Y += other.Y;
        sum.Z += other.Z;
        return sum;
    }

    T X, Y, Z;
};

class quaternion {
public:
    vector3d<float> operator*(const vector3d<float> &vector) const;
    float X, Y, Z, W;
};
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
namespace collada {
class CColladaFactory;
}
}

typedef glitch::core::vector3d<float> Vector3;

class DataStream {
public:
    bool ReadBoolean();
    float ReadFloat();
    int ReadInt();
};

namespace Structs {
struct SVector3 {
    SVector3() : X(0), Y(0), Z(0) {}
    int X, Y, Z;
};

// Partial view: 100 bytes with four strings and one vector to initialize.
struct GameObjectBasic {
    GameObjectBasic() {}
    ~GameObjectBasic();
    void Read(DataStream &stream);

    int unknown_00;
    GameString unknown_04;
    int unknown_08;
    SVector3 unknown_0c;
    int unknown_18[4];
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
    int unknown_38[11];
};

struct SceneCamera : GameObjectBasic {
    struct Vector {
        int X, Y, Z;
    };

    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64 = stream.ReadBoolean();
        unknown_68 = stream.ReadFloat();
        unknown_6c = stream.ReadFloat();
        unknown_70 = stream.ReadFloat();
        lookAt.X = stream.ReadInt();
        lookAt.Y = stream.ReadInt();
        lookAt.Z = stream.ReadInt();
    }

    bool unknown_64;
    float unknown_68, unknown_6c, unknown_70;
    Vector lookAt; // +0x74
};
}

// Partial scene-node interface: only the slot at +0x9c is used.
class SceneNode {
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
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual const glitch::core::quaternion &getAbsoluteRotation();
};

struct Rtti {
    enum { CHARACTER = 2 };

    unsigned char unknown_00[0x18];
    unsigned long long kinds;
};

class Character;

// Secondary base at +4 with one method.
class INotifiable {
public:
    virtual void notify(int event, class LevelObject *sender) = 0;
};

class LevelObjectInterface {
public:
    virtual const Rtti *GetRtti() const = 0;
};

class LevelObject : public LevelObjectInterface, public INotifiable {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual void getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual void GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3 &);
    virtual void SetRotation(const Vector3 &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject*);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual Vector3 getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual void *getSkinMesh();
    virtual void *getBoundingBox();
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
    virtual float getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);

    unsigned char unknown_08[0x1c];
    SceneNode *sceneNode; // +0x24
    unsigned char unknown_28[0x24];
    const Rtti *rtti; // +0x4c
};

class Transformation : public LevelObject {
public:
    explicit Transformation(bool unknown);
    virtual ~Transformation() {}
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3 &);
    virtual void SetRotation(const Vector3 &);
    virtual void SetRotation(const glitch::core::quaternion &);

private:
    unsigned char unknown_50[0x38];
};

class Character : public LevelObject {
public:
    enum { IN_VEHICLE = 0x100 };

    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual LevelObject *getVehicle() const; // +0x140

    bool isInAVehicle() const { return vehicle && hasFlags(IN_VEHICLE); }

    bool hasFlags(unsigned long long mask) const { return (flags & mask) == mask; }

    unsigned char unknown_050[0x834];
    void *vehicle; // +0x884
    unsigned char unknown_888[0x30];
    unsigned long long flags; // +0x8b8
};

class Camera {
public:
    struct LookAt;

    explicit Camera(LookAt *lookAt);
    virtual ~Camera();
    virtual const Vector3 &getPosition() const;
    virtual const Vector3 &getLookAt() const;
    virtual bool isOnWater() const;
    virtual void init(LevelObject *, int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual Vector3 getFacing() const;
    virtual void updateAngles(int, int);
    virtual void debug(glitch::video::IVideoDriver *) = 0;
    virtual void zoom(float);
    virtual void resetZoom();
    virtual void goToSide(bool);
    virtual void lookAt(LevelObject *);
    virtual void onShoot();

    void setPosition(const Vector3 &position);
    void setLookAt(const Vector3 &lookAt);

protected:
    LevelObject *target;    // +0x04
    Vector3 position;       // +0x08
    Vector3 lookAtPosition; // +0x14
    unsigned char unknown_20[0x28];
};

class SceneCamera : public Camera, public Transformation {
public:
    explicit SceneCamera(bool unknown);
    virtual ~SceneCamera() {}
    virtual const Rtti *GetRtti() const { return &sRtti; }
    virtual bool isOnWater() const;
    virtual void init(LevelObject *object, int mode);
    virtual void update(float elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);

    void Load(const Structs::SceneCamera &data);

    static LevelObject *New(bool unknown);
    static LevelObject *NewAndLoad(const Structs::SceneCamera &data, bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);

    static Rtti sRtti;

private:
    Vector3 getLookAtOffset() const
    {
        if (followTarget)
            return lookAtOffset;
        return Vector3();
    }

    bool followTarget;      // +0xd0
    Vector3 lookAtLocal;    // +0xd4
    Vector3 positionOffset; // +0xe0
    Vector3 lookAtOffset;   // +0xec
    static GameObjectType::Enum sType;
};

LevelObject *SceneCamera::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) SceneCamera(unknown);
}

LevelObject *SceneCamera::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::SceneCamera data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *SceneCamera::NewAndLoad(const Structs::SceneCamera &data, bool unknown)
{
    SceneCamera *camera = static_cast<SceneCamera *>(New(unknown));
    camera->Load(data);
    camera->WarmUp();
    return camera;
}

SceneCamera::SceneCamera(bool unknown)
    : Camera(0), Transformation(unknown)
{
    init(0, 0);
    followTarget = true;
}

void SceneCamera::init(LevelObject *object, int)
{
    if (object && (object->rtti->kinds & Rtti::CHARACTER)
        && static_cast<Character *>(object)->isInAVehicle())
        object = static_cast<Character *>(object)->getVehicle();
    Camera::init(object, 0);
    if (target) {
        positionOffset = target->sceneNode->getAbsoluteRotation() * GetPosition();
        lookAtOffset = target->sceneNode->getAbsoluteRotation() * lookAtLocal;
        update(0);
    }
}

void SceneCamera::update(float)
{
    if (target) {
        if (followTarget)
            setPosition(target->GetPosition() + positionOffset);
        setLookAt(target->GetPosition() + getLookAtOffset());
    }
}

void SceneCamera::Load(const Structs::SceneCamera &data)
{
    LevelObject::Load(data, 0);
    position = GetPosition();
    lookAtPosition = lookAtLocal = Vector3(data.lookAt.X, data.lookAt.Y, data.lookAt.Z);
}

bool SceneCamera::isOnWater() const
{
    return false;
}

void SceneCamera::debug(glitch::video::IVideoDriver *)
{
}

GameObjectType::Enum SceneCamera::sType = GameObjectType::SCENE_CAMERA;
