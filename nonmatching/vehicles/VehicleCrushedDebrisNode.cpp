// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 18 words differ: r4 and r5 are swapped throughout; the instructions are the same.
// The return value costs 26720 in the register allocator, `this` 23630; retail ranks them the other way round.
// A separate local for the member gives the right order but 372 bytes. 7 variants tried.
//
// Vehicle::getCrushedDebrisNode takes the model of a crushed vehicle from the pool.

#define VEHICLE_CALLS_NODE_RELEASE
#include "../../src/game/vehicles/Vehicle.h"

ISceneNode *Vehicle::getCrushedDebrisNode(bool create)
{
    if (create && !crushedNode && unknown_369 && GameObjectManager::sGom.metaTypes[metaType].type == 4) {
        crushedNode = SceneNodeManager::getInstance()->grab(gCrushedPoolId, 0, 0, 0, true);
        if (crushedNode) {
            sceneNode.get()->addChild(crushedNode);
            crushedTimeline = crushedNode->getAnimators().front()->getTimelineController().get();
            crushedTimeline->setLoop(false);
        }
    }
    return crushedNode;
}
