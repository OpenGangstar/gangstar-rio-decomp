// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining --param large-unit-insns=100 --param inline-unit-growth=0
//
// Vehicle::grabSceneNode takes a model from the pool and keeps the nodes that the game animates.
// The inlining options are fitted: retail expanded only one of the pointer releases here.

#define VEHICLE_EXPANDS_POINTER_DESTROY
#include "Vehicle.h"

namespace glf {
class Thread {
public:
    static bool sIsMain();
};
}

ISceneNode *Vehicle::grabSceneNode(int type, void ***cache, bool unknown)
{
    ISceneNode *const result = LevelObject::grabSceneNode(type ? type : 24, cache, unknown);
    getLodNodes();
    if (crushedNode)
        crushedNode->setVisible(false);
    VehicleNodeCache *const nodes = reinterpret_cast<VehicleNodeCache *>(*cache);
    unknown_0dc = nodes->bodyNode;
    morphingMesh = nodes->morphingMesh;
    for (int i = 0; i < doorCount; ++i) {
        doors[i].dummy = nodes->doorDummies[i];
        if (nodes->doorAnimators[i]) {
            doors[i].node = nodes->doorAnimators[i];
            doors[i].openAnimation = doors[i].node->getAnimationIndex("car_open_door");
            doors[i].closeAnimation = doors[i].node->getAnimationIndex("car_close_door");
        }
    }
    for (int i = 0; i < seatCount; ++i)
        seats[i].dummy = nodes->seatDummies[i];
    if (nodes->turretParent && turretWeapon) {
        nodes->turretParent->addChild(turretWeapon->sceneNode.get());
        turretWeapon->sceneNode.get()->setVisible(true);
        turretBarrel = turretWeapon->sceneNode.get()->getSceneNodeFromUID("gun_barrel-node").get();
    }
    unknown_560 = nodes->unknown_34;
    unknown_564 = nodes->unknown_38;
    unknown_568 = nodes->unknown_3c;
    secondaryNode = nodes->secondaryNode;
    ISceneNode *const shadow = sceneNode->getSceneNodeFromUID("shadow-node").get();
    if (shadow)
        shadow->getParent()->slot_0d4(1);
    if (glf::Thread::sIsMain())
        Vehicle::PostLoad(false);
    unknown_6c8 = true;
    if (nodes->effectsParent)
        effectsParent = nodes->effectsParent;
    frontLights.lights[0].dummyName = gCarLightBdae[0].firstDummy;
    frontLights.lights[1].dummyName = gCarLightBdae[0].secondDummy;
    frontLights.pool = SceneNodeManager::getInstance()->findOrCreatePool(gCarLightBdae[0].file, 0, 0);
    frontLights.SetScene(sceneNode.get());
    rearLights.lights[0].dummyName = gCarLightBdae[1].firstDummy;
    rearLights.lights[1].dummyName = gCarLightBdae[1].secondDummy;
    rearLights.pool = SceneNodeManager::getInstance()->findOrCreatePool(gCarLightBdae[1].file, 0, 0);
    rearLights.SetScene(sceneNode.get());
    sirenLights.lights[0].dummyName = gCarLightBdae[2].firstDummy;
    sirenLights.lights[1].dummyName = gCarLightBdae[2].secondDummy;
    sirenLights.pool = SceneNodeManager::getInstance()->findOrCreatePool(gCarLightBdae[2].file, 0, 0);
    sirenLights.SetScene(sceneNode.get());
    return result;
}
