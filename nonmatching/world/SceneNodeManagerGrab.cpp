// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: grab has the right size, but 11 of 298 words differ from +0x1f8, only in registers: r3 for r4 in the
// increment of the inlined push_back, and r0 for ip in its copy loop. The null test before push_back is a hint: it
// lowers the estimated frequency of the growth path from 2 to 1.7, so that the block that allocates becomes cold
// (0 instead of 1) and leaves the line as in retail. Without it all registers agree and only that block stands in
// another place (1188 bytes), so retail must reach the growth path with a slightly lower frequency by other means.
// Tried: other forms of the first test and of the split between reusing and loading, wrapped or split range check, more
// instantiations, places and forms of the null test, forms of the vector functions in the container header, the flags
// of GCC pass by pass, and allocators without declared constructors or destructor.
// Round 11, five attempts: without the hint the growth path has frequency 2, its copy loops 20 and the allocation 1
// (0.56 rounded up). With the hint they are 2, 17 and 0. Retail seems to have 2, about 20 and 0: an explicit instance of
// _Vector_base<Node *>::_M_allocate leaves a call there and gives both the increment and the copy loop the registers of
// retail. So the test of the length was probably expanded late, where the scaled frequency is cut off. Helpers for the
// pool part, the loading and the push_back, named conditions and instances of the allocator did not produce that.
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_GROWTH
#include "../../src/game/world/SceneNodeManager.h"
template class std::vector<Pool *, GameAllocator<Pool *> >;

// Retail has this function on its own; here one call is inlined and one is not.
extern template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

namespace std {
template <>
size_t vector<Node *, GameAllocator<Node *> >::_M_check_len(size_t count, const char *message) const;
}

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
        if (node)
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
