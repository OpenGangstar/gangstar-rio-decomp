// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same class.
#include "Boat.h"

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
    if (__sync_sub_and_fetch(&map->references, 1) == 0)
        delete map;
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

SceneNodeCleanup Boat::setupSceneNode(int type, glitch::scene::ISceneNode *root, int unknown, void **cache)
{
    const SceneNodeCleanup result = Vehicle::setupSceneNode(type, root, unknown, cache);
    BoatNodeCache *const nodes = reinterpret_cast<BoatNodeCache *>(cache);
    nodes->frontWheel = root->getSceneNodeFromUID("wheel_front-node").get();
    nodes->backWheel = root->getSceneNodeFromUID("wheel_back-node").get();
    nodes->skinMesh = root->getSceneNodeFromUID("car_body-mesh-morpher").get();
    nodes->hull = root->getSceneNodeFromUID("car_body-node").get();
    nodes->propeller = root->getSceneNodeFromUID("propellor-mesh").get();
    nodes->water = root->getSceneNodeFromUID("water_clipping-mesh").get();
    nodes->wakeParents[0] = root->getSceneNodeFromUID("dummy_p_water_boat_00-node").get();
    nodes->wakeParents[1] = root->getSceneNodeFromUID("dummy_p_water_boat_01-node").get();
    if (nodes->wakeParents[0] || nodes->wakeParents[1])
        nodes->wakePool = SceneNodeManager::getInstance()->findOrCreatePool("./p_water_boat_00.bdae", 0, 0);
    if (isCop(metatype))
        nodes->beaconPool = SceneNodeManager::getInstance()->findOrCreatePool("./light_boat_speedboat_police.bdae", 0, 0);
    return result;
}

static inline void setMeshMaterial(glitch::scene::IMeshSceneNode *node,
                                   const boost::intrusive_ptr<glitch::video::CMaterial> &material)
{
    const boost::intrusive_ptr<glitch::scene::IMesh> mesh = node->getMesh();
    static_cast<glitch::scene::IMaterialMesh *>(mesh.operator->())
        ->setMaterial(0, material, boost::intrusive_ptr<glitch::video::CMaterialVertexAttributeMap>());
}

glitch::scene::ISceneNode *Boat::grabSceneNode(int type, void ***, bool unknown)
{
    BoatNodeCache *nodes;
    glitch::scene::ISceneNode *const result = Vehicle::grabSceneNode(type ? type : 33, reinterpret_cast<void ***>(&nodes), unknown);
    wheels[0].node = nodes->frontWheel;
    wheels[2].node = nodes->backWheel;
    hullNode = nodes->hull;
    propellerNode = nodes->propeller;
    wakeParents[0] = nodes->wakeParents[0];
    wakeParents[1] = nodes->wakeParents[1];
    unknown_488 = 20;
    SceneNodeManager::getInstance();
    if (isCop(metatype))
        beaconPool = nodes->beaconPool;
    if (wakeParents[0] || wakeParents[1])
        wakePool = nodes->wakePool;
    if (glf::Thread::sIsMain())
        Boat::PostLoad(false);
    waterNode = nodes->water;
    setMeshMaterial(static_cast<glitch::scene::IMeshSceneNode *>(waterNode), m_waterClippingMat);
    waterNode->setRenderingLayer(145);
    skinMesh->setRenderingLayer(200);
    enableBackfaceCulling(true);
    if (flags & 1)
        CreateBody();
    return result;
}
