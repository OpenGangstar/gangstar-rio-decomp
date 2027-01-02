// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it PhysicAttributes::DeleteCollisionForTri() has 268 bytes in place of 280.

#include "PhysicAttributes.h"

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
public:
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

// Destroys the bodies of a triangle and forgets them. The list is reached through the node: at the time of the compiler's
// branch estimate the iterator's operators are still calls, and a call behind the test makes the test look less likely.
// The flag -fno-early-inlining is fitted.
void PhysicAttributes::DeleteCollisionForTri(TriangleUID triangle)
{
    const int key = triangle.getValue();
    TriangleBodyMap::iterator position = s_triCollisionMap.find(key);
    if (position.node != s_triCollisionMap.end().node) {
        BodyList &bodies = static_cast<TriangleBodyMap::Node *>(position.node)->value.second;
        for (int i = 0; i < bodies.size(); ++i)
            DestroyBody(s_world, position->second[i], true);
        s_triCollisionMap.erase(position);
    }
}
