// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-ch
#include "../../src/game/characters/PhysicAttributes.h"

namespace std {
struct _Rb_tree_node_base { int color; _Rb_tree_node_base *parent, *left, *right; };
_Rb_tree_node_base *_Rb_tree_rebalance_for_erase(_Rb_tree_node_base *node, _Rb_tree_node_base &header);
}
typedef std::vector<b2Body *, GameAllocator<b2Body *> > BodyList;
struct BodyEntry { int triangle; BodyList bodies; };
struct BodyNode : std::_Rb_tree_node_base { BodyEntry entry; };
class TriangleBodyMap { public:
    int compare; std::_Rb_tree_node_base header; unsigned int count;
    struct iterator { explicit iterator(std::_Rb_tree_node_base *n) : node(n) {} bool operator==(const iterator &o) const { return node == o.node; } bool operator!=(const iterator &o) const { return node != o.node; } BodyEntry &operator*() const { return static_cast<BodyNode *>(node)->entry; } std::_Rb_tree_node_base *node; };
    iterator end() { return iterator(&header); }
    static std::_Rb_tree_node_base *lower(BodyNode *node, std::_Rb_tree_node_base *best, const int &key) {
        if (!node) return best;
        if (!(node->entry.triangle < key)) return lower(static_cast<BodyNode *>(node->left), node, key);
        return lower(static_cast<BodyNode *>(node->right), best, key);
    }
    iterator find(const int &key) {
        BodyNode *node = static_cast<BodyNode *>(header.parent);
        std::_Rb_tree_node_base *best = &header;
        while (node) {
            if (!(node->entry.triangle < key)) { best = node; node = static_cast<BodyNode *>(node->left); }
            else node = static_cast<BodyNode *>(node->right);
        }

        iterator j(best);
        return j == end() || key < (*j).triangle ? end() : j;
    }
    void erase(iterator position) {
        BodyNode *node = static_cast<BodyNode *>(std::_Rb_tree_rebalance_for_erase(position.node, header));
        node->entry.~BodyEntry();
        ::operator delete(node);
        --count;
    }
};
#define MAP s_triCollisionMap
// Not matching: retail does not copy the header of the search loop but does copy that of the loop over the bodies;
// 264 bytes, retail 280.
void PhysicAttributes::DeleteCollisionForTri(TriangleUID triangle)
{
    const int key = triangle.getValue(); TriangleBodyMap::iterator position = MAP.find(key);
    if (position != MAP.end()) {
        BodyList &bodies = (*position).bodies;
        if (bodies.size() != 0) { unsigned int i = 0; do { DestroyBody(s_world, bodies[i], true); ++i; } while (i < bodies.size()); }

        MAP.erase(position);
    }
}
