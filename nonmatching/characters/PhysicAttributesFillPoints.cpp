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
    if (finish != limit) {
        new (static_cast<void *>(finish)) T(*(finish - 1));
        ++finish;
        const T copy = value;
        for (T *item = finish - 2; item != position.base(); --item)
            *item = *(item - 1);
        *position.base() = copy;
    } else {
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

// Not matching: 2,128 bytes in retail; the size here is close, no section is exact except the read of the layer. Sections:
//   0x000 lists of materials                        same shape, other registers
//   0x040 test of the outer loop, first segment     different: retail steps the outer index at the bottom
//   0x0d4 layer and triangle count of a segment     exact
//   0x130 identifier, vertices of the triangle      retail loads the segment array again after it writes the identifier
//   0x20c sum of the corners, GetPos                same shape, other registers
//   0x300 zone test                                 one instruction
//   0x390 rotation, record                          same shape, other registers
//   0x4a8 other materials, step of the triangles    same shape; retail puts the segment step at the end
//   0x59c growth of the list                        same shape, other registers
//   0x744 steps of the segments and the materials   different place
// Needed: the outer index is stepped at the top and its limit converted before the loop, so that the test stays at the
// top as in retail; the vertex indices through a pointer; min() and max() of the library for the growth.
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
    for (int m = 0; m < count;) {
        const int material = materials[m++];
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
