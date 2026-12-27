// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char
#include "../../src/game/characters/PhysicAttributes.h"

typedef std::vector<b2Body *, GameAllocator<b2Body *> > BodyList;

namespace std {
struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};
_Rb_tree_node_base *_Rb_tree_rebalance_for_erase(_Rb_tree_node_base *node, _Rb_tree_node_base &header);

template <class T> struct less {
    bool operator()(const T &a, const T &b) const { return a < b; }
};
} // namespace std

struct BodyEntry {
    int first;
    BodyList second;
};
// The library's tree, reduced to the members used here.
class TriangleBodyMap {
    struct Node : std::_Rb_tree_node_base {
        BodyEntry value;
    };

public:
    struct iterator {
        explicit iterator(std::_Rb_tree_node_base *node) : node(node) {}
        BodyEntry &operator*() const { return static_cast<Node *>(node)->value; }
        BodyEntry *operator->() const { return &static_cast<Node *>(node)->value; }
        bool operator==(const iterator &other) const { return node == other.node; }
        bool operator!=(const iterator &other) const { return node != other.node; }

        std::_Rb_tree_node_base *node;
    };

    iterator end() { return iterator(&header); }
    iterator find(const int &key)
    {
        iterator position = lowerBound(static_cast<Node *>(header.parent), static_cast<Node *>(&header), key);
        std::_Rb_tree_node_base *const last = &header;
        return iterator(position.node == last || compare(key, position->first) ? last : position.node);
    }
    void erase(iterator position)
    {
        Node *const node = static_cast<Node *>(std::_Rb_tree_rebalance_for_erase(position.node, header));
        node->value.~BodyEntry();
        ::operator delete(node);
        --count;
    }

private:
    iterator lowerBound(Node *node, Node *bound, const int &key)
    {
        while (node != 0)
            if (!compare(node->value.first, key)) {
                bound = node;
                node = static_cast<Node *>(node->left);
            } else {
                node = static_cast<Node *>(node->right);
            }
        return iterator(bound);
    }

    std::less<int> compare;
    std::_Rb_tree_node_base header;
    size_t count;
};

// Destroys the bodies of a triangle and forgets them.
// NONMATCHING: 280 = 280 bytes, 9 of 70 words: retail keeps the address of s_world in r7 and the GOT pointer in r8, this
// swaps them. The allocator serves them by the sum of their block frequencies: with the guard "found" at 78 percent the
// GOT pointer has 834 and the address 777; the address wins once the guard is above 86 percent. Comparing the node
// pointers directly gave 78 percent; through operator!= it is 39 percent and three more registers differ.
// Attempts: 6 (forms of the guard, of the loop, switch, helpers, "used" members, no -fno-early-inlining).
void PhysicAttributes::DeleteCollisionForTri(TriangleUID triangle)
{
    const int key = triangle.getValue();
    TriangleBodyMap::iterator position = s_triCollisionMap.find(key);
    if (position.node != s_triCollisionMap.end().node) {
        BodyList &bodies = position->second;
        for (int i = 0; i < bodies.size(); ++i)
            DestroyBody(s_world, position->second[i], true);
        s_triCollisionMap.erase(position);
    }
}
