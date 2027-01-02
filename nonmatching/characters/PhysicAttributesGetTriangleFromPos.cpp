// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time
#include "../../src/game/characters/PhysicAttributes.h"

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

static inline vector3df toPosition(const HeightmapVertex &vertex)
{
    vector3df result;
    result.X = vertex.x * 4;
    result.Y = vertex.y * 4;
    result.Z = vertex.z;
    return result;
}

static inline bool isOutside(const vector3df &position, float minimumX, float minimumY, float maximumX, float maximumY)
{
    return minimumX > position.X || position.X > maximumX || minimumY > position.Y || position.Y > maximumY;
}

__attribute__((used)) static inline float side(const vector3df &p, const vector3df &a, const vector3df &b)
{
    return (p.Y - a.Y) * (b.X - a.X) - (p.X - a.X) * (b.Y - a.Y);
}
static inline bool isInTriangle(const vector3df &p, const vector3df &a, const vector3df &b, const vector3df &c)
{
    if (side(p, a, b) < 0.0f)
        return false;
    if (side(p, b, c) < 0.0f)
        return false;
    return !(side(p, c, a) < 0.0f);
}
static inline bool isNearer(float distance, float previous)
{
    if (!(distance > 0.0f))
        return false;
    if (distance < previous)
        return true;
    return previous < 0.0f;
}

// Not matching: retail's size (1,288 bytes) and retail's instructions in retail's order, but 53 words name other
// registers. Sections, by retail offset:
//   0x000 walk of the tree, set-up               equal
//   0x0ac corners of the triangle, box           a.X is in s11 and a.Y in s10, the reverse of retail
//   0x374 edge tests, height, comparison         other registers. Retail computes position.X - a.X before b.Y - a.Y,
//                                                we compute it after; the other registers seem to follow from that
//   0x490 warning                                equal
// Round 9, one attempt. Round 10, six attempts. Round 13, six attempts (searches), which found what was missing:
// toPosition() fills a local vector, so that the numbers of its values are above those of the box; the walk tests a local
// copy of the leaf bit; count is read before the vectors are cleared and the address of the triangles after; the
// comparison is a helper with three returns whose result goes through a local flag. side() is "used" because it is still
// a call in retail when GCC estimates the profile.
// The triangle below a position with the greatest height, which is returned with it.
TriangleUID PhysicAttributes::GetTriangleFromPos(const vector3df &position, float &height)
{
    const KDTreeNode *node = s_KDTree;
    for (bool inner = node->isInner; inner; inner = node->isInner)
        node = (&position.X)[node->axis] > node->split ? node->right : node->left;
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
        const float minimumX = minimum(minimum(c.X, b.X), a.X);
        const float minimumY = minimum(minimum(c.Y, b.Y), a.Y);
        const float maximumX = maximum(a.X, maximum(b.X, c.X));
        const float maximumY = maximum(a.Y, maximum(b.Y, c.Y));
        if (isOutside(position, minimumX, minimumY, maximumX, maximumY))
            continue;
        const float top = position.Z;
        if (!isInTriangle(position, a, b, c))
            continue;
        const float area = (b.X - a.X) * -(a.Y - c.Y) + (b.Y - a.Y) * (a.X - c.X);
        if (area == 0.0f)
            continue;
        const float scale = 1.0f / area;
        const float u = ((c.Y - a.Y) * (position.X - c.X) - (c.X - a.X) * (position.Y - c.Y)) * scale;
        const float v = ((b.Y - c.Y) * (position.X - b.X) - (b.X - c.X) * (position.Y - b.Y)) * scale;
        const float ground = a.Z + u * (b.Z - a.Z) - (1.0f - u - v) * (a.Z - c.Z);
        const float distance = top + 150.0f - ground;
        const float previous = top + 150.0f - height;
        bool isBetter = false;
        if (isNearer(distance, previous))
            isBetter = true;
        else if (height == -999999.0f)
            isBetter = true;
        if (isBetter) {
            height = ground;
            found = leafTriangle;
        }
    }
    if (found.isValid())
        return found;
    if (gPhysicWarnings)
        glf::Console::Println("WARNING: NO FLOOR DETECTED FOR POSITION: %f %f %f\n", position.X, position.Y, position.Z);
    height = 999999.0f;
    return TriangleUID();
}
