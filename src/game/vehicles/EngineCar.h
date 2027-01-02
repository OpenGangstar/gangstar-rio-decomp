#ifndef RIO_VEHICLES_ENGINECAR_H
#define RIO_VEHICLES_ENGINECAR_H

// Partial layouts; members named unknown_ have no confirmed use and most other member names are inferred.
#include "../core/Structs.h"
#include "../world/GameObjectType.h"

extern "C" float sqrtf(float value);
extern "C" int abs(int value);

void operator delete(void *memory);

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

struct Rtti;
class DataStream;

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace Structs {
struct GameObjectBasic {
    GameObjectBasic() {}
    ~GameObjectBasic();

    int unknown_00;
    String name;
    int unknown_08;
    std::vector<int, GameAllocator<int> > unknown_0c;
    int unknown_18[4];
    String unknown_28;
    int unknown_2c;
    String unknown_30;
    String unknown_34;
    int unknown_38[11];
};

struct GameObject : GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_64[24];
};

struct TrainCar : GameObject {
};

struct EngineCar : TrainCar {
};
}

namespace glitch {
namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> &operator=(const vector3d<T> &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d<T> operator+(const vector3d<T> &other) const
    {
        vector3d<T> result(*this);
        result.X += other.X;
        result.Y += other.Y;
        result.Z += other.Z;
        return result;
    }
    vector3d<T> operator-(const vector3d<T> &other) const
    {
        vector3d<T> result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }
    vector3d<T> operator*(T scale) const { return vector3d<T>(X * scale, Y * scale, Z * scale); }
    vector3d<T> &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    bool operator==(const vector3d<T> &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }
    T getDistanceFromSQ(const vector3d<T> &other) const;
    vector3d<T> &normalize();
    // The body of normalize, for the places where retail has it inline.
    __attribute__((always_inline)) void normalizeInline()
    {
        T length = getLengthSQ();
        if (length != 0)
            *this *= T(1) / sqrtf(length);
    }

    T X;
    T Y;
    T Z;
};

template <typename T>
class line3d {
public:
    line3d(const vector3d<T> &start, const vector3d<T> &end) : start(start), end(end) {}
    line3d(const line3d<T> &other) : start(other.start), end(other.end) {}
    line3d<T> &operator=(const line3d<T> &other)
    {
        start = other.start;
        end = other.end;
        return *this;
    }

    void getVector(vector3d<T> &vector) const
    {
        vector.X = end.X - start.X;
        vector.Y = end.Y - start.Y;
        vector.Z = end.Z - start.Z;
    }

    vector3d<T> start;
    vector3d<T> end;
};

class quaternion {
public:
    quaternion(const vector3d<float> &angles) { set(angles.X, angles.Y, angles.Z); }
    quaternion &set(float x, float y, float z);
    void toEulerDegree(vector3d<float> &angles) const;

private:
    float unknown_00[4];
};

template <typename T>
inline T clamp(T value, T low, T high)
{
    return value > high ? high : value < low ? low : value;
}

}

namespace scene {

class ISceneNode {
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
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
};

}
}

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::line3d<float> Line3;

namespace CollisionHelpers {
Vector3 getClosestPoint(const Line3 &line, const Vector3 &point);
}

class TrainCar;
typedef std::vector<TrainCar *, GameAllocator<TrainCar *> > TrainCarList;
typedef std::vector<Vector3, GameAllocator<Vector3> > WaypointList;
typedef std::vector<float, GameAllocator<float> > FloatList;

namespace std {
// Retail calls this function out of line.
template <> void TrainCarList::push_back(TrainCar *const &car);
#ifdef ENGINECAR_SIZE_OUT_OF_LINE
template <> size_t TrainCarList::size() const;
template <> size_t WaypointList::size() const;
#endif

template <typename T>
inline T *copyRange(const T *from, const T *end, T *to)
{
    for (; from != end; ++from, ++to)
        ::new (static_cast<void *>(to)) T(*from);
    return to;
}

template <>
inline TrainCarList::vector(const TrainCarList &other)
{
    const size_t count = other.size();
    first = last = limit = 0;
    first = allocate(count);
    last = first;
    limit = first + count;
    last = copyRange(other.first, other.last, first);
}
}

struct b2Vec2 {
    float x;
    float y;
};

class b2Body {
public:
    const b2Vec2 &GetPosition() const { return position; }
    const b2Vec2 &GetLinearVelocity() const { return linearVelocity; }
    void SetLinearVelocity(const b2Vec2 &velocity)
    {
        if (type != 0)
            linearVelocity = velocity;
    }
    void SetAngularVelocity(float velocity)
    {
        if (type != 0)
            angularVelocity = velocity;
    }

private:
    int type;
    int unknown_04[2];
    b2Vec2 position;
    int unknown_14[16];
    b2Vec2 linearVelocity;
    float angularVelocity;
};

class Path {
public:
    bool getWaypoint(int index, Vector3 &position) const;
    Vector3 getPointAtLength(float length, unsigned int &segment, bool &atEnd);
    Line3 getClosestSegment(const Vector3 &point, Vector3 &closest);
    float getLengthAt(int index) const
    {
        const unsigned int last = lengths.size() - 1;
        if (index > last) {
            if (index < 0)
                index = last;
        }
        return lengths[index];
    }
    float getLength() const { return lengths[lengths.size() - 1]; }

    unsigned char unknown_00[164];
    WaypointList waypoints;
    FloatList lengths; // Distance from the start to each waypoint.
};

class CollisionMesh {
public:
    ~CollisionMesh();

private:
    int unknown_00[15];
};

// The object classes are partial; the slots follow the retail virtual table.
class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class LevelObject;

class INotifiable { // the name is inferred
public:
    virtual void notify(int event, LevelObject *sender);
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
}

namespace collada {
class CColladaFactory;
}

namespace video {
class IVideoDriver;
}
}

class Character;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

class LevelObject : public ILevelObject, public INotifiable {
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
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const Vector3 &position);
    virtual void SetRotation(const Vector3 &direction);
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
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    bool isEnabled() const;

    enum { FLAG_VISIBLE = 0x2 };

    unsigned int flags;
    unsigned char unknownData_0c[68];
    int metatype;
    unsigned char unknownData_54[32];
};

class GameObject : public LevelObject {
public:
    enum Event { EVENT_UNKNOWN };

    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~GameObject() {}
    virtual void Release();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual int getHighlightOffset() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void notifyDespawned(LevelObject *object);
    virtual void CreateBody();
    virtual void Load(const Structs::GameObject &, glitch::collada::CColladaFactory *);
    virtual void setMaxHealth(int);
    virtual void setHealth(int);
    virtual void addHealth(int, bool);
    virtual float isDestroyed() const;
    virtual float isPersistent() const;
    virtual int getThreatFactor() const;
    virtual LevelObject *getAttacker() const;
    virtual void OnEvent(Event, void *);
    virtual bool use(Character *);
    virtual void clearGOFlags();
    virtual void show();
    virtual void hide();
    virtual void repair(bool);
    virtual void setDestroyedState(bool);
    virtual void tagForKill(bool, bool);
    virtual bool isTaggedForKill();
    virtual bool isTargetable();

    CollisionMesh collisionMesh;
    b2Body *body;
    unsigned char unknownData_b4[84];
};

class EngineCar;

class TrainCar : public GameObject {
public:
    TrainCar(bool unknown);
    virtual const Rtti *GetRtti() const;
    virtual void enable();
    virtual void disable();
    virtual void Release();
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const Vector3 &position);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void Update(int);
    virtual void init();
    virtual void clean();
    virtual bool canDelete() const;
    virtual void show();
    virtual void hide();
    virtual void repair(bool);
    virtual void createBody();
    virtual b2Body *getBody();
    virtual void updatePostPhysics(const Line3 &track, const Vector3 &position);
    virtual void _handleDestruction(int unknown);

    void Load(const Structs::TrainCar &data);
    void setMasterTrainCar(EngineCar *car);
    void setSoundVolume(float volume);

    unsigned char unknownData_108[16];
    float length;
    unsigned char unknownData_11c[24];
    glitch::scene::ISceneNode **wheels;
    unsigned int wheelRadius; // Half the height of the box of a wheel.
    float unknown_13c;
    float unknown_140;
    bool isReversed;
    float soundVolume;
    unsigned int segment;
    float distance; // Position on the path.
    EngineCar *masterTrainCar;
};

class PassengerCar : public TrainCar {
};

class CargoCar : public TrainCar {
};

class ExplosiveCar : public TrainCar {
};

class GameObjectManager {
public:
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    void disable(LevelObject *object, bool unknown);

    static GameObjectManager sGom;
};

class TrainManager {
public:
    static TrainManager *getInstance();
    void registerTrain(EngineCar *train);
    void switchTrain();
};

class CameraManager {
public:
    static CameraManager *getInstance();
    const Vector3 &getPosition() const;
};

// The locomotive, which moves itself and the attached cars along a path.
class EngineCar : public TrainCar {
public:
    EngineCar(bool unknown);
    virtual const Rtti *GetRtti() const { return &sRtti; }
    virtual void enable();
    virtual void disable();
    __attribute__((used)) virtual ~EngineCar() {}
    virtual void Release();
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual void notifyDespawned(LevelObject *object);
    virtual void updatePostPhysics();

    static EngineCar *New(bool unknown);
    static EngineCar *NewAndLoad(DataStream &stream, bool unknown);
    static EngineCar *NewAndLoad(const Structs::EngineCar &data, bool unknown);
    void Load(const Structs::EngineCar &data);
    void disableAll();
    void SetSpeed(float value);
    void SetPosition(float position);
    void SetPositionByIndex(unsigned int index);
    void SetPath(Path *value);
    void ChangeDirection();
    void AppendEngineCar(bool reversed);
    void AppendPassengerCar(bool reversed);
    void AppendCargoCar(bool reversed);
    void AppendExplosiveCar(bool reversed);
    void AppendCar(TrainCar *car, bool reversed);
    void resetPosition();
    float getLastKnownSpeed() const;
    void movePointOnPath(bool forward, float distance, Vector3 &point, unsigned int &segment, bool &atEnd);
    bool isMoving();
    float getCurrentSpeed(float elapsed);
    void MoveTrain(float elapsed);
    void ForceCarRotation(TrainCar *car);
    void spinWheels(TrainCar *car, float elapsed);
    float getTrainLength();
    void updateVisibility();

    static const Rtti sRtti;

private:
    TrainCar *getLeadingCar() { return isForward || cars.empty() ? this : cars[cars.size() - 1]; }

    Path *path;
    bool isForward;
    int startDelay; // Milliseconds in which the train gathers speed.
    int stopDelay;
    bool isStopped;
    bool isWaiting;
    float speed;
    TrainCarList cars;
    bool isVisible;
    float lastKnownSpeed;
    static GameObjectType::Enum sType;
};

const float CAR_GAP = 60.0f;

#endif
