// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "Boat.h"

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    int findOrCreatePool(const char *name, int count, glitch::collada::CColladaFactory *factory);
    glitch::scene::ISceneNode *grab(int pool, LevelObject *object, int unknown, void ***cache, bool unknown2);
};

namespace glitch {
namespace video {
class CMaterialVertexAttributeMap {
public:
    ~CMaterialVertexAttributeMap();
    mutable int references;
};
inline void intrusive_ptr_release(const CMaterialVertexAttributeMap *map)
{
    if (__sync_sub_and_fetch(&map->references, 1) == 0) {
        map->~CMaterialVertexAttributeMap();
        ::operator delete((void *)map);
    }
}
}

namespace scene {
// A mesh with materials; the order of its virtual functions follows the retail calls.
class IMaterialMesh : public IMesh {
public:
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void setMaterial(unsigned int index, const boost::intrusive_ptr<video::CMaterial> &material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap> &map);
};
}
}

static inline void setMeshMaterial(glitch::scene::ISceneNode *node, const boost::intrusive_ptr<glitch::video::CMaterial> &material)
{
    const boost::intrusive_ptr<glitch::scene::IMesh> mesh = static_cast<glitch::scene::IMeshSceneNode *>(node)->getMesh();
    static_cast<glitch::scene::IMaterialMesh *>(mesh.operator->())->setMaterial(0, material, boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>());
}

// Retail has its copy out of line, which decides the order of the assertion blocks.
template glitch::scene::IMesh *boost::intrusive_ptr<glitch::scene::IMesh>::operator->() const;

struct AnimatorEntry {
    AnimatorEntry *next;
    AnimatorEntry *previous;
    boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator> animator;
};
static inline glitch::scene::ISceneNodeAnimator *firstAnimator(const glitch::scene::ISceneNode *node)
{
    return reinterpret_cast<const AnimatorEntry *const &>(node->getAnimators())->animator.operator->();
}
struct PhonePerf {
    unsigned char unknown_00[140];
    int maximumWakeCount; // Names inferred.
    int unknown_90;
    int unknown_94;
    int unknown_98;
};
extern PhonePerf *gPhonePerf;
// Finds the nodes of the model by name and gives the boat its two wakes.
void Boat::loadExtraNodeElements()
{
    wheels[0].node = sceneNode->getSceneNodeFromUID("wheel_front-node").get();
    wheels[2].node = sceneNode->getSceneNodeFromUID("wheel_back-node").get();
    skinMesh = sceneNode->getSceneNodeFromUID("car_body-mesh-morpher").get();
    hullNode = sceneNode->getSceneNodeFromUID("car_body-node").get();
    propellerNode = sceneNode->getSceneNodeFromUID("propellor-mesh").get();
    waterNode = sceneNode->getSceneNodeFromUID("water_clipping-mesh").get();
    wakeParents[0] = sceneNode->getSceneNodeFromUID("dummy_p_water_boat_00-node").get();
    wakeParents[1] = sceneNode->getSceneNodeFromUID("dummy_p_water_boat_01-node").get();
    SceneNodeManager *const manager = SceneNodeManager::getInstance();
    if (wakeParents[0] || wakeParents[1]) {
        int count = gPhonePerf->unknown_98 + gPhonePerf->unknown_94;
        if (count >= gPhonePerf->maximumWakeCount)
            count = gPhonePerf->maximumWakeCount;
        wakePool = SceneNodeManager::getInstance()->findOrCreatePool("./p_water_boat_00.bdae", count, 0);
        if (wakeParents[0]) {
            wakeNodes[0] = manager->grab(wakePool, 0, 0, 0, true);
            wakeNodes[0]->setVisible(false);
            glitch::scene::ITimelineController *const timeline = firstAnimator(wakeNodes[0])->getTimelineController();
            if (timeline)
                timeline->setLoop(false);
            wakeParents[0]->addChild(wakeNodes[0]);
        }
        if (wakeParents[1]) {
            wakeNodes[1] = manager->grab(wakePool, 0, 0, 0, true);
            wakeNodes[1]->setVisible(false);
            glitch::scene::ITimelineController *const timeline = firstAnimator(wakeNodes[1])->getTimelineController();
            if (timeline)
                timeline->setLoop(false);
            wakeParents[1]->addChild(wakeNodes[1]);
        }
    }
    setMeshMaterial(waterNode, m_waterClippingMat);
    waterNode->setRenderingLayer(145);
    skinMesh->setRenderingLayer(200);
}
