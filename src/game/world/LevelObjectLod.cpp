// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; members and enumerators named unknown_ and most other member names are inferred.
#include "LevelObject.h"

extern "C" {
char *strstr(const char *text, const char *pattern);
int sscanf(const char *text, const char *format, ...);
}

inline void *operator new[](size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePointer;
typedef std::vector<SceneNodePointer, glitch::core::SAllocator<SceneNodePointer, glitch::memory::EMH_DEFAULT> >
    SceneNodeVector;

namespace std {
// Not inlined in retail.
template <>
SceneNodeVector::~vector();
}

namespace glitch {

namespace scene {

// Four-character codes, first character in the lowest byte. Meaning of the last two inferred.
enum E_SCENE_NODE_TYPE {
    ESNT_DAE_MESH = 0x6d656164, // "daem"
    ESNT_DAE_SKINNED_MESH = 0x73656164, // "daes"
    ESNT_DAE_MODULAR_MESH = 0x4d656164 // "daeM"
};

class CSceneManager {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void getSceneNodesFromType(E_SCENE_NODE_TYPE type, SceneNodeVector &nodes, const SceneNodePointer &start);
};

}

class IDevice {
public:
    scene::CSceneManager *getSceneManager() const { return sceneManager; }

private:
    unsigned char unknown_00[24];
    scene::CSceneManager *sceneManager;
};

}

glitch::IDevice *GetDevice();

// Sorts the parents of all meshes by the level number in their names ("..._lod2"). Nodes without a number belong to
// the first level.
void LevelObject::setLodNodes()
{
    typedef std::vector<glitch::scene::ISceneNode *, GameAllocator<glitch::scene::ISceneNode *> > NodeVector;
    enum { LEVEL_COUNT = 6 };

    if (lodGroup == 0 || lodGroup == 255)
        return;

    NodeVector levels[LEVEL_COUNT];
    glitch::scene::CSceneManager *sceneManager = GetDevice()->getSceneManager();
    SceneNodeVector meshes;
    sceneManager->getSceneNodesFromType(glitch::scene::ESNT_DAE_MESH, meshes, sceneNode);
    sceneManager->getSceneNodesFromType(glitch::scene::ESNT_DAE_SKINNED_MESH, meshes, sceneNode);
    sceneManager->getSceneNodesFromType(glitch::scene::ESNT_DAE_MODULAR_MESH, meshes, sceneNode);

    bool hasLevels = false;
    for (size_t i = 0; i < meshes.size(); ++i) {
        glitch::scene::ISceneNode *node = meshes[i].get()->parent;
        const char *name = node->getName();
        const char suffix[] = "_lod";
        const char *found = strstr(name, suffix);
        if (found) {
            int level;
            if (sscanf(found + 4, "%d", &level) == 1) {
                hasLevels = true;
                levels[level].push_back(node);
            }
        } else {
            levels[0].push_back(node);
        }
    }
    if (hasLevels) {
        lodNodes = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/World/LevelObject.cpp", 774, 2)
            NodeVector[LEVEL_COUNT];
        for (int i = 0; i < LEVEL_COUNT; ++i)
            lodNodes[i].swap(levels[i]);
    }
}
