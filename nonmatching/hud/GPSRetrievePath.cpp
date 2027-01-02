// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);


#include "../../src/game/core/LibraryContainers.h"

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

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        // Without the hint GPS::~GPS releases the vertex streams in the last block instead of the first cold one.
        if (__builtin_expect(__sync_sub_and_fetch(&references, 1) == 0, 0)) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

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
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }
    T getDistanceFromSQ(const vector3d &other) const;

    T X, Y, Z;
};

template <typename T>
struct dimension2d {
    T Width, Height;
};

template <typename T>
struct rect {
    T getWidth() const { return right - left; }
    T getHeight() const { return bottom - top; }

    T left, top, right, bottom;
};

}

namespace video {

struct SColor {
    unsigned int color;
};

class IBuffer : public IReferenceCounted {
};

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown_08[16];
    core::dimension2d<int> size;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    void drop() const
    {
        if (!__sync_sub_and_fetch(&references, 1)) {
            this->~CVertexStreams();
            operator delete(const_cast<CVertexStreams *>(this));
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams);
inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    streams->drop();
}

}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
namespace std {
template <>
size_t vector<Vector3, GameAllocator<Vector3> >::_M_check_len(size_t count, const char *message) const;
}
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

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

inline Vector3 flatten(const Vector3 &point) { return Vector3(point.X, point.Y, 0); }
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

class Timer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime();
};

class Device {
public:
    unsigned char unknown_00[0x1c];
    Timer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

class MiniMap {
public:
    void deregisterForMapTracking(int id);
};

class CHudManager {
public:
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    CHudManager();
    ~CHudManager();
    void deregisterForMapTracking(int id)
    {
        if (mini_map != 0)
            mini_map->deregisterForMapTracking(id);
    }

    unsigned char unknown_00[200];
    MiniMap *mini_map;
};

// Partial layout of the map that the GPS draws on.
class Map {
public:
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    unsigned char unknown_04[44];
    glitch::core::rect<float> bounds;
};

class GPS {
public:
    ~GPS();
    bool setDestination(const Vector3 &position, Map *map);
    void update(bool forced);
    void disableGPS();
    void clean();
    bool isGPSEnabled() const;
    void setWidth(float width);
    void setColor(const glitch::video::SColor &color);
    void show(bool forced);
    void hide(bool forced);
    float getPathLength();

private:
    void _retrievePath(const Vector3 &position, PointList &path, bool unknown);
    void _filterPath(const Vector3 &position, PointList &path);
    void _createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices);
    void _computeNewPath(const Vector3 &position);
    void _attachToPath(const Vector3 &position);
    void _updatePath(const Vector3 &position, bool &changed);
    Vector3 _getMapCoordinates(const Vector3 &position);
    void _getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index);
    void _updatePhysicAttributes();

    PhysicAttributes *physics;
    Map *map;
    Vector3 destination;
    Vector3 unknown_14;
    Vector3 last_position;
    Vector3 path_position;
    bool unknown_38;
    bool enabled;
    bool visible;
    bool force_visible;
    float width;
    int unknown_40;
    int unknown_44;
    glitch::video::SColor color;
    PointList path;
    PointList positions;
    ColorList colors;
    IndexList indices;
    PointList unknown_7c;
    PointList unknown_88;
    PointList unknown_94;
    PointList unknown_a0;
    PointList unknown_ac;
    boost::intrusive_ptr<glitch::video::IBuffer> position_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> color_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> index_buffer;
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams;
    float update_distance_squared;
    float attach_distance_squared;
    unsigned int attach_interval;
    unsigned int next_attach_time;
    int attach_attempts;
    float arrival_distance_squared;
};

// Unfinished: equal size, 2 of 289 words differ. The test in front of the last loop compares "last" with "first" in
// retail (cmp r5, r6; blt) and the other way round here. Tried: other declarations of the two variables, six forms of the
// last loop, five of each search loop and -O2.
// Reason: GCC puts the value with the lower SSA version first, and the pass that copies the loop test gives the merged
// "first" a recycled, lower version than "last". Retail had it the other way round. Also tried: 24 combinations of the
// triangle helper and point forms, 32 of accessors (a getLast() accessor turns the second comparison instead) and
// seven -fno-tree flags.
// Read from the tree dumps: jump threading in dom1 makes the merged "first" of the last test, with a number from the
// list of released names, after "last" was numbered in ch. Tried in round 11 (attempts 7 to 9): "used" and explicit
// instances of 13 helpers, nine forms of the vector part, ten forms of the loops with the test inside the body.
// Round 13, with the real headers of libstdc++ 4.4.3: they give 1188 bytes, and 1156 bytes with the same 2 words when the
// path is emptied by _M_erase_at_end() in a file with all GPS functions. What decides is the jump threading of vrp2:
// with path.clear() the test reads "cmp r5, r6; blt" as in retail, but "last >= first" is threaded as well, the blocks
// are visited in another order and the second copy loop of _M_insert_aux() starts from another register (1184 bytes).
// With _M_erase_at_end() nothing is threaded and only the test is turned. A last loop that leaves through "break" when
// isEndTriangle() holds gives retail's test, too, but exchanges r1 and r2 in the load of the triangle (7 words); five
// forms of isEndTriangle() do not change that. Other forms with "break" or "else break": 10 and 14 words. The same
// form for the first loop: 1160 bytes. erase(begin, end): 1164 bytes.
// Round 14, six attempts (searches of 8 to 48 forms). Explicit instances of size(), push_back() and copy_backward(), which
// retail shares, change nothing here; the one of the iterator's operator-() gives 1192 bytes. A last loop whose "continue"
// stands in the body ("for (; last > first; --last) { if (path triangle && !isEndTriangle(triangle)) continue; break; }")
// turns the test as in retail and leaves 2 other words: the last two branches at +0x404 are "bne loop; b exit" instead of
// "beq exit; b loop". GCC chooses between them by the estimate for leaving the loop, which must be 50 percent or more.
// The forms with "last > first" in the loop header have that estimate, but then exchange r1 and r2 (7 words) or turn the
// first test (2 words).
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
        while (last > first && physics->GetPathPosTriangle(last, triangle) && !isEndTriangle(triangle))
            --last;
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
