// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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
    return vector3df(vertex.x * 4, vertex.y * 4, vertex.z);
}

static inline bool isOutside(const vector3df &position, float minimumX, float minimumY, float maximumX, float maximumY)
{
    return minimumX > position.X || position.X > maximumX || minimumY > position.Y || position.Y > maximumY;
}

// Not matching: 1,288 bytes as in retail, but the order of the blocks differs. Sections, by retail offset:
//   0x000 walk of the tree, set-up               different: retail sets the loop index apart from the leaf bit
//   0x0ac corners of the triangle                same shape, other registers
//   0x1c8 box                                    operands of the outer minimum and maximum comparisons exchanged
//   0x31c step and return                        exact, but retail has them before the edge tests, here they are last
//   0x374 edge tests                             load of position.Z
//   0x3f0 height                                 same shape, other registers
//   0x478 comparison with the best, warning      order of the blocks
// Round 9, one attempt: the edges as vectors that pass through a by-value argument, which fits the same test in
// ComputeShortestPath, changes nothing in the order of the blocks and moves the load of position.Z.
// Needed: position.Z read before the edge tests, the box test as a function that takes the position, a signed index.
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
    for (int i = 0; i < count; ++i) {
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
        if ((position.Y - a.Y) * (b.X - a.X) - (position.X - a.X) * (b.Y - a.Y) < 0.0f || (position.Y - b.Y) * (c.X - b.X) - (position.X - b.X) * (c.Y - b.Y) < 0.0f || (position.Y - c.Y) * (a.X - c.X) - (position.X - c.X) * (a.Y - c.Y) < 0.0f)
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
        if ((distance > 0.0f && (distance < previous || previous < 0.0f)) || height == -999999.0f) {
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
