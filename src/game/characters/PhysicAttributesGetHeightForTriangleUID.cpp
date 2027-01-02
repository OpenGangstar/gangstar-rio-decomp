// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define PHYSIC_VECTOR_OPERATORS_CALLED
#define PHYSIC_CROSS_PRODUCT_CALLED
#include "PhysicAttributes.h"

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
    result.v[0] -= b.v[0];
    result.v[1] -= b.v[1];
    result.v[2] -= b.v[2];
    return result;
}

// Makes a triangle the current one of a record. "used" delays the expansion of this function and of isUnused, which
// decides the order of the temporaries on the stack and the estimate of the first branch.
// Stand-in for callers elsewhere in the retail file: without used PhysicAttributes::GetHeightForTriangleUID does not match.
__attribute__((used)) static inline void setTriangle(PhysicInfo &info, const TriangleUID &triangle)
{
    info.triangle = triangle;
    info.triangle.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
    const vector3df &edge1 = difference(info.vertex2, info.vertex1);
    const vector3df &edge0 = difference(info.vertex0, info.vertex1);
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

// Stand-in for callers elsewhere in the retail file: without used PhysicAttributes::GetHeightForTriangleUID does not match.
__attribute__((used)) static inline bool isUnused(const TriangleUID &triangle, const unsigned short &used)
{
    if (used == triangle.getFlags()->lastUsed)
        return false;
    return true;
}

// Whether the way from one position to another crosses an edge.
static inline bool crosses(const vector3df &a, const vector3df &b, const vector3df &from, const vector3df &to)
{
    return PhysicAttributes::SegmentsIntersect(from, to, a, b);
}

// The height below a position, looked up in a neighbour of the triangle that the record holds. When that neighbour was
// already visited, the triangles around the corners are tried.
float PhysicAttributes::GetHeightForTriangleUID(int index, TriangleUID triangle, PhysicInfo *info,
                                                const vector3df &position, bool crossing)
{
    if (triangle.isValid() && isUnused(triangle, s_currentUsed)) {
        setTriangle(*info, triangle);
        return GetHeight(index, position, crossing, false);
    }
    TriangleUID previous;
    previous = info->triangle;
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
            if (crosses(info->vertex0, info->vertex1, info->position, position)
                || crosses(info->vertex1, info->vertex2, info->position, position)
                || crosses(info->vertex2, info->vertex0, info->position, position))
                return GetHeight(index, position, true, false);
            const bool inside = pa.v[1] * ab.v[0] - pa.v[0] * ab.v[1] >= 0.0f && pb.v[1] * bc.v[0] - pb.v[0] * bc.v[1] >= 0.0f
                && pc.v[1] * ca.v[0] - pc.v[0] * ca.v[1] >= 0.0f;
            if (inside)
                return GetHeight(index, position, false, false);
        }
    }
    if (index == 0) {
        const vector3df center = (triangle.getHeightmapPosition(0) + triangle.getHeightmapPosition(1)
                                  + triangle.getHeightmapPosition(2)) / 3.0f;
        glf::Console::Println("WARNING: FOUND NO MATCHING NEIGHBORS OR OVERLAPPING TRI FOR TRI: %d, %d, %d. "
                              "Current triangle center pos is: %f %f %f\n",
                              triangle.getSegmentIndex(), triangle.getLayerIndex(), triangle.getTriangleIndex(),
                              center.v[0], center.v[1], center.v[2]);
        int material = 0;
        SetHeightAttributes(position, *info, 0.0f, material);
    }
    const float &height = NO_HEIGHT;
    return height;
}
