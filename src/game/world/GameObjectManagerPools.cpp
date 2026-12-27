// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Scene node pools of the game objects and of the highlights.

#include "GameObjectManager.h"

namespace glitch {
namespace collada {
class CColladaFactory;
}
}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : object(0) {}
    ~intrusive_ptr();
    intrusive_ptr &operator=(const intrusive_ptr &other);
    T *get() const { return object; }

private:
    T *object;
};

}

typedef boost::intrusive_ptr<ISceneNode> SceneNodePointer;

SceneNodePointer grabAllInOne(const char *name);
SceneNodePointer ConstructNode(const char *file, const char *node, glitch::collada::CColladaFactory *factory);
SceneNodePointer ConstructScene(const char *file, glitch::collada::CColladaFactory *factory);

// A local copy of vector<int>::resize() with the zero value folded in, at 0x5e29e4 in retail.
// It has no symbol, so the name is inferred.
void resizeZeroed(std::vector<int> &values, size_t count);

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    int findOrCreatePool(const char *name, int unknown, glitch::collada::CColladaFactory *factory);
};

void GameObjectManager::loadHighlights(const char *filename)
{
    ResStream buffer(filename, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    const int poolCount = stream.ReadInt();
    resizeZeroed(highlightPools, poolCount);
    for (int i = 0; i < poolCount; ++i) {
        char *name = stream.ReadAndAllocateString();
        highlightPools[i] = SceneNodeManager::getInstance()->findOrCreatePool(name, 6, 0);
        delete[] name;
    }
    const int count = stream.ReadInt();
    resizeZeroed(unknown_34, count);
    for (int i = 0; i < count; ++i)
        unknown_34[i] = stream.ReadInt();
    stream.Close();
    buffer.Close();
}

SceneNodePointer GameObjectManager::setupAndConstruct(int metatype, const Structs::GameObjectBasic &data,
                                                      glitch::collada::CColladaFactory *factory)
{
    SceneNodePointer node;
    if (metatype < 0)
        return node;
    MetatypeInfo &info = metatypes[metatype];
    if (!data.unknown_30.empty()) {
        if (!data.unknown_34.empty()) {
            node = ConstructNode(data.unknown_30.c_str(), data.unknown_34.c_str(), factory);
        } else if (data.unknown_18 & 0x400) {
            info.poolMinimumSize = 0;
            info.poolId = SceneNodeManager::getInstance()->findOrCreatePool(data.unknown_30.c_str(),
                                                                            info.poolMinimumSize, factory);
        } else {
            node = grabAllInOne(data.unknown_30.c_str());
            if (!node.get())
                node = ConstructScene(data.unknown_30.c_str(), factory);
        }
    }
    return node;
}
