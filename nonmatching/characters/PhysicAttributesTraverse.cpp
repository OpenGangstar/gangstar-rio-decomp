// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/characters/PhysicAttributes.h"

extern vector3df s_start;
extern vector3df s_dir;
extern vector3df s_intersection;
extern vector3df s_currentA;
extern vector3df s_currentB;
extern vector3df s_currentC;
extern float s_currentT;
extern bool s_doHeightmapCollisionTest;

bool intersectRayTriangle(const vector3df &origin, const vector3df &direction, const vector3df *triangle, float &distance,
                          vector3df &intersection);

static inline bool isSolid(const NeighborsFlag &flags) { return flags.unknown_1 && !flags.unknown_2; }

static inline const TriangleUID &getItem(const TriangleUID *list, const unsigned int &index) { return list[index]; }

static inline bool isBetween(float distance, float from, float to)
{
    if (!(distance > from))
        return false;
    return distance < to;
}

// NONMATCHING: 1,116 bytes, retail 1,100. Since round 13 the blocks are in retail's order; 40 instructions differ when
// registers are ignored (62 before). The registers of the loop do not agree: retail
// keeps the previous use counter in r6 and the address of the triangle on the stack, here it is the reverse and the
// count has an extra copy. Tried: ten forms of the two tests, 36 loop and counter types, 15 forms of the result, eight
// flags. Attempts in round 8: 3 (type and place of `previous`, helpers with and without "used", a hint on the last
// test). An `isBetween` helper marked "used" gives 1100 bytes, but 217 of 275 words differ: retail moves the block that
// restores the use counter behind the recursive calls, there it stays in the loop.
// Round 11, six attempts: with one `if` per hit test (intersects, distance > 0, distance < s_currentT) that block moves
// behind the recursive calls as in retail, but its frequency is 202 and GCC copies the end of the loop into it (1,124
// bytes). The copy is not made below about 137, a tenth of the entry. Named conditions, early `continue`s and helpers
// with and without "used" did not get there; a helper for the whole leaf gives 88, but then the last recursive calls
// become jumps.
// Round 13, three attempts (48, 45 and 49 forms): the result of isBetween goes through a local flag, which puts the
// block that restores the use counter behind the recursive calls without a copy of the end of the loop. With the hit
// tests joined by && the size is 1,104, but then the last test of the flags jumps the other way. Without effect: forms
// of the solid test, of the use counter's test, of the count and of the loop.
// Round 18, one attempt (48 forms), nothing better: each hit test through a helper with a switch, in all combinations,
// with six forms of isBetween.
// Round 19, two attempts (48 and 48 forms), nothing better: the inverted test that Ghidra shows gives 35 differing
// instructions but 1,124 bytes, because the end of the loop is copied again; as a helper with returns it gives 1,112
// bytes and 39. -fno-tree-vrp gives 1,132 or more. The place and type of `previous`, a setter for the use counter and a
// pointer to the corners have no effect; an item read without getItem() is worse.
// Round 20, four attempts (48 forms each), nothing better in size and order together. A switch helper for the test of
// the use counter removes the extra copy of the count; with an early `continue` after an inverted distance test 32
// instructions differ, but the end of the loop is copied again (1,120 bytes), since the block that restores the use
// counter is estimated at 183 and the limit is 180. The accessor of the flags expanded late ("used") in front of the
// use counter lowers that to 106 and gives 1,112 bytes and 36 instructions; then the two recursive calls behind the
// loop change places. Nested tests in place of the || give 1,116 bytes and 38. No form puts `previous` into r6.
// Restoring the use counter in two places gives 1,136 bytes or more.
// Round 22, one attempt (20 forms), nothing better: the loop as do-while behind a test of the count gives the same 1,116
// bytes and 37 differing instructions. With the switch helper for the use counter and an early return for an empty leaf
// it is 1,112 bytes and 36; with the early `continue` as well 1,100 bytes, but 73 instructions differ.
// Finds the nearest triangle that the current ray meets between the two distances.
bool PhysicAttributes::TraverseKDTree(KDTreeNode *node, float from, float to)
{
    if (node->isInner) {
        const float origin = (&s_start.X)[node->axis];
        const float slope = (&s_dir.X)[node->axis];
        if (origin + slope * from > node->split) {
            if (node->split < origin + slope * to)
                return TraverseKDTree(node->right, from, to);
            const float crossing = (node->split - origin) / slope;
            if (TraverseKDTree(node->right, from, crossing))
                return true;
            return TraverseKDTree(node->left, crossing, to);
        } else {
            if (node->split >= origin + slope * to)
                return TraverseKDTree(node->left, from, to);
            const float crossing = (node->split - origin) / slope;
            if (TraverseKDTree(node->left, from, crossing))
                return true;
            return TraverseKDTree(node->right, crossing, to);
        }
    }
    const unsigned int count = node->triangleCount;
    const TriangleUID *const triangles = &s_kdTreeTriangles[node->firstTriangle];
    bool found = false;
    for (unsigned int i = 0; i < count; ++i) {
        const TriangleUID triangle = getItem(triangles, i);
        if (s_doHeightmapCollisionTest || isSolid(*triangle.getFlags())) {
        NeighborsFlag *flags = triangle.getFlags();
        const unsigned short previous = flags->lastUsed;
        if (previous != s_currentUsed) {
            flags->lastUsed = s_currentUsed;
            vector3df points[3];
            triangle.getHeightmapPositions(points[0], points[1], points[2]);
            float distance = 1.0f;
            vector3df intersection;
            if (intersectRayTriangle(s_start, s_dir, points, distance, intersection)) {
                if (distance > 0.0f) {
                    if (distance < s_currentT) {
                        bool isInside = false;
                        if (isBetween(distance, from, to))
                            isInside = true;
                        if (isInside) {
                            s_currentT = distance;
                            s_currentA = points[0];
                            s_currentB = points[1];
                            s_currentC = points[2];
                            s_intersection = intersection;
                            found = true;
                        } else {
                            triangle.getNeighborsFlag()->lastUsed = previous;
                        }
                    }
                }
            }
        }
        }
    }
    return found;
}
