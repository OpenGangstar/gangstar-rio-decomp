// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Helper and parameter names in this file are inferred; the library has no names for inlined functions.
#include "PhysicAttributes.h"

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
} // namespace glf

extern bool gPhysicWarnings;

static inline const float &minimum(const float &a, const float &b)
{
    return a < b ? a : b;
}
static inline const float &maximum(const float &a, const float &b)
{
    return a < b ? b : a;
}

// A vertex in world units: X and Y are stored divided by 4.
static inline vector3df toPosition(const HeightmapVertex &vertex)
{
    vector3df result;
    result.v[0] = vertex.x * 4;
    result.v[1] = vertex.y * 4;
    result.v[2] = vertex.z;
    return result;
}

static inline bool isOutside(const vector3df &position, float minimumX, float minimumY, float maximumX, float maximumY)
{
    return minimumX > position.v[0] || position.v[0] > maximumX || minimumY > position.v[1] || position.v[1] > maximumY;
}

static inline vector3df difference(const vector3df &a, const vector3df &b)
{
    vector3df result;
    result.v[0] = a.v[0] - b.v[0];
    result.v[1] = a.v[1] - b.v[1];
    result.v[2] = a.v[2] - b.v[2];
    return result;
}

static inline float cross(const vector3df &a, const vector3df &b)
{
    return a.v[1] * b.v[0] - a.v[0] * b.v[1];
}

// Whether p lies on the inner side of all three edges, seen from above. The loop tests the first two edges and the third
// follows it. This arrangement is fitted to retail's registers: the first pair in front of the loop, the test of i and the
// flag decide the estimates and the order of the operands. The original may have been written differently.
static inline bool isInTriangle(const vector3df &p, const vector3df &a, const vector3df &b, const vector3df &c)
{
    vector3df from = a;
    vector3df to = b;
    vector3df offset = difference(p, from);
    vector3df edge = difference(to, from);
    bool isBehind = false;
    for (int i = 0; i < 2 && !isBehind; ++i) {
        if (i == 1) {
            from = to;
            to = c;
            offset = difference(p, from);
            edge = difference(to, from);
        }
        isBehind = cross(offset, edge) < 0.0f;
    }
    if (isBehind)
        return false;
    from = c;
    to = a;
    offset = difference(p, from);
    edge = difference(to, from);
    return !(cross(offset, edge) < 0.0f);
}

// Whether ground is a better height for the position than height: less than 150 units above it, and either higher than
// height or height itself is more than 150 units above the position.
// Stand-in: "used" only delays the expansion of this helper until the branches are estimated. It does not show that retail
// kept a copy of it.
__attribute__((used)) static inline bool isNearer(const float &positionZ, const float &ground, const float &height)
{
    const float distance = positionZ + 150.0f - ground;
    const float previous = positionZ + 150.0f - height;
    if (!(distance > 0.0f))
        return false;
    if (distance < previous)
        return true;
    return previous < 0.0f;
}

// The triangle below a position with the greatest height, which is returned with it.
TriangleUID PhysicAttributes::GetTriangleFromPos(const vector3df &position, float &height)
{
    const KDTreeNode *node = s_KDTree;
    for (bool inner = node->isInner; inner; inner = node->isInner)
        node = position.v[node->axis] > node->split ? node->right : node->left;
    const unsigned int count = node->triangleCount;
    TriangleUID found;
    vector3df a, b, c;
    const TriangleUID *const triangles = &s_kdTreeTriangles[node->firstTriangle];
    for (unsigned int i = 0; i < count; ++i) {
        const TriangleUID &leafTriangle = triangles[i];
        const HeightmapSegment &segment = leafTriangle.getSegment();
        const HeightmapTriangle &triangle = leafTriangle.getTriangle();
        const NeighborsFlag &flags = gPhysicMgr.neighborsFlags[triangle.neighborsFlag];
        if (!flags.unknown_1 && flags.unknown_2)
            continue;
        const unsigned short *const vertices = triangle.vertices;
        a = toPosition(segment.vertices[vertices[0]]);
        b = toPosition(segment.vertices[vertices[1]]);
        c = toPosition(segment.vertices[vertices[2]]);
        const float minimumX = minimum(minimum(c.v[0], b.v[0]), a.v[0]);
        const float minimumY = minimum(minimum(c.v[1], b.v[1]), a.v[1]);
        const float maximumX = maximum(a.v[0], maximum(b.v[0], c.v[0]));
        const float maximumY = maximum(a.v[1], maximum(b.v[1], c.v[1]));
        if (isOutside(position, minimumX, minimumY, maximumX, maximumY))
            continue;
        const float positionZ = position.v[2];
        if (!isInTriangle(position, a, b, c))
            continue;
        const vector3df ab = b - a;
        const float area = ab.v[0] * -(a.v[1] - c.v[1]) + ab.v[1] * (a.v[0] - c.v[0]);
        if (area == 0.0f)
            continue;
        const float scale = 1.0f / area;
        const float u = ((c.v[1] - a.v[1]) * (position.v[0] - c.v[0]) - (c.v[0] - a.v[0]) * (position.v[1] - c.v[1])) * scale;
        const float v = ((b.v[1] - c.v[1]) * (position.v[0] - b.v[0]) - (b.v[0] - c.v[0]) * (position.v[1] - b.v[1])) * scale;
        const float ground = a.v[2] + u * (b.v[2] - a.v[2]) - (1.0f - u - v) * (a.v[2] - c.v[2]);
        // -999999 means that no height has been found yet; see SetHeightAttributes().
        if (isNearer(positionZ, ground, height) || height == -999999.0f) {
            height = ground;
            found = leafTriangle;
        }
    }
    if (found.isValid())
        return found;
    if (gPhysicWarnings)
        glf::Console::Println("WARNING: NO FLOOR DETECTED FOR POSITION: %f %f %f\n", position.v[0], position.v[1], position.v[2]);
    height = 999999.0f;
    return TriangleUID();
}
