// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// SpawnZone::UpdateVisiblePoints. Partial layouts; members without a retail accessor have inferred names.
#include <stddef.h>

extern "C" long lrand48();
extern "C" void *memmove(void *destination, const void *source, size_t size);
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int unknown);

inline void *operator new(size_t, void *place) throw() { return place; }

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
    T getDistanceFrom(const vector3d &other) const
    {
        const T x = X - other.X;
        const T y = Y - other.Y;
        const T z = Z - other.Z;
        return __builtin_sqrtf(x * x + y * y + z * z);
    }

    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

template <class T> class GameAllocator {};

namespace __gnu_cxx {
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &position) : current(position) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(const difference_type &count) const { return __normal_iterator(current + count); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline bool operator==(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() == right.base();
}

template <typename Iterator, typename Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

template <typename Iterator, typename Container>
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}
}

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));

template <typename T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

// The parts of libstdc++'s vector that are used here, in the shape of GCC 4.4.
template <class T, class Alloc = GameAllocator<T> >
class vector : private Alloc {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    size_t size() const; // Retail calls this function where it checks the length.
    size_t count() const { return finish - start; }
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    T &operator[](size_t index) { return start[index]; }
    void clear()
    {
        destroy(start, finish);
        finish = start;
    }
    void push_back(const T &value)
    {
        if (finish != endOfStorage) {
            construct(finish, value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    static void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            first->~T();
    }
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    static T *copy(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            construct(result, *first);
        return result;
    }
    static T *allocate(size_t count)
    {
        return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
    }
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        if (finish != endOfStorage) {
            construct(finish, *(finish - 1));
            ++finish;
            T const copied = value;
            memmove(position.base() + 1, position.base(), (finish - 2 - position.base()) * sizeof(T));
            *position = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart = allocate(length);
        T *newFinish = newStart;
        construct(newStart + before, value);
        newFinish = copy(start, position.base(), newStart);
        ++newFinish;
        newFinish = copy(position.base(), finish, newFinish);
        destroy(start, finish);
        if (start)
            CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

template <typename Iterator>
inline void iter_swap(Iterator a, Iterator b)
{
    const __typeof__(**(Iterator *)0) value = *a;
    *a = *b;
    *b = value;
}

template <typename Iterator>
inline void random_shuffle(Iterator first, Iterator last)
{
    if (first != last)
        for (Iterator i = first + 1; i != last; ++i)
            std::iter_swap(i, first + (lrand48() % ((i - first) + 1)));
}
}

struct Rtti;
class Vehicle;

// Only the called positions of the virtual table are known.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual void unknownSlot44();
    virtual void unknownSlot48();
    virtual void unknownSlot4c();
    virtual void unknownSlot50();
    virtual void unknownSlot54();
    virtual void unknownSlot58();
    virtual void unknownSlot5c();
    virtual void unknownSlot60();
    virtual void unknownSlot64();
    virtual void unknownSlot68();
    virtual vector3df getPosition() const;
    virtual void unknownSlot70();
    virtual void unknownSlot74();
    virtual vector3df getForward() const;
    virtual void unknownSlot7c();
    virtual void unknownSlot80();
    virtual void unknownSlot84();
    virtual void unknownSlot88();
    virtual void unknownSlot8c();
    virtual void unknownSlot90();
    virtual void unknownSlot94();
    virtual void unknownSlot98();
    virtual void unknownSlot9c();
    virtual float getSpeed() const;
    virtual void unknownSlota4();
    virtual void unknownSlota8();
    virtual void unknownSlotac();
    virtual void unknownSlotb0();
    virtual void unknownSlotb4();
    virtual void unknownSlotb8();
    virtual void unknownSlotbc();
    virtual void unknownSlotc0();
    virtual void unknownSlotc4();
    virtual void unknownSlotc8();
    virtual void unknownSlotcc();
    virtual void unknownSlotd0();
    virtual void unknownSlotd4();
    virtual void unknownSlotd8();
    virtual void unknownSlotdc();
    virtual void unknownSlote0();
    virtual void unknownSlote4();
    virtual void unknownSlote8();
    virtual void unknownSlotec();
    virtual void unknownSlotf0();
    virtual void unknownSlotf4();
    virtual void unknownSlotf8();
    virtual void unknownSlotfc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
    virtual Vehicle *getVehicle() const;

    unsigned char unknown_04[32];
    void *sceneNode;
    unsigned char unknown_28[40];
    int metatype;
    unsigned char unknown_54[52];
};


// Horizontal coordinates are stored in units of four.
struct HeightmapVertex {
    vector3df toPosition() const { return vector3df(x * 4, y * 4, z); }

    short x;
    short y;
    short z;
};

struct HeightmapTriangle {
    unsigned char unknown_00[12];
    unsigned short vertices[3];
    unsigned char unknown_12[14];
};

struct HeightmapLayer {
    HeightmapTriangle *triangles;
    unsigned char unknown_04[24];
};

struct HeightmapSegment {
    unsigned char unknown_00[8];
    HeightmapLayer *layers;
    int unknown_0c[2];
    HeightmapVertex *vertices;
    int unknown_18[3];
};

struct PhysicMgr {
    unsigned char unknown_00[12];
    HeightmapSegment *segments;
};

extern PhysicMgr gPhysicMgr;

// Names one triangle of the height map. All bits set means no triangle.
class TriangleUID {
public:
    bool isValid() const { return *reinterpret_cast<const int *>(this) != -1; }
    void getHeightmapPositions(vector3df &a, vector3df &b, vector3df &c) const
    {
        vector3df *positions[3] = { &a, &b, &c };
        const HeightmapSegment &segment = getSegment();
        const unsigned short *vertices = getTriangle().vertices;
        for (int i = 0; i < 3; ++i)
            *positions[i] = segment.vertices[vertices[i]].toPosition();
    }

private:
    const HeightmapSegment &getSegment() const { return gPhysicMgr.segments[m_segment]; }
    const HeightmapLayer &getLayer() const { return getSegment().layers[m_layer]; }
    const HeightmapTriangle &getTriangle() const { return getLayer().triangles[m_triangle]; }

    unsigned short m_unknown_00 : 1;
    unsigned short m_triangle : 15;
    unsigned short m_layer : 3;
    unsigned short m_segment : 13;
};

struct SpawnPointInfo {
    int unknown_00;
    vector3df position;
    float rotation[4];
    LevelObject *owner;
    TriangleUID triangle;
    float area;
};

struct SpawnInfo {
    unsigned char unknown_00[28];
    vector3df innerCenter;
    vector3df outerCenter;
};

extern SpawnInfo gSpawnInfos[];

inline const SpawnInfo &getSpawnInfo(int kind)
{
    switch (kind) {
    case 0:
        // As in SpawnZone.cpp: the default code comes first when this case is merged late.
        return gSpawnInfos[kind];
    case 1:
        return gSpawnInfos[1];
    case 2:
        return gSpawnInfos[2];
    case 3:
        return gSpawnInfos[3];
    case 4:
        return gSpawnInfos[4];
    case 5:
        return gSpawnInfos[5];
    default:
        return gSpawnInfos[0];
    }
}

class SpawnPoint : public LevelObject {
public:
    int kind;
    unsigned char unknown_8c[12];
};

class SpawnZone : public SpawnPoint {
public:
    void UpdateVisiblePoints();
    bool IsPointVisible(const vector3df &position) const;

private:
    float box[6];
    std::vector<const SpawnPointInfo *> visiblePoints;
    void *name;
    std::vector<SpawnPointInfo> points;
    int unknown_cc;
    int unknown_d0;
    float visibleArea;
    vector3df lastCenter; // The spawn center at the last update.
};

// Collects the points in range again when the spawn center has moved ten metres.
void SpawnZone::UpdateVisiblePoints()
{
    const vector3df &center = getSpawnInfo(kind).innerCenter;
    if (center.getDistanceFrom(lastCenter) < 1000.0f)
        return;
    lastCenter = center;
    visibleArea = 0.0f;
    visiblePoints.clear();
    for (size_t i = 0; i < points.count(); ++i) {
        const SpawnPointInfo &info = points[i];
        bool isVisible = false;
        if (info.owner) {
            isVisible = IsPointVisible(info.owner->getPosition());
        } else if (info.triangle.isValid()) {
            vector3df a, b, c;
            info.triangle.getHeightmapPositions(a, b, c);
            isVisible = IsPointVisible(a) || IsPointVisible(b) || IsPointVisible(c);
            if (isVisible)
                visibleArea += info.area;
        }
        if (isVisible)
            visiblePoints.push_back(&info);
    }
    std::random_shuffle(visiblePoints.begin(), visiblePoints.end());
}
