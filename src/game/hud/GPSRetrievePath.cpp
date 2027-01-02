// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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

class LevelObject {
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
    virtual Vector3 GetPosition();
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
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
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
    virtual LevelObject *getVehicle();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual bool unknown_150();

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
