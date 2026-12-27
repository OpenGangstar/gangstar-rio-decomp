// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char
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
    return b < a ? b : a;
}
static inline const float &maximum(const float &a, const float &b)
{
    return a < b ? b : a;
}

static inline vector3df toPosition(const HeightmapVertex &vertex)
{
    return vector3df(vertex.x * 4, vertex.y * 4, vertex.z);
}

static inline bool isInBounds(const vector3df &p, const vector3df &a, const vector3df &b, const vector3df &c)
{
    const float minX = minimum(a.X, minimum(b.X, c.X));
    const float minY = minimum(a.Y, minimum(b.Y, c.Y));
    const float maxX = maximum(a.X, maximum(b.X, c.X));
    const float maxY = maximum(a.Y, maximum(b.Y, c.Y));
    return !(minX > p.X || maxX < p.X || minY > p.Y || maxY < p.Y);
}

static inline bool isInside(const vector3df &p, const vector3df &a, const vector3df &b, const vector3df &c)
{
    if ((p.Y - a.Y) * (b.X - a.X) - (p.X - a.X) * (b.Y - a.Y) < 0.0f)
        return false;
    if ((p.Y - b.Y) * (c.X - b.X) - (p.X - b.X) * (c.Y - b.Y) < 0.0f)
        return false;
    if ((p.Y - c.Y) * (a.X - c.X) - (p.X - c.X) * (a.Y - c.Y) < 0.0f)
        return false;
    return true;
}

// Not matching: 1,316 bytes, retail 1,288. The tests and the arithmetic are retail's. Open points: retail sets the loop
// index with a separate instruction instead of reusing the leaf bit, exchanges the operands of the outer minimum and
// maximum comparisons, reads position.Z earlier and puts the block without a floor after the loop.
// The triangle below a position with the greatest height, which is returned with it.
TriangleUID PhysicAttributes::GetTriangleFromPos(const vector3df &position, float &height)
{
    const KDTreeNode *node = s_KDTree;
    while (node->isInner)
        node = (&position.X)[node->axis] > node->split ? node->right : node->left;
    const unsigned int count = node->triangleCount;
    const TriangleUID *const triangles = &s_kdTreeTriangles[node->firstTriangle];
    TriangleUID found;
    vector3df a, b, c;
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
        if (!isInBounds(position, a, b, c))
            continue;
        if (!isInside(position, a, b, c))
            continue;
        const float area = (b.Y - a.Y) * (a.X - c.X) - (a.Y - c.Y) * (b.X - a.X);
        if (area == 0.0f)
            continue;
        const float scale = 1.0f / area;
        const float u = ((c.Y - a.Y) * (position.X - c.X) - (c.X - a.X) * (position.Y - c.Y)) * scale;
        const float v = ((b.Y - c.Y) * (position.X - b.X) - (b.X - c.X) * (position.Y - b.Y)) * scale;
        const float ground = a.Z + u * (b.Z - a.Z) - (1.0f - u - v) * (a.Z - c.Z);
        const float distance = position.Z + 150.0f - ground;
        const float previous = position.Z + 150.0f - height;
        if ((distance > 0.0f && (distance < previous || previous < 0.0f)) || height == -999999.0f) {
            height = ground;
            found = leafTriangle;
        }
    }
    switch (found.getValue()) {
    case -1:
        break;
    default:
        return found;
    }
    if (gPhysicWarnings)
        glf::Console::Println("WARNING: NO FLOOR DETECTED FOR POSITION: %f %f %f\n", position.X, position.Y, position.Z);
    height = 999999.0f;
    return TriangleUID();
}
