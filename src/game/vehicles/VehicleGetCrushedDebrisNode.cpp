// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::getCrushedDebrisNode takes the model of a crushed vehicle from the pool.

#define VEHICLE_CALLS_NODE_RELEASE
#include "Vehicle.h"

// The name is inferred. As a function of its own, the test changes the block frequencies, and with them the order in
// which GCC gives registers to the vehicle and to the returned node.
static inline bool hasCrushedModel(const Vehicle *vehicle)
{
    return vehicle->unknown_369 && GameObjectManager::sGom.metaTypes[vehicle->metaType].type == 4;
}

ISceneNode *Vehicle::getCrushedDebrisNode(bool create)
{
    if (create && !crushedNode && hasCrushedModel(this)) {
        crushedNode = SceneNodeManager::getInstance()->grab(gCrushedPoolId, 0, 0, 0, true);
        if (crushedNode) {
            sceneNode.get()->addChild(crushedNode);
            crushedTimeline = crushedNode->getAnimators().front()->getTimelineController().get();
            crushedTimeline->setLoop(false);
        }
    }
    return crushedNode;
}
