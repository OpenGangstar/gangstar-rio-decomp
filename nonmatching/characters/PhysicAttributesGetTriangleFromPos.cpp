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

static inline vector3df difference(const vector3df &a, const vector3df &b)
{
    vector3df result;
    result.X = a.X - b.X;
    result.Y = a.Y - b.Y;
    result.Z = a.Z - b.Z;
    return result;
}
static inline float cross(const vector3df &a, const vector3df &b)
{
    return a.Y * b.X - a.X * b.Y;
}
static inline bool isInTriangle(const vector3df &p, const vector3df &a, const vector3df &b, const vector3df &c)
{
    vector3df from = a;
    vector3df to = b;
    vector3df offset = difference(p, from);
    vector3df edge = difference(to, from);
    bool isInside = true;
    for (int i = 0; i < 2 && isInside; ++i) {
        if (i == 1) {
            from = to;
            to = c;
            offset = difference(p, from);
            edge = difference(to, from);
        }
        isInside = !(cross(offset, edge) < 0.0f);
    }
    if (!isInside)
        return false;
    from = to;
    to = a;
    offset = difference(p, from);
    edge = difference(to, from);
    return !(cross(offset, edge) < 0.0f);
}

// Stand-in: "used" only delays the expansion of this helper until the branches are estimated.
__attribute__((used)) static inline bool isNearer(float positionZ, float ground, float height)
{
    const float distance = positionZ + 150.0f - ground;
    const float previous = positionZ + 150.0f - height;
    if (!(distance > 0.0f))
        return false;
    if (distance < previous)
        return true;
    return previous < 0.0f;
}

// Not matching: retail's size (1,288 bytes), instructions, order and registers, but 2 words: the operands of both products
// of the second edge (+0x3a4 and +0x3b0) are exchanged. Retail multiplies offset.X * edge.Y and offset.Y * edge.X there.
// The comments on rounds 9 to 50 below describe earlier forms, which had 38 words in other registers.
// Round 9, one attempt. Round 10, six attempts. Round 13, six attempts (searches), which found what was missing:
// toPosition() fills a local vector, so that the numbers of its values are above those of the box; the walk tests a
// local copy of the leaf bit; count is read before the vectors are cleared and the address of the triangles after; the
// comparison is a helper with three returns whose result goes through a local flag.
// Round 14, six attempts (searches, 285 forms): 53 to 38 words. Each edge test first makes the vectors from the corner
// to the position and along the edge, and difference() fills its result field by field; that gives retail's order of
// the subtractions and the registers of the corners. The "used" helper is not needed any more. No further effect: other
// forms of the area, the weights, the heights and the comparison; the tests in the loop itself; all six vectors first.
// Round 18, three attempts (6, 48 and 45 forms), nothing better: one file with GetHeight and a shared helper for the
// weights; isOutside() and isInTriangle() with other returns or expanded late; late expansion of every combination of
// the small helpers.
// Round 22, three attempts (23, 44 and 41 forms; six of the first did not compile), nothing better: a do-while loop
// behind a test of the count gives 1,296 to 1,312 bytes; one helper per edge test gives 1,284 or 1,296 to 1,312;
// positions passed by value give 1,312, and other places of the height of the position give 38 or 53 words.
// In retail the registers follow an order in which the differences of the second edge come first, then the third,
// then the first, and the height of the position last. GCC orders them by estimated use, and here the first edge
// has the highest estimate.
// Round 35 (w03), six attempts (1, 4, 9, 4, 32 and 32 forms), none below 38 words. All 38 words are registers.
// - Weights of the values, from the memory costs in the allocator's dump divided by 10: the edge differences that the area uses again have
//   337 for the first edge and 89 for the third, the differences to the second corner 111, the height of the position 168. Retail's
//   registers suggest the second edge first, then the third, then the first, then the height.
// - Tests behind each other have falling block frequencies, which gives the first edge the greatest weight. A loop over the three edges
//   that GCC unrolls (an array of pointers to the corners) has rising ones: 291 for the block of the second edge, 2,149 for that of the
//   third. The first edge then has retail's s18 and s19, but the second has s16 and s17 and the third s0 and s3, exchanged against
//   retail. It also has 1,280 to 1,296 bytes, loads the height of the position later and leaves the edges in line, where retail has them
//   behind the function. Four ways to name the corners, a return, a flag or a loop condition, a late helper, and isOutside() and
//   isNearer() expanded late do not correct that.
// - The array form of the vectors (PHYSIC_VECTOR_ARRAY): the same 38 words. The edge tests in the loop itself: 47 words. isOutside() in the
//   loop itself: 1,416 or 1,436 bytes. Branch hints, only as a diagnosis: 1,284 to 1,444 bytes.
// Round 35 (w15), seven attempts (14, 1, 16, 17, 12, 29 and 42 forms), none below 38 words.
// - Block frequencies here: first edge 1,352, second 392, third 114, area 676, heights 338. Weights, and registers here and in retail:
//     first edge X, Y     337   s3, s0     s19, s18        second corner X, Y   111   s16, s18   s3, s0
//     third edge X, Y      89   s5, s19    s17, s16        height of position   168   s17        s20
//   So retail's order is second corner, third edge, first edge, height. Free registers are taken in the order s5, s3, s0, s16, s17 and up.
// - The box test as ranges, pairs or returns, and with its sense turned, keeps the frequencies: 38 words, or 75 to 89. Branch hints on
//   it, only as a diagnosis: 1,444 bytes. Box and edges joined by one flag: 1,284 to 1,312 bytes, or 1,288 with 95 words.
// - Nearest in registers: a loop over the first two edges (an array of pointers to the corners, return false in the loop), the third edge
//   behind it, and a box test and a decision that go through a flag. The second corner, the second edge and the third edge then have
//   retail's registers; only X and Y of the first edge are exchanged. But it has 1,296 bytes, the edges stand in line, where retail has
//   them behind the function, and the height of the position is loaded after the area, where retail loads it in the first edge.
//   With the box test as pairs the height is loaded in the first edge and has s20, but the second corner gets s0 and s3, exchanged.
//   Seven statements for that loop (for, do, while, counting down, a pointer) do not change the size or the place of the edges.
// Round 39, six attempts, no form better than this one (38 words, 1,288 bytes).
//   Calculation: retail colours the second corner first, then the third edge, the first edge (Y before X) and the height of
//   the position. That needs a small count for the block of the first edge, and larger ones for the second and third edges.
//   Attempt 1, corners set through a helper as in GetRandomDestination: 1,324 bytes. That function's helpers for the
//   number of layers and triangles have no place here, because there is no loop over the segments.
//   Attempt 2, a loop over two or three edges with a flag in its condition and the corners carried along, 30 forms: at best
//   1,312 bytes. The edge blocks stay behind the function.
//   Attempt 3, the same loop with both corners chosen in each step as whole vectors, and the last edge behind the loop,
//   29 forms: 1,312 bytes. The counts are 113, 764 and 261, and the second and third edges have retail's registers.
//   Attempt 4, a copy of the position or of its height in front of that loop, 13 forms: a local for the height gives it
//   s20 in the first edge, as in retail. A copy of the whole position by value costs stack stores.
//   Attempt 5, the area from difference() and cross(), 10 forms: 1,284 bytes. The end of the loop is no longer copied,
//   but the test for -999999 stands in line, and X and Y of the first corner and of the first edge are exchanged.
//   Attempt 6, difference vectors of the last edge computed in front of the loop over the edges, 11 forms: 1,288 bytes and
//   94 words. The first edge has s18 and s19 as in retail, and the test for -999999 is out of line, but behind the
//   warning and not in front of it. The second corner comes too late in the colouring. Computing only one of the two
//   vectors there gives 108 words; computing them behind the loop gives 1,284 bytes.
//   The form of attempt 6 is the start for a later round:
//     static inline bool isInTriangle(const vector3df &p, const vector3df &a, const vector3df &b, const vector3df &c)
//     {
//         const vector3df pc = difference(p, c);
//         const vector3df ca = difference(a, c);
//         bool isInside = true;
//         for (int i = 0; i < 2 && isInside; ++i) {
//             vector3df from, to;
//             if (i == 0) { from = a; to = b; } else { from = b; to = c; }
//             const vector3df offset = difference(p, from);
//             const vector3df edge = difference(to, from);
//             if (cross(offset, edge) < 0.0f)
//                 isInside = false;
//         }
//         if (!isInside)
//             return false;
//         return !(cross(pc, ca) < 0.0f);
//     }
//   In the function, "const float positionZ = position.Z;" stands in front of the call and is used for distance and previous. Then:
//     const vector3df ab = difference(b, a);
//     const vector3df ca = difference(a, c);
//     const float area = ab.X * -ca.Y + ab.Y * ca.X;
//     (test of the area and scale as below)
//     const vector3df pc = difference(position, c);
//     const float u = ((c.Y - a.Y) * pc.X - (c.X - a.X) * pc.Y) * scale;
//     const vector3df pb = difference(position, b);
//     const float v = ((b.Y - c.Y) * pb.X - (b.X - c.X) * pb.Y) * scale;
//   Three points are open in it: the second corner gets its registers too late; the test for -999999 stands behind the warning
//   and not in front of it; the two parts of the first corner are in s9 and s8, where retail has s10 and s11.
// Round 49 (w09), six attempts, no form with fewer than 38 words. What was learned, on the flag loop of round 39 over the first two edges
// that chooses from and to for each step:
// - With "const float area = ab.X * -ca.Y + ab.Y * ca.X;" from difference(b, a) and difference(a, c), and with the height as a
//   local, that loop has retail's registers for all three edges and for the height (311 instructions instead of 312, 57 words).
//   Sums: second corner 165, third edge 78, first edge 48, height 24. Two differences are left:
//   1. X and Y of the first corner are exchanged (s11 and s10), and the first edge is subtracted before the offset. The block of the first
//      edge is the last one of the loop there, so GCC numbers the values that live in it by their pseudo registers, and "from" gives the
//      first corner its number. Without the local the corner is right, but the height is loaded behind the area, and X and Y
//      of the first edge are exchanged.
//   2. The test for -999999 stands in line. The block order passes an edge in its second round only from 200/1,000 of the count of the
//      entry, which is 69 here; the edge behind the heights has 65. It needs a count of 139 or more for the heights, here 130, or
//      a trace that starts later.
// - Corners carried along as four floats (fromX = toX and so on), with the local and the area as above, give retail's size and all its
//   instructions and blocks in the same order, with 61 words of registers: the second edge is a copied block there, with a count of only 57.
//   It needs more than about 326.
// - Attempts: 1, vectors carried through the loop: 310 instructions, edges in line. 2, do-while: not unrolled.
//   3, the constructor in toPosition(): 316 instructions. 4, the area from vectors on 50 loops of round 39. 5, carried corners with the
//   height as a local, 28 forms. 6, declaration, choice and passing of from and to, 48 forms.
// Round 50 (w09), six attempts (47, 45, 4, 18, 32 and 48 forms) on the flag loop of round 49, no form with fewer than 38 words. Nearest: 51 words
// and 311 instructions, with retail's registers for X and Y of all corners, for all edges and for the height of the position. In it the loop is
//     for (int i = 0; i < 2 && isInside; ++i) { vector3df from, to; if (i == 0) { from = a; to = b; } else { from = b; to = c; }
//         const vector3df offset = difference(p, from); const vector3df edge(to.X - from.X, to.Y - from.Y, to.Z - from.Z); ... }
// - Exchange of X and Y of the first corner, solved there. The first value that has the name of a variable keeps the variable, and the later ones
//   get copies. Copies are numbered downwards, Y before X, and variables upwards. With both vectors passed to difference(), a alone
//   is named "from". With "to" read by its fields, all corners get one name, after the minimum.
//   With both read by their fields the instructions are retail's, but the second edge's count falls to 55: 312 instructions, 61 words.
// - Only one instruction is missing in that base, the branch back behind the test for -999999; the other ten words are literals.
//   Correction of round 49: 139 for the count of the heights is not enough, and the 130 there fits retail (the end of the loop is not copied).
//   The trace ends behind the heights. Then the comparison with the previous distance and the test for -999999 have equal keys, 65, and
//   GCC starts with the test, which takes the store with it. Retail needs less than 65 for the test. Forms of isNearer() and of the decision
//   do not give that; a flag set from the test itself puts it in retail's place, but copies the end of the loop (318 instructions).
// - The first edge is subtracted before the offset because the loop is unrolled after PRE, which puts that difference in front of the test.
//   Loops that are unrolled before PRE ("return false" in the loop, or a flag around its body) give 74 to 136 words.
// - Left in the nearest form: that order, the place of the test, Z of the second and third corner exchanged (s6, s7), operands of five products.
// Round 51 (w09), six attempts (1, 33, 44, 50, 44 and 45 forms): 38 words to 2.
// - The place of the test for -999999: isNearer() has to be expanded after the branches are estimated. Then its first return gives
//   the next comparison 61 percent, which keeps that in the trace, and the test stays behind the function.
// - The first edge: correction of round 50, PRE has no part in it. The steps of an unrolled loop are copies without labels, so the offset is
//   merged into the comparison, behind the edge. With the first offset and edge in front of the loop the label of difference() stays between them.
// - The operands follow the SSA versions: an edge from difference() gets later ones than one that is written out in isInTriangle().
// - from and to carried through all three edges give the first corner a second name and with it retail's X and Y.
// - The second edge's count decides between the second and the third corner. It has to be between about 490 and 910: "if (...) isInside = false;"
//   gives 450 and i != 0 with the flag set directly 990; i == 1 with the flag set directly gives 625, and retail's registers.
// - Left: the values of the unrolled step get released SSA versions, and the edge gets lower ones than the offset.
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
        const float positionZ = position.Z;
        if (!isInTriangle(position, a, b, c))
            continue;
        const vector3df ab = difference(b, a);
        const vector3df ca = difference(a, c);
        const float area = ab.X * -ca.Y + ab.Y * ca.X;
        if (area == 0.0f)
            continue;
        const float scale = 1.0f / area;
        const float u = ((c.Y - a.Y) * (position.X - c.X) - (c.X - a.X) * (position.Y - c.Y)) * scale;
        const float v = ((b.Y - c.Y) * (position.X - b.X) - (b.X - c.X) * (position.Y - b.Y)) * scale;
        const float ground = a.Z + u * (b.Z - a.Z) - (1.0f - u - v) * (a.Z - c.Z);
        bool isBetter = false;
        if (isNearer(positionZ, ground, height))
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
