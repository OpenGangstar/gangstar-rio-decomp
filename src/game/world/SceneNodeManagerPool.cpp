// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-ccp
// -fno-tree-ccp is fitted and stands for something in retail's source that is not known: without it 1 of the 363 words
// of SceneNodeManager::findOrCreatePool() differs.
// SceneNodeManager::findOrCreatePool. It is apart from the other functions because retail calls vector<Pool *>::size
// here instead of inlining it.
// Without the flag -fno-tree-ccp, GCC exchanges the operands of one comparison in vector::_M_insert_aux.
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_GROWTH
#include "SceneNodeManager.h"

namespace std {
template <>
size_t vector<Pool *, GameAllocator<Pool *> >::size() const;
}


extern template void glitch::io::FilePath::_Rep::_M_dispose(
    const glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> &);

extern bool gUseZeroSizePools;

// Returns the id of the pool for a file, creating it if needed, and makes the pool hold at least count nodes.
int SceneNodeManager::findOrCreatePool(const char *path, int count, glitch::collada::CColladaFactory *factory)
{
    MutexLock lock(sceneNodeManagerMutex);
    if (gUseZeroSizePools)
        count = 0;
    boost::intrusive_ptr<glitch::io::IFileSystem> fileSystem = Application::GetInstance()->device->fileSystem;
    glitch::io::FilePath absolutePath = fileSystem->getAbsolutePath(path);
    const int key = crc(absolutePath.data());
    int poolID = getPoolID(key);
    Pool *pool;
    if (poolID == -1) {
        poolID = pools.size();
        pool = new (SCENE_NODE_MANAGER_FILE, 495, 1) Pool(absolutePath.data(), factory);
        pools.push_back(pool);
        poolIndex[key] = poolID;
    } else {
        pool = pools[poolID];
    }
    if (pool->minimum < count)
        pool->extend(count);
    return poolID;
}
