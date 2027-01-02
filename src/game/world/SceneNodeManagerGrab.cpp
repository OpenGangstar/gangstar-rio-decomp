// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -finline-limit=300
// SceneNodeManager::grab. Two things outside the function decide the order of its blocks: the conversion of the
// intrusive pointer to a condition is boost's member pointer, and the other functions of the retail unit use the
// vector of nodes too, so GCC expands the allocation of the vector late.
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_GROWTH
#define GAME_VECTOR_FILL
#include "SceneNodeManager.h"
// Stands for the other functions of the retail unit that use the vector of pools; here grab only reads it.
template class std::vector<Pool *, GameAllocator<Pool *> >;

// Retail has this function on its own; here one call is inlined and one is not.
extern template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

namespace std {
// Stands for the shared copy of this member: retail calls it here instead of expanding it.
template <>
size_t vector<Node *, GameAllocator<Node *> >::_M_check_len(size_t count, const char *message) const;
}

// A hint for GCC: this instance stands for the other users of the vector in the retail unit, see above.
template void std::vector<Node *, GameAllocator<Node *> >::_M_fill_insert(iterator, size_t, Node *const &);

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

SceneNodePtr grabAllInOne(const char *name);
SceneNodePtr grabAnyOne();
SceneNodePtr ConstructScene(const char *name, bool unknown, glitch::collada::CColladaFactory *factory);

// Takes a free scene node from a pool, loading another instance when none is left.
glitch::scene::ISceneNode *SceneNodeManager::grab(int poolID, LevelObject *owner, int parameterCount,
                                                  void ***parameters, bool addToScene)
{
    MutexLock lock(sceneNodeManagerMutex);
    if (poolID < 0 || static_cast<unsigned int>(poolID) >= pools.size())
        return 0;
    Pool *pool = pools[poolID];
    MutexLock poolLock(pool->mutex);
    Node *node = 0;
    const int size = pool->nodes.size();
    if (size > 0 && pool->nodes[0]->active) {
        node = pool->nodes[0];
        if (size - 1 > pool->usedCount) {
            pool->nodes[0] = pool->nodes[size - pool->endOffset()];
            pool->nodes[size - pool->endOffset()] = node;
        }
        if (parameterCount != 0 & node->parameters == 0)
            node->setupUnmanaged(parameterCount);
    }
    if (!node) {
        SceneNodePtr sceneNode;
        // Loading can take long, so it must not block the other users of the pools.
        pool->mutex.Unlock();
        sceneNodeManagerMutex.Unlock();
        sceneNode = grabAllInOne(pool->fileName.data());
        if (!sceneNode) {
            sceneNode = ConstructScene(pool->fileName.data(), true, pool->factory);
            if (!sceneNode)
                sceneNode = grabAnyOne();
        }
        sceneNodeManagerMutex.Lock();
        pool->mutex.Lock();
        node = new (SCENE_NODE_MANAGER_FILE, 630, 1) Node(sceneNode);
        node->setupUnmanaged(parameterCount);
        if (owner)
            node->onRemove = owner->setupSceneNode(poolID, node->sceneNode.get(), parameterCount, node->parameters);
        pool->nodes.push_back(node);
    }
    node->active = false;
    ++pool->usedCount;
    if (parameters)
        *parameters = node->parameters;
    node->sceneNode->setVisible(true);
    if (addToScene)
        World::sWorld.GetObjectRoot()->addChild(node->sceneNode);
    return node->sceneNode.get();
}
