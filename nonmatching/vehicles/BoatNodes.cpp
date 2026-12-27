// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-vrp
#include "../../src/game/vehicles/Boat.h"

namespace glf {
class Thread {
public:
    static bool sIsMain();
};
}

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    int findOrCreatePool(const char *name, int count, glitch::collada::CColladaFactory *factory);
    glitch::scene::ISceneNode *grab(int pool, LevelObject *object, int unknown, void ***cache, bool unknown2);
};

// The same record as MetatypeInfo, with the list that tells the police apart.
struct CopMetatype {
    unsigned char unknown_00[0x24];
    int *firstCop; // Name inferred.
    int *lastCop;
    unsigned char unknown_2c[12];
};

// Whether objects of this metatype belong to the police.
static inline bool isCop(int metatype)
{
    const CopMetatype &type = reinterpret_cast<const CopMetatype &>(GameObjectManager::sGom.getMetatype(metatype));
    return type.firstCop != type.lastCop && *type.firstCop >= 0;
}

// Nodes that setupSceneNode finds once for every pooled model.
struct BoatNodeCache {
    int unknown_00[17];
    glitch::scene::ISceneNode *skinMesh; // 0x44
    int unknown_48[6];
    glitch::scene::ISceneNode *frontWheel; // 0x60
    glitch::scene::ISceneNode *backWheel;
    glitch::scene::ISceneNode *hull;
    glitch::scene::ISceneNode *water;
    glitch::scene::ISceneNode *propeller;
    glitch::scene::ISceneNode *wakeParents[2];
    int wakePool;
    int beaconPool;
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
        map->~CMaterialVertexAttributeMap(); ::operator delete((void *)map); }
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
static inline const int &std_min(const int &a, const int &b) { return b < a ? b : a; }
static inline int smaller(int a, int b) { return a < b ? a : b; }
// Not matching: the seven out-of-line assertion blocks after the first six come in another order (retail puts the one
// for the mesh before those for the wake nodes); 14 of 469 words differ.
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
    const bool hasWake = wakeParents[0] || wakeParents[1]; if (hasWake) {
        int count = gPhonePerf->unknown_98 + gPhonePerf->unknown_94; if (count >= gPhonePerf->maximumWakeCount) count = gPhonePerf->maximumWakeCount;
        wakePool = SceneNodeManager::getInstance()->findOrCreatePool("./p_water_boat_00.bdae", count, 0);
        if (wakeParents[0]) {
            wakeNodes[0] = manager->grab(wakePool, 0, 0, 0, true);
            wakeNodes[0]->setVisible(false);
            glitch::scene::ITimelineController *const timeline = firstAnimator(wakeNodes[0])->getTimelineController();
            if (timeline) timeline->setLoop(false);
            wakeParents[0]->addChild(wakeNodes[0]);
        }
        if (wakeParents[1]) {
            wakeNodes[1] = manager->grab(wakePool, 0, 0, 0, true);
            wakeNodes[1]->setVisible(false);
            glitch::scene::ITimelineController *const timeline = firstAnimator(wakeNodes[1])->getTimelineController();
            if (timeline) timeline->setLoop(false);
            wakeParents[1]->addChild(wakeNodes[1]);
        }
    }
    setMeshMaterial(waterNode, m_waterClippingMat);    waterNode->setRenderingLayer(145);
    skinMesh->setRenderingLayer(200);
}
