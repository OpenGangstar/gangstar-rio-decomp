// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/characters/PhysicAttributes.h"

void *CustomAlloc(size_t size);
namespace glitch {
namespace core {
class quaternion {
public:
    quaternion() {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion &operator=(const quaternion &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }

    float X, Y, Z, W;
};
} // namespace core
} // namespace glitch

void GetPos(TriangleUID triangle, vector3df &a, vector3df &b, vector3df &c);
glitch::core::quaternion GetRotationFromTri(TriangleUID triangle);
float AreaFromTri(TriangleUID &triangle);

struct Rotation {
    float values[4];
};

// A place where something may appear.
struct SpawnPointInfo {
    char type; // Name inferred: 3 for roads, 2 and 1 for other materials.
    vector3df position;
    Rotation rotation;
    int unknown_20;
    TriangleUID triangle;
    float area;
};

namespace std {
template <class T> inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}
template <class T> inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}
template <class T>
inline T *copyItems(T *first, T *last, T *result)
{
    for (; first != last; ++first, ++result)
        new (static_cast<void *>(result)) T(*first);
    return result;
}

template <class T, class Allocator>
inline void vector<T, Allocator>::_M_insert_aux(__gnu_cxx::__normal_iterator<T *, vector> position, const T &value)
{
    {
        const size_t maximum = size_t(-1) / sizeof(T);
        const size_t oldCount = size();
        const size_t length = oldCount + max(oldCount, size_t(1));
        const size_t count = length < oldCount ? maximum : min(length, maximum);
        const size_t before = position.base() - start;
        T *const newStart = count ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
        new (static_cast<void *>(newStart + before)) T(value);
        T *newFinish = copyItems(start, position.base(), newStart);
        ++newFinish;
        newFinish = copyItems(position.base(), finish, newFinish);
        if (start)
            CustomFree(start, 0);
        start = newStart;
        finish = newFinish;
        limit = newStart + count;
    }
}
// Without the hint of the shared header, so that the growth is inlined here.
template <>
inline void vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> >::push_back(const SpawnPointInfo &value)
{
    if (finish != limit) {
        new (static_cast<void *>(finish)) SpawnPointInfo(value);
        ++finish;
    } else {
        _M_insert_aux(__gnu_cxx::__normal_iterator<SpawnPointInfo *, vector>(finish), value);
    }
}
} // namespace std

static inline float clampToRange(float value, float low, float high)
{
    return high < value ? high : (low > value ? low : value);
}

static inline vector3df getPosition(const HeightmapVertex &vertex)
{
    return vector3df(float(vertex.x << 2), float(vertex.y << 2), float(vertex.z));
}

// Centre of a triangle of the height map.
static inline vector3df getCenter(const TriangleUID &triangle)
{
    const HeightmapSegment &segment = triangle.getSegment();
    const HeightmapTriangle &corners = triangle.getTriangle();
    const unsigned short *const indices = corners.vertices;
    const HeightmapVertex *const vertices = segment.vertices;
    const vector3df a = getPosition(vertices[indices[0]]);
    const vector3df b = getPosition(vertices[indices[1]]);
    const vector3df c = getPosition(vertices[indices[2]]);
    vector3df unusedA, unusedB, unusedC;
    GetPos(triangle, unusedA, unusedB, unusedC); // Retail ignores the result.
    vector3df center;
    center.X = (a.X + b.X + c.X) * (1.0f / 3.0f);
    center.Y = (a.Y + b.Y + c.Y) * (1.0f / 3.0f);
    center.Z = (a.Z + b.Z + c.Z) * (1.0f / 3.0f);
    return center;
}

// Not matching: 2,124 bytes, retail 2,128; 141 instructions differ when registers are ignored. Sections, by retail offset:
//   0x000 lists of materials                        same shape, other registers; retail has types 5 and 1 at the end
//   0x040 test of the outer loop, first segment     different: retail steps the outer index at the bottom
//   0x0d4 layer and triangle count of a segment     exact
//   0x130 identifier, vertices of the triangle      retail loads the segment array again after it writes the identifier
//   0x20c sum of the corners, GetPos                same shape, other registers
//   0x300 zone test                                 one instruction
//   0x390 rotation, record                          same shape, other registers
//   0x4a8 other materials, step of the triangles    same shape; retail puts the segment step behind the growth
//   0x59c growth of the list                        limit of the new length: order of the blocks
//   0x744 steps of the segments and the materials   different place
// Needed: the outer index is stepped in the loop test, so that the test stays at the top as in retail; the vertex indices
// through a pointer; min() and max() of the library for the growth, without its branch for free capacity: then the
// growth is frequent enough to come before the steps of the loops, as in retail.
// Round 10, six attempts: forms of the outer loop (28), of the new length and of the memory partitions (32), growth
// without the free-capacity branch (24), forms of the zone test (36) and its type (24), the growth or the sizes
// as explicit instances with inlining limits (28). None makes GCC load the segment array a second time.
// Round 13, four attempts (16, 24, 48 and 49 forms), no gain: the position filled field by field, the steps of the three
// loops (an index stepped in the body gives retail's head of the outer loop, but not its step at the bottom), the length
// as in the library, the identifier built in other ways, the centre taken from a copy of the identifier,
// CreateFixtureForTri in the same file.
// Round 15, two attempts (36 and 48 forms), no gain: the identifier declared outside the loops or copied, the skip of a
// segment as a nested condition, other heads of the outer loop, the centre by value, the segment kept as a reference.
// Round 19, three attempts (48, 48 and 48 forms): the function is not one instruction short, the near size is chance. A
// material index that is stepped before the test from -1 gives 139 differing instructions but 2,112 bytes. With -fno-
// tree-vrp GCC keeps the test of the new length for zero, which retail has, but 190 or more instructions differ.
// Without effect: matching functions of the class in front, types and operators of the material loop, the limit of the
// new length written out.
// Appends a spawn point for the centre of each triangle in the zone: pavements for pedestrians (0), roads or water
// for vehicles (1) and pavements for type 5. Only road points carry a rotation.
void PhysicAttributes::FillPointsFromZone(int type, int category, const aabbox3df &zone,
                                          std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > &points)
{
    static const int walkMaterials[] = { 1, 2 };
    static const int otherMaterials[] = { 1, 2 };
    static const int roadMaterials[] = { 0 };
    static const int waterMaterials[] = { 6 };
    const int *materials = 0;
    int materialCount = 0;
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
    const unsigned int count = materialCount;
    for (unsigned int m = 0; m++ < count;) {
        const int material = materials[m - 1];
        for (unsigned int i = 0; i < gPhysicMgr.segments.size(); ++i) {
            const int layer = gPhysicMgr.segments[i].materials[material];
            if (layer == 0xfe)
                continue;
            const unsigned int triangleCount = gPhysicMgr.segments[i].layers[layer].triangles.size();
            for (unsigned int t = 0; t < triangleCount; ++t) {
                const int layerIndex = gPhysicMgr.segments[i].materials[material] & 7;
                TriangleUID triangle(i, layerIndex, t);
                const vector3df center = getCenter(triangle);
                const float height = clampToRange(center.Z, zone.MinEdge.Z, zone.MaxEdge.Z);
                bool isInside = zone.MinEdge.X <= center.X && zone.MaxEdge.X >= center.X;
                if (!(zone.MinEdge.Y <= center.Y && zone.MaxEdge.Y >= center.Y))
                    isInside = false;
                if (!(zone.MinEdge.Z <= height && zone.MaxEdge.Z >= height))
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
                    SpawnPointInfo info = SpawnPointInfo();
                    info.type = surface;
                    info.position = center;
                    __builtin_memcpy(&info.rotation, &rotation, sizeof(info.rotation));
                    info.triangle = triangle;
                    info.area = AreaFromTri(triangle);
                    points.push_back(info);
                }
            }
        }
    }
}
