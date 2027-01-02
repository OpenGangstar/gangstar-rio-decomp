// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "PhysicAttributes.h"

void *CustomAlloc(size_t size);
namespace glitch {
namespace core {
class quaternion {
public:
    quaternion() {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    // Fitted: the loop over the components. It only shows in GCC's estimates for the first half of insertAux(), which GCC removes;
    // with four single assignments the function does not match.
    quaternion &operator=(const quaternion &other)
    {
        for (int i = 0; i < 4; ++i)
            (&X)[i] = (&other.X)[i];
        return *this;
    }

    float X, Y, Z, W;
};
} // namespace core
} // namespace glitch

void GetPos(TriangleUID triangle, vector3df &a, vector3df &b, vector3df &c);
glitch::core::quaternion GetRotationFromTri(TriangleUID triangle);
float AreaFromTri(TriangleUID &triangle);

class LevelObject;

// A place where something may appear.
struct SpawnPointInfo {
    char type; // Name inferred: 3 for roads, 2 and 1 for other materials.
    vector3df position;
    glitch::core::quaternion rotation;
    LevelObject *object; // As in src/game/world/SpawnMgrValidPosition.cpp.
    TriangleUID triangle;
    float area;
};

namespace std {
template <class T> inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}
// The parts of libstdc++ 4.4.3 that the list of the points uses, with its steps in the order of the library.
// GCC finds that the test of the length cannot fail and removes its call, but until then the call counts as an exit of the loops.
void __throw_length_error(const char *) __attribute__((noreturn));
template <class T> struct VectorAllocator {
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
};
template <class T> struct Iterator {
    explicit Iterator(T *const &place) : current(place) {}
    T *const &base() const { return current; }
    T &operator*() const { return *current; }
    T *current;
};
template <class T> inline int operator-(const Iterator<T> &a, const Iterator<T> &b) { return a.base() - b.base(); }
template <class T> inline T *copyBackward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}
template <class T, class Allocator> inline T *copyItems(T *first, T *last, T *result, Allocator &allocator)
{
    for (; first != last; ++first, ++result)
        allocator.construct(&*result, *first);
    return result;
}
template <> class vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > : private VectorAllocator<SpawnPointInfo> {
    typedef SpawnPointInfo T;
    typedef Iterator<T> iterator;
    typedef VectorAllocator<T> Allocator;

public:
    size_t size() const { return size_t(finish - start); }
    size_t max_size() const { return getAllocator().max_size(); }
    void push_back(const T &value)
    {
        if (finish != limit) {
            this->construct(finish, value);
            ++finish;
        } else {
            insertAux(end(), value);
        }
    }

private:
    Allocator &getAllocator() { return *static_cast<Allocator *>(this); }
    const Allocator &getAllocator() const { return *static_cast<const Allocator *>(this); }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    T *allocateItems(size_t count) { return count != 0 ? this->allocate(count) : 0; }
    void freeItems(T *memory, size_t count)
    {
        if (memory)
            this->deallocate(memory, count);
    }
    // _M_check_len().
    size_t checkLength(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    // _M_insert_aux(). push_back() only comes here without room, so GCC removes the first half.
    void insertAux(iterator position, const T &value)
    {
        if (finish != limit) {
            this->construct(finish, *(finish - 1));
            ++finish;
            T copied = value;
            copyBackward(position.base(), finish - 2, finish - 1);
            *position = copied;
        } else {
            const size_t length = checkLength(size_t(1), "vector::_M_insert_aux");
            const size_t before = position - begin();
            T *newStart(allocateItems(length));
            T *newFinish(newStart);
            this->construct(newStart + before, value);
            newFinish = copyItems(start, position.base(), newStart, getAllocator());
            ++newFinish;
            newFinish = copyItems(position.base(), finish, newFinish, getAllocator());
            freeItems(start, limit - start);
            start = newStart;
            finish = newFinish;
            limit = newStart + length;
        }
    }

    T *start;
    T *finish;
    T *limit;
};
} // namespace std

static inline float clampToRange(float value, float low, float high)
{
    return high < value ? high : (low > value ? low : value);
}

static inline vector3df getPosition(const HeightmapVertex &vertex)
{
    return vector3df(float(vertex.x << 2), float(vertex.y << 2), float(vertex.z));
}

// As in src/game/world/TriangleUID.h.
static inline void readPositions(const TriangleUID &triangle, vector3df &a, vector3df &b, vector3df &c)
{
    vector3df *positions[3] = { &a, &b, &c };
    const HeightmapSegment &segment = triangle.getSegment();
    const unsigned short *vertices = triangle.getTriangle().vertices;
    for (int i = 0; i < 3; ++i)
        *positions[i] = getPosition(segment.vertices[vertices[i]]);
}

// Centre of a triangle.
static inline vector3df getAverage(const vector3df &a, const vector3df &b, const vector3df &c)
{
    vector3df center;
    center.v[0] = (a.v[0] + b.v[0] + c.v[0]) * (1.0f / 3.0f);
    center.v[1] = (a.v[1] + b.v[1] + c.v[1]) * (1.0f / 3.0f);
    center.v[2] = (a.v[2] + b.v[2] + c.v[2]) * (1.0f / 3.0f);
    return center;
}

// Appends a spawn point for the centre of each triangle in the zone: pavements for pedestrians (0), roads or water
// for vehicles (1) and pavements for type 5. Only road points carry a rotation.
void PhysicAttributes::FillPointsFromZone(int type, int category, const aabbox3df &zone,
                                          std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > &points)
{
    static const int walkMaterials[] = { 1, 2 };
    static const int otherMaterials[] = { 1, 2 };
    static const int roadMaterials[] = { 0 };
    static const int waterMaterials[] = { 6 };
    unsigned int materialCount = 0;
    const int *materials = 0;
    if (type == 0) {
        materials = walkMaterials;
        materialCount = 2;
    } else if (type == 5) {
        materials = otherMaterials;
        materialCount = 2;
    } else if (type == 1) {
        if (category == 0 || category == 1) {
            materials = roadMaterials;
            materialCount = 1;
        } else if (category == 2) {
            materials = waterMaterials;
            materialCount = 1;
        }
    } else {
        return;
    }
    for (unsigned int m = 0; m < materialCount; ++m) {
        const int material = materials[m];
        for (int i = 0; i < gPhysicMgr.segments.size(); ++i) {
            const int layer = gPhysicMgr.segments[i].materials[material];
            if (layer == 0xfe)
                continue;
            const unsigned int triangleCount = gPhysicMgr.segments[i].layers[layer].triangles.size();
            for (unsigned int t = 0; t < triangleCount; ++t) {
                const int layerIndex = gPhysicMgr.segments[i].materials[material];
                TriangleUID triangle(i, layerIndex, t);
                vector3df a, b, c;
                readPositions(triangle, a, b, c);
                vector3df cornerA, cornerB, cornerC;
                GetPos(triangle, cornerA, cornerB, cornerC); // Retail ignores the result.
                const vector3df center = getAverage(a, b, c);
                const float height = clampToRange(center.v[2], zone.MinEdge.v[2], zone.MaxEdge.v[2]);
                bool isInside = zone.MinEdge.v[0] <= center.v[0] && zone.MaxEdge.v[0] >= center.v[0];
                if (!(zone.MinEdge.v[1] <= center.v[1] && zone.MaxEdge.v[1] >= center.v[1]))
                    isInside = false;
                if (!(zone.MinEdge.v[2] <= height && zone.MaxEdge.v[2] >= height))
                    isInside = false;
                if (isInside) {
                    glitch::core::quaternion rotation(0.0f, 0.0f, 0.0f, 0.0f);
                    int surface;
                    if (material == 0) {
                        surface = 3;
                        rotation = GetRotationFromTri(triangle);
                    } else if (material == 1) {
                        surface = 2;
                    } else {
                        surface = 1;
                    }
                    SpawnPointInfo info = { surface, center, rotation, 0, triangle, AreaFromTri(triangle) };
                    points.push_back(info);
                }
            }
        }
    }
}
