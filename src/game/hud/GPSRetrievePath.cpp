// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// LevelObject also holds slots that retail adds in the derived classes.
#include "../core/LibraryContainers.h"

namespace std {

// As in the library, but the end of the old elements has a name: retail goes on with it after the first copy loop.
template <class T, class Alloc>
void vector<T, Alloc>::_M_insert_aux(iterator position, const T &value)
{
    if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
        this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
        ++this->_M_impl._M_finish;
        T copy = value;
        std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
        *position = copy;
    } else {
        T *const oldFinish = this->_M_impl._M_finish;
        const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart(this->_M_allocate(length));
        T *newFinish(newStart);
        this->_M_impl.construct(newStart + before, value);
        newFinish = 0;
        newFinish = std::__uninitialized_copy_a(this->_M_impl._M_start, position.base(), newStart,
                                                this->_M_get_Tp_allocator());
        ++newFinish;
        newFinish = std::__uninitialized_copy_a(oldFinish, this->_M_impl._M_finish, newFinish,
                                                this->_M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}

}

namespace glitch {

namespace core {

template <typename T>
class vector3d {
public:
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

    T X, Y, Z;
};

}

}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
namespace std {
template <>
size_t vector<Vector3, GameAllocator<Vector3> >::_M_check_len(size_t count, const char *message) const;
}

class TriangleUID {
public:
    TriangleUID() : value(0xffffffff) {}
    TriangleUID(const TriangleUID &other);
    bool operator==(const TriangleUID &other) const
    {
        return triangle == other.triangle && group == other.group && mesh == other.mesh;
    }
    bool operator!=(const TriangleUID &other) const { return !(*this == other); }

    union {
        unsigned int value;
        struct {
            unsigned short unknown_0 : 1;
            unsigned short mesh : 15;
            unsigned short group : 3;
            unsigned short triangle : 13;
        };
    };
};

// Partial layout.
class LevelObject;

class PhysicAttributes {
public:
    bool ComputeShortestPath(int unknown1, int unknown2, const Vector3 *start, LevelObject *start_object,
                             TriangleUID *start_triangle, const Vector3 *end, LevelObject *end_object,
                             TriangleUID *end_triangle, bool unknown9, bool unknown10, int unknown11);
    Vector3 GetPathPos(int index, Vector3 fallback, bool unknown);
    bool GetPathPosTriangle(int index, TriangleUID &triangle);
    static TriangleUID GetTriangleFromPos(const Vector3 &position, float &height);

    unsigned char unknown_00[0x54];
    int unknown_54;
    int path_size;
};

class PhysicMgr {
public:
    struct Triangle {
        unsigned char groups[2];
        unsigned char unknown_02[2];
        unsigned char more_groups[2];
        unsigned char group;
        unsigned char unknown_07[29];
    };

    unsigned char unknown_00[12];
    Triangle *triangles;
};

extern PhysicMgr gPhysicMgr;

inline bool isEndTriangle(const TriangleUID &uid)
{
    const PhysicMgr::Triangle &triangle = gPhysicMgr.triangles[uid.triangle];
    return uid.group == triangle.groups[0] || uid.group == triangle.more_groups[0] || uid.group == triangle.more_groups[1]
        || uid.group == triangle.groups[1];
}

class Character;
class Vehicle;
namespace Structs {
class GameObjectBasic;
}
namespace glf {
class Rtti;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
template <class T> class aabbox3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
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
    virtual Vector3 GetPosition();
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float amount);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual LevelObject *getVehicle();
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual bool takeCover(bool unknown);
    virtual bool leaveCover(bool unknown);

    unsigned char unknown_004[0x28];
    PhysicAttributes *physics;
};

class Player : public LevelObject {
public:
    static Player *s_player;

    bool hasState(unsigned long long mask) const { return (state & mask) == mask; }
    bool isInVehicle() const { return hasState(0x100) && hasState(0x800000); }

    unsigned char unknown_030[0x8b8 - 0x30];
    unsigned long long state;
};

// Partial layout.
class GPS {
public:
    void clean();

private:
    void _retrievePath(const Vector3 &position, PointList &path, bool unknown);
    void _updatePhysicAttributes();

    PhysicAttributes *physics;
};

// Asks the traffic network for the way from the player to a position. The ends that lie in the area of their own
// triangle are left out. "unknown" is a flag of the path search.
void GPS::_retrievePath(const Vector3 &position, PointList &path, bool unknown)
{
    _updatePhysicAttributes();
    if (physics) {
        physics->unknown_54 = -1;
        Vector3 target(position);
        target.Z = 999999.0f;
        unknown = !unknown;
        LevelObject *object = Player::s_player;
        if (Player::s_player->isInVehicle())
            object = object->getVehicle();
        physics->ComputeShortestPath(0, 1, 0, object, 0, &target, 0, 0, false, unknown, 500);
        int first = 0;
        TriangleUID triangle;
        int last = physics->path_size - 1;
        while (first < last && physics->GetPathPosTriangle(first, triangle) && !isEndTriangle(triangle))
            ++first;
        while (last > first && physics->GetPathPosTriangle(last, triangle) && !isEndTriangle(triangle)) {
            --last;
            // The hint is the only one in this function and no more than a stand-in: it gives retail's last two branches
            // ("beq" out of the loop, "b" back). The natural forms give either those or retail's test in front of the
            // loop below, not both.
            if (__builtin_expect(last == first, true))
                break;
        }
        path._M_erase_at_end(path.begin().base());
        for (int i = last; i >= first; --i) {
            Vector3 point(0, 0, 0);
            point = physics->GetPathPos(i, point, true);
            path.push_back(Vector3(point.X, point.Y, 0));
        }
    } else {
        clean();
    }
}
