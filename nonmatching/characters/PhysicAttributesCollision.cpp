// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 2976 bytes, retail 2980; 738 instructions, retail 739 (round 33, at the end of this list). The order of the blocks is that of retail. Sections, by retail offset, with the
// instructions that differ when registers and stack offsets are ignored (the table is from round 10, with 57):
//   0x000 corners and edge lengths                        2 of 128, one load at another place
//   0x200 short edge, corner that faces the longest edge  2 of 114, two register copies
//   0x3c8 point on the longest edge                       12 of 68
//   0x4d8 walls when the point is the higher one          21 of 81
//   0x61c entry in the map of the bodies                  4 of 86, two are only names of callees
//   0x774 wall for a triangle with a short edge           7 of 63
//   0x870 walls when the corner is the higher one         7 of 97
//   0x9f4 the rest of the wall for a short edge           2 of 30
//   0xa6c calls of the walls                              exact apart from registers
// What is left has one cause: retail forms the address of the Y of some corners a second time, next to that of X and Z,
// and so needs two stack slots more. The source of that is not found.
// Attempts of round 10: 6 on the whole function (searches of 7, 7, 32, 24, 18 and 48 forms), then 1 on the map section
// (16 forms) and 3 on the sections from 0x3c8 on (32, 38 and 3 forms).
// Round 15, four attempts (36, 48, 48 and 48 forms; 8 of the third search did not compile): a corner copied whole and
// then given another Z takes nine differences away. Without effect: CreateFixtureForTri or a new expression in front,
// references to the corners. Worse: helpers for the length tests or for a wall, the corners through a pointer, a named
// height, the longest edge as an index, the ratio kept in a variable.
// Round 19, no search: retail has 745 instructions, this has 728. By kind the 17 missing ones are 5 add, 5 mov, 4 str,
// 2 fcpys and 1 ldmib, which fits addresses that are formed and stored twice. -fno-tree-vrp gives 2,848 bytes; -fno-
// unit-at-a-time changes nothing.
// Round 20, five attempts (48 forms each), none better in size and order together. In retail it is the Y of a corner
// whose address is formed again, next to the address shared by X and Z: as an add in another block (+0x7c0, +0x9fc), as
// a copy that nothing uses in the same block (+0x510, +0x5b0), and as a stored address that is not read (+0x4fc). Y
// read through the address of X gives such second addresses, but from the start of the array and not from retail's base
// (2,932 to 3,056 bytes). Without effect: copies by member through a helper, the corner of the ratio by value, 28 of 48
// compiler flags; the other flags are worse. The source of the second address is not found.
// Round 32, six attempts (82 builds). The source of the second address is probably found: if vector3d keeps its components in an
// array (T v[3]) and every member and this function index it, GCC forms the address of v[1] on its own, as retail does. The
// function then has 2,964 bytes and the stack frame of retail, and the instructions without a partner fall from 873 to 523 (155
// to 103 without register numbers). Two stores more and four copies fewer are still to be explained: retail has no second
// address for the other corner in some walls. Since round 33 this file selects that form
// of PhysicAttributes.h with PHYSIC_VECTOR_ARRAY.
//   1. 6 forms of reading Y, of the loops over the corners and lengths, and of the indices: only Y read as the element behind X
//      changes the number of instructions.
//   2. 13 forms of the copies of vector3d, through an array beside the names, a pointer or a loop: as before or clearly worse.
//   3. 29 orders of the four corners of a wall, with and without c = a: always 2,908 bytes, so the order is not the cause.
//   4. 5 declarations of the components: v[3], or v[2] and Z, as above; the others as before or 2,940 bytes.
//   5. 12 texts of this function with v[3]: none better in all counts. 6. 16 forms of the members with v[3], some of them naming the
//      components through a union: worse as soon as names and indices are mixed, so the whole class must index.
// Round 33, seven attempts (the limit was six). Counts are instructions without a partner, with / without register numbers; the
// array form starts at 523 / 103, this text has 495 / 99. Of each kind, 3 str, 2 add and 1 ldr are still missing, 4 mov and 1
// stmib are too many.
//   1. 4 forms of the choice of the corners: start and end per branch, or one from the other: 2,872 bytes or 542 / 118 and more.
//   2. Order of the flat points: flatMiddle declared before flatStart gives retail's stack slots and two copies more. Kept.
//   3. 14 forms of the test that compares the heights, in both orders of the branches: no change, or the opposite branch.
//   4. 11 ways to compute the corners. end = (start + 1) % 3 gives retail's registers (start r6, end r7, middle r8; 478 / 118),
//      but retail computes both from middle.
//   5. 6 forms of the test for a flat triangle: the same code or worse.
//   6. 12 forms with one exit, or with helper functions for the walls or for the flat test: 595 / 127 at best.
//   7. 8 ways to write the indices: start and end written out at each use give 471 / 99, with middle still in r6.
// The cause from the dump of the register allocation: start and end cost 5200 each and middle 5290, and the one with the least
// priority gets r8. Retail has middle there, so its source probably uses middle once less.
// What decided: the wall of a short edge is built inside the loop that looks for the edge, which makes that path
// unlikely; the index of the third corner is written out in both branches; the test of the short edge has no zero for
// Z; the map is searched through node pointers and an iterator, as in the library.
#define PHYSIC_VECTOR_OPERATORS_CALLED
#define PHYSIC_VECTOR_ARRAY
#define PHYSIC_LIBRARY_VECTOR
#include "../../src/game/characters/PhysicAttributes.h"

extern "C" float fabsf(float value);

typedef std::vector<b2Body *, GameAllocator<b2Body *> > BodyList;

namespace std {
struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};
_Rb_tree_node_base *_Rb_tree_decrement(_Rb_tree_node_base *node);
} // namespace std

template <class First, class Second> struct BodyPair {
    BodyPair(const First &first, const Second &second) : first(first), second(second) {}
    BodyPair(const BodyPair &other) : first(other.first), second(other.second) {}
    template <class Key, class Value>
    BodyPair(const BodyPair<Key, Value> &other) : first(other.first), second(other.second)
    {
    }

    First first;
    Second second;
};
typedef BodyPair<const int, BodyList> BodyEntry;

// The library's tree, reduced to the members used here.
class TriangleBodyMap {
    typedef std::_Rb_tree_node_base Base;
    struct Node : Base {
        BodyEntry value;
    };

public:
    struct iterator {
        explicit iterator(Base *node) : node(node) {}
        bool operator==(const iterator &other) const { return node == other.node; }
        iterator &operator--()
        {
            node = std::_Rb_tree_decrement(node);
            return *this;
        }
        Base *node;
    };
    struct Inserted {
        Inserted(const iterator &position, const bool &isNew) : position(position), isNew(isNew) {}
        iterator position;
        bool isNew;
    };

    Inserted insert(const BodyEntry &value)
    {
        Node *node = begin_();
        Node *parent = end_();
        bool before = true;
        while (node != 0) {
            parent = node;
            before = less(value.first, key(node));
            node = before ? left(node) : right(node);
        }
        iterator previous = iterator(parent);
        if (before) {
            if (previous == begin())
                return Inserted(insertNode(0, parent, value), true);
            --previous;
        }
        if (less(key(previous.node), value.first))
            return Inserted(insertNode(0, parent, value), true);
        return Inserted(previous, false);
    }
    iterator begin() { return iterator(header.left); }

private:
    Node *begin_() { return static_cast<Node *>(header.parent); }
    Node *end_() { return static_cast<Node *>(&header); }
    static Node *left(Base *node) { return static_cast<Node *>(node->left); }
    static Node *right(Base *node) { return static_cast<Node *>(node->right); }
    static const int &key(const Base *node) { return static_cast<const Node *>(node)->value.first; }
    static bool less(const int &a, const int &b) { return a < b; }
    static iterator insertNode(Base *node, Base *parent, const BodyEntry &value);

    int compare;
    Base header;
    size_t count;
};

static inline vector3df flat(const vector3df &a) { return vector3df(a.v[0], a.v[1], 0.0f); }
static inline float flatDistanceSQ(const vector3df &a, const vector3df &b)
{
    return vector3df(a.v[0] - b.v[0], a.v[1] - b.v[1], 0.0f).getLengthSQ();
}

static inline vector3df cornerPosition(const TriangleUID &triangle, int corner)
{
    const HeightmapVertex &vertex = triangle.getSegment().vertices[triangle.getTriangle().vertices[corner]];
    return vector3df(vertex.x * 4, vertex.y * 4, vertex.z);
}

// Builds the walls of a steep triangle and keeps them in the map of the bodies. A triangle with a short edge gives one
// wall. The others are split at the corner that faces the longest edge.
bool PhysicAttributes::CreateCollisionForTri(TriangleUID triangle)
{
    BodyList bodies;
    vector3df corners[3];
    corners[0] = cornerPosition(triangle, 0);
    corners[1] = cornerPosition(triangle, 1);
    corners[2] = cornerPosition(triangle, 2);
    float lengths[3];
    lengths[0] = flatDistanceSQ(corners[0], corners[1]);
    lengths[1] = flatDistanceSQ(corners[1], corners[2]);
    lengths[2] = flatDistanceSQ(corners[2], corners[0]);
    if (lengths[0] == 0.0f && lengths[1] == 0.0f && lengths[2] == 0.0f)
        return false;

    vector3df a, b, c, d;
    bool hasShortEdge = false;
    for (int shortEdge = 0; shortEdge < 3; ++shortEdge) {
        if (lengths[shortEdge] < 25.0f) {
            const vector3df &first = corners[shortEdge];
            const vector3df &second = corners[(shortEdge + 1) % 3];
            if (first.v[2] > second.v[2]) {
                a = first;
                b = corners[(shortEdge + 2) % 3];
                c = second;
                d = corners[(shortEdge + 2) % 3];
            } else {
                a = corners[(shortEdge + 2) % 3];
                b = second;
                c = corners[(shortEdge + 2) % 3];
                d = first;
            }
            const float x = a.v[0] - b.v[0];
            const float y = a.v[1] - b.v[1];
            if (!(x * x + y * y > 1.4210855e-14f))
                return false;
            bodies.push_back(CreateFixtureForTri(a, b, c, d));
            hasShortEdge = true;
            break;
        }
    }
    if (!hasShortEdge) {
        // The corner that faces the longest edge.
        int middle;
        if (lengths[1] < lengths[0]) {
            if (lengths[2] < lengths[0])
                middle = 2;
            else
                middle = 1;
        } else if (lengths[2] < lengths[1]) {
            middle = 0;
        } else {
            middle = 1;
        }
        const int start = (middle + 1) % 3;
        const int end = (middle + 2) % 3;
        const vector3df flatMiddle = flat(corners[middle]);
        const vector3df flatStart = flat(corners[start]);
        if (flatDistanceSQ(corners[end], corners[middle]) < 1.4210855e-14f
            || (flatStart - flatMiddle).getLengthSQ() < 1.4210855e-14f)
            return false;

        // The point of the longest edge above or below the middle corner.
        const vector3df direction = corners[end] - corners[start];
        vector3df point;
        if (fabsf(direction.v[0]) > fabsf(direction.v[1]))
            point = corners[start] + direction * ((corners[middle].v[0] - corners[start].v[0]) / direction.v[0]);
        else
            point = corners[start] + direction * ((corners[middle].v[1] - corners[start].v[1]) / direction.v[1]);
        if (point.v[2] > corners[middle].v[2]) {
            a = corners[end];
            b = corners[middle];
            b.v[2] = point.v[2];
            c = corners[end];
            d = corners[middle];
            if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                bodies.push_back(CreateFixtureForTri(a, b, c, d));
            a = corners[middle];
            a.v[2] = point.v[2];
            b = corners[start];
            c = corners[middle];
            d = corners[start];
            if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                bodies.push_back(CreateFixtureForTri(a, b, c, d));
        } else {
            a = corners[start];
            b = point;
            b.v[2] = corners[middle].v[2];
            c = corners[start];
            d = point;
            if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                bodies.push_back(CreateFixtureForTri(a, b, c, d));
            a = point;
            a.v[2] = corners[middle].v[2];
            b = corners[end];
            c = point;
            d = corners[end];
            if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                bodies.push_back(CreateFixtureForTri(a, b, c, d));
        }
    }
    s_triCollisionMap.insert(BodyPair<int, BodyList>(triangle.getValue(), bodies));
    return true;
}
