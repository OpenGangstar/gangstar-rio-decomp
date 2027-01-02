// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define PHYSIC_CROSS_PRODUCT_CALLED
#include "PhysicAttributes.h"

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

// Whether the current search has already visited a triangle. The attribute delays the expansion, as in
// PhysicAttributesGetHeightForTriangleUID.cpp.
// Stand-in for callers elsewhere in the retail file: without used 156 of the 349 words of
// PhysicAttributes::IntersectSegmentWithTriEdge differ.
__attribute__((used)) static inline bool isUsed(const TriangleUID &triangle)
{
    if (s_currentUsed == triangle.getFlags()->lastUsed)
        return true;
    return false;
}

// Makes a triangle the current one of a record; the normal is not updated.
static inline void placeTriangle(PhysicInfo &info, const TriangleUID &triangle)
{
    info.triangle = triangle;
    info.triangle.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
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

static inline const vector3df &getCorner(const PhysicInfo &info, vector3df PhysicInfo::*corner)
{
    return info.*corner;
}

// Continues a segment test in the triangle behind an edge. When that triangle was already visited, the
// triangles around the corners are tried.
// Fitted: the jump past the search instead of a condition around it, and the corners 1 and 2 behind getCorner().
int PhysicAttributes::IntersectSegmentWithTriEdge(TriangleUID triangle, PhysicInfo &info, const plane3df &plane,
                                                  const vector3df &start, const vector3df &end, vector3df *point,
                                                  vector3df *normal)
{
    if (triangle.isValid()) {
        if (!isUsed(triangle))
            goto enter;
    }
    {
        const TriangleUID previous = info.triangle;
        for (int i = 0; i < previous.getTriangle().cornerNeighborCount; ++i) {
            info.triangle = getCornerNeighbor(previous, i);
            if (s_currentUsed != info.triangle.getFlags()->lastUsed) {
                loadPositions(info);
                const vector3df pa = difference(end, info.vertex0);
                const vector3df pb = difference(end, info.vertex1);
                const vector3df pc = difference(end, info.vertex2);
                const vector3df ab = difference(info.vertex1, info.vertex0);
                const vector3df bc = difference(info.vertex2, info.vertex1);
                const vector3df ca = difference(info.vertex0, info.vertex2);
                if (SegmentsIntersect(start, end, info.vertex0, getCorner(info, &PhysicInfo::vertex1))
                    || SegmentsIntersect(start, end, getCorner(info, &PhysicInfo::vertex1),
                                         getCorner(info, &PhysicInfo::vertex2))
                    || SegmentsIntersect(start, end, getCorner(info, &PhysicInfo::vertex2), info.vertex0))
                    return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
                const bool inside = pa.v[1] * ab.v[0] - pa.v[0] * ab.v[1] >= 0.0f && pb.v[1] * bc.v[0] - pb.v[0] * bc.v[1] >= 0.0f
                    && pc.v[1] * ca.v[0] - pc.v[0] * ca.v[1] >= 0.0f;
                if (inside)
                    return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
            }
        }
        // The centre was probably meant for a message.
        const vector3df center = (previous.getHeightmapPosition(0) + previous.getHeightmapPosition(1)
                                  + previous.getHeightmapPosition(2)) / 3.0f;
        (void)center;
        return 2;
    }
enter:
    placeTriangle(info, triangle);
    const vector3df edge1 = difference(info.vertex2, info.vertex1);
    const vector3df edge0 = difference(info.vertex0, info.vertex1);
    info.normal = edge1.crossProduct(edge0).normalize();
    info.active = true;
    return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
}
