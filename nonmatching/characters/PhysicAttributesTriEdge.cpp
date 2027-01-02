// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define PHYSIC_CROSS_PRODUCT_CALLED
#include "../../src/game/characters/PhysicAttributes.h"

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

static inline const vector3df &getCorner(const PhysicInfo &info, vector3df PhysicInfo::*corner)
{
    return info.*corner;
}

// Not matching: 10 of 349 words, registers only. Only the setup of the loop differs (+0x1cc): the address of the first
// corner is computed one instruction too early and so gets another register. The tree optimiser hoists the three
// addresses ahead of the addresses from the GOT; retail needs them behind, as if only the RTL optimiser had hoisted
// them. Attempts: 6 (loop forms, helpers for the edge tests, a record pointer, positions written out, "used" helpers,
// -O2, and the forms that matched GetHeightForTriangleUID: isUnused, crosses, setTriangle with references, a separate
// assignment of `previous`). Round 11, six attempts: the pass that hoists them is the loop-invariant motion of the
// trees, which counts an address taken through a reference as a memory access (cost 21, limit 20). Corners 1 and 2
// reached through pointers to members are plain sums and stay for the RTL pass; then 10 words differ, all registers of
// this setup. With corner 0 reached in the same way the function has 1,400 bytes, because GCC computes corner 1 before
// corner 0.
// Round 14, three attempts (112 forms): corners 1 and 2 are now reached through getCorner() in the calls, which puts
// all instructions in retail's order; 10 words of the setup still name other registers. No effect: a helper or a flag
// for the edge tests, an array of the corners, the order in which the corners are named, a test inside the loop,
// toPosition() by field.
// Round 16, three attempts (44, 48 and 43 forms). The registers are those of the reload pass, which takes r0, ip and lr
// in turn: retail is one step further in that turn. The setup stands behind the loop when the pass runs, and in front
// of it in the finished code; placed directly behind the test of the count it would start at retail's step. Forms that
// name the count first (a test around the loop, do and while loops, a helper for the loop) change the size. No effect:
// which corners go through getCorner(), and the order and the form of the first test.
// Round 18, three attempts (42, 42 and 48 forms), no effect or more differences: the edge tests as a helper with
// returns, a switch, separate `continue`s or expanded late; the segment tests one by one or as a flag; both parts of
// the first condition as an expression, a helper with returns or a switch, nested, inverted or as a flag. In the chain
// of blocks the setup, the test of the count and the load in front of it stand last, already before the loop passes of
// the trees.
// Round 19, two attempts (34 and 17 forms that compiled), no gain: one operand of the two use-counter tests through an
// inline helper changes nothing, the count of the loop through a helper gives 12 words, -fno-tree-vrp 11. Ten matching
// files of this class in front of the function change nothing either, so the turn of the reload registers does not
// depend on the functions compiled before.
// Round 20, four attempts (40, 48, 48 and 30 forms), none better. The block that loads the segments for an invalid
// triangle stands directly in front of the setup and takes lr and ip, so the setup starts at r0; retail's last reload
// in front of it must be one of r0 to r8. With the search of the corners inside the test for a blocked triangle and the
// entry of the triangle behind it, the setup has retail's registers and the frame its size (1,396 bytes, 157 words);
// then the end of the function is copied behind the entry of the triangle, where retail branches back, because that
// block is estimated too often. -fno-unit-at-a-time and the order of the TriangleUID constructor have no effect.
// Continues a segment test in the triangle behind an edge. When that triangle was already visited, the
// triangles around the corners are tried.
int PhysicAttributes::IntersectSegmentWithTriEdge(TriangleUID triangle, PhysicInfo &info, const plane3df &plane,
                                                  const vector3df &start, const vector3df &end, vector3df *point,
                                                  vector3df *normal)
{
    if (isPresent(triangle) && s_currentUsed != triangle.getFlags()->lastUsed) {
        setTriangle(info, triangle);
        return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
    }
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
                || SegmentsIntersect(start, end, getCorner(info, &PhysicInfo::vertex1), getCorner(info, &PhysicInfo::vertex2))
                || SegmentsIntersect(start, end, getCorner(info, &PhysicInfo::vertex2), info.vertex0))
                return IntersectSegmentWithHeightMap(info, plane, start, end, point, normal);
            const bool inside = pa.Y * ab.X - pa.X * ab.Y >= 0.0f && pb.Y * bc.X - pb.X * bc.Y >= 0.0f
                && pc.Y * ca.X - pc.X * ca.Y >= 0.0f;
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
