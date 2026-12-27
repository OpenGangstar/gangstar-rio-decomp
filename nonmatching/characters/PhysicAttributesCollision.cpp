// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 2908 bytes, retail 2980. Sections, by retail offset:
//   0x000 corners and edge lengths                        different, 11 of 128 instructions
//   0x200 short edge, corner that faces the longest edge  different, 85 of 114 instructions
//   0x3c8 point on the longest edge                       different, 19 of 68 instructions
//   0x4d8 walls when the point is the higher one          different, 21 of 81 instructions
//   0x61c entry in the map of the bodies                  different, 51 of 86 instructions
//   0x774 wall for a triangle with a short edge           different, 15 of 63 instructions
//   0x870 walls when the corner is the higher one         different, 28 of 205 instructions
// Tried: the test of a wall in a helper (GCC keeps it out of line), the short edge as a condition and as a loop (the loop
// is nearer), the entry built once and through a second pair (retail copies the list twice).
#define PHYSIC_VECTOR_OPERATORS_CALLED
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
    void insert(const BodyEntry &value)
    {
        Base *node = header.parent;
        Base *parent = &header;
        bool before = true;
        while (node != 0) {
            parent = node;
            before = value.first < static_cast<Node *>(node)->value.first;
            node = before ? node->left : node->right;
        }
        Base *previous = parent;
        if (before) {
            if (previous == header.left) {
                insertNode(0, parent, value);
                return;
            }
            previous = std::_Rb_tree_decrement(previous);
        }
        if (static_cast<Node *>(previous)->value.first < value.first)
            insertNode(0, parent, value);
    }

private:
    static void insertNode(Base *node, Base *parent, const BodyEntry &value);

    int compare;
    Base header;
    size_t count;
};

static inline vector3df flat(const vector3df &a) { return vector3df(a.X, a.Y, 0.0f); }
static inline float flatDistanceSQ(const vector3df &a, const vector3df &b)
{
    return vector3df(a.X - b.X, a.Y - b.Y, 0.0f).getLengthSQ();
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
    int shortEdge = 0;
    while (shortEdge < 3 && !(lengths[shortEdge] < 25.0f))
        ++shortEdge;
    if (shortEdge < 3) {
        const vector3df &first = corners[shortEdge];
        const vector3df &second = corners[(shortEdge + 1) % 3];
        const vector3df &third = corners[(shortEdge + 2) % 3];
        if (first.Z > second.Z) {
            a = first;
            b = third;
            c = second;
            d = third;
        } else {
            a = third;
            b = second;
            c = third;
            d = first;
        }
        if (flatDistanceSQ(a, b) <= 1.4210855e-14f)
            return false;
        bodies.push_back(CreateFixtureForTri(a, b, c, d));
    } else {
        // The corner that faces the longest edge.
        int middle;
        if (lengths[0] > lengths[1])
            middle = lengths[0] > lengths[2] ? 2 : 1;
        else
            middle = lengths[1] > lengths[2] ? 0 : 1;
        const int start = (middle + 1) % 3;
        const int end = (middle + 2) % 3;
        const vector3df flatStart = flat(corners[start]);
        const vector3df flatMiddle = flat(corners[middle]);
        if (flatDistanceSQ(corners[end], corners[middle]) < 1.4210855e-14f
            || (flatStart - flatMiddle).getLengthSQ() < 1.4210855e-14f)
            return false;

        // The point of the longest edge above or below the middle corner.
        const vector3df direction = corners[end] - corners[start];
        vector3df point;
        if (fabsf(direction.X) > fabsf(direction.Y))
            point = corners[start] + direction * ((corners[middle].X - corners[start].X) / direction.X);
        else
            point = corners[start] + direction * ((corners[middle].Y - corners[start].Y) / direction.Y);
        if (point.Z > corners[middle].Z) {
            a = corners[end];
            b.set(corners[middle].X, corners[middle].Y, point.Z);
            c = corners[end];
            d = corners[middle];
            if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                bodies.push_back(CreateFixtureForTri(a, b, c, d));
            a.set(corners[middle].X, corners[middle].Y, point.Z);
            b = corners[start];
            c = corners[middle];
            d = corners[start];
            if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                bodies.push_back(CreateFixtureForTri(a, b, c, d));
        } else {
            a = corners[start];
            b.set(point.X, point.Y, corners[middle].Z);
            c = corners[start];
            d = point;
            if ((a - b).getLengthSQ() > 1.4210855e-14f && (c - d).getLengthSQ() > 1.4210855e-14f)
                bodies.push_back(CreateFixtureForTri(a, b, c, d));
            a.set(point.X, point.Y, corners[middle].Z);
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
