// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define PHYSIC_VECTOR_OPERATORS_CALLED
#define PHYSIC_CROSS_PRODUCT_CALLED
#include "../../src/game/characters/PhysicAttributes.h"

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
} // namespace glf

static const float NO_HEIGHT = 999999.0f;

static inline vector3df toPosition(const HeightmapVertex &vertex)
{
    return vector3df(vertex.x * 4, vertex.y * 4, vertex.z);
}

static inline vector3df difference(const vector3df &a, const vector3df &b)
{
    vector3df result(a);
    result.X -= b.X;
    result.Y -= b.Y;
    result.Z -= b.Z;
    return result;
}

// Makes a triangle the current one of a record.
static inline bool isPresent(const TriangleUID &triangle)
{
    switch (triangle.isValid()) {
    case false:
        return false;
    default:
        return true;
    }
}

static inline void setTriangle(PhysicInfo &info, const TriangleUID &triangle)
{
    info.triangle = triangle;
    info.triangle.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
    const vector3df edge1 = difference(info.vertex2, info.vertex1);
    const vector3df edge0 = difference(info.vertex0, info.vertex1);
    info.normal = edge1.crossProduct(edge0).normalize();
    info.active = true;
}

static inline TriangleUID getCornerNeighbor(const TriangleUID &triangle, int index)
{
    const HeightmapTriangle &data = triangle.getTriangle();
    const TriangleUID *const neighbors =
        data.cornerNeighborCount ? &gPhysicMgr.cornerNeighbors[data.firstCornerNeighbor] : 0;
    return neighbors[index];
}

static inline void loadPositions(PhysicInfo &info)
{
    const HeightmapSegment &segment = info.triangle.getSegment();
    const unsigned short *const vertices = info.triangle.getTriangle().vertices;
    info.vertex0 = toPosition(segment.vertices[vertices[0]]);
    info.vertex1 = toPosition(segment.vertices[vertices[1]]);
    info.vertex2 = toPosition(segment.vertices[vertices[2]]);
}

static inline bool isInside(const vector3df p, const vector3df a, const vector3df b, const vector3df c)
{
    return (p.Y - a.Y) * (b.X - a.X) - (p.X - a.X) * (b.Y - a.Y) >= 0.0f
        && (p.Y - b.Y) * (c.X - b.X) - (p.X - b.X) * (c.Y - b.Y) >= 0.0f
        && (p.Y - c.Y) * (a.X - c.X) - (p.X - c.X) * (a.Y - c.Y) >= 0.0f;
}

// Not matching: size equal, 181 of 381 words. The block with the epilogue stands after the first return instead of
// inside the loop, and the addresses of the corners are set up in another order; all other code is retail's.
// The height below a position, looked up in a neighbour of the triangle that the record holds. When that neighbour was
// already visited, the triangles around the corners are tried.
float PhysicAttributes::GetHeightForTriangleUID(int index, TriangleUID triangle, PhysicInfo *info,
                                                const vector3df &position, bool crossing)
{
    if (triangle.isValid() && s_currentUsed != triangle.getFlags()->lastUsed) {
        setTriangle(*info, triangle);
        return GetHeight(index, position, crossing, false);
    }
    const TriangleUID previous = info->triangle;
    triangle = previous;
    const int count = triangle.getTriangle().cornerNeighborCount;
    for (int i = 0; i < count; ++i) {
        info->triangle = getCornerNeighbor(triangle, i);
        if (s_currentUsed != info->triangle.getFlags()->lastUsed) {
            loadPositions(*info);
            const vector3df pa = difference(position, info->vertex0);
            const vector3df pb = difference(position, info->vertex1);
            const vector3df pc = difference(position, info->vertex2);
            const vector3df ab = difference(info->vertex1, info->vertex0);
            const vector3df bc = difference(info->vertex2, info->vertex1);
            const vector3df ca = difference(info->vertex0, info->vertex2);
            if (SegmentsIntersect(info->position, position, info->vertex0, info->vertex1)
                || SegmentsIntersect(info->position, position, info->vertex1, info->vertex2)
                || SegmentsIntersect(info->position, position, info->vertex2, info->vertex0))
                return GetHeight(index, position, true, false);
            const bool inside = pa.Y * ab.X - pa.X * ab.Y >= 0.0f && pb.Y * bc.X - pb.X * bc.Y >= 0.0f
                && pc.Y * ca.X - pc.X * ca.Y >= 0.0f;
            if (inside)
                return GetHeight(index, position, false, false);
        }
    }
    vector3df center;
    if (index == 0) {
        center = (triangle.getHeightmapPosition(0) + triangle.getHeightmapPosition(1)
                                  + triangle.getHeightmapPosition(2)) / 3.0f;
        glf::Console::Println("WARNING: FOUND NO MATCHING NEIGHBORS OR OVERLAPPING TRI FOR TRI: %d, %d, %d. "
                              "Current triangle center pos is: %f %f %f\n",
                              triangle.getSegmentIndex(), triangle.getLayerIndex(), triangle.getTriangleIndex(),
                              center.X, center.Y, center.Z);
        int material = 0;
        SetHeightAttributes(position, *info, 0.0f, material);
    }
    const float &height = NO_HEIGHT;
    return height;
}
