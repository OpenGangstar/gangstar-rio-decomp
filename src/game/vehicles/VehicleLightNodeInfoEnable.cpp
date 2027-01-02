// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::LightNodeInfo::Enable takes the two lamps of a pair from the pool or gives them back.
// The compiler unrolls both loops, so the two temporaries share one stack slot as in retail.

#define VEHICLE_CALLS_NODE_CONSTRUCT
#include "Vehicle.h"
// Stand-in for uses elsewhere in the retail file: without it Vehicle::LightNodeInfo::Enable does not match.
template boost::intrusive_ptr<ISceneNode>::~intrusive_ptr();
void Vehicle::LightNodeInfo::Enable(bool enabled)
{
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    if (!enabled) {
        for (int i = 0; i < LIGHT_COUNT; ++i) {
            if (lights[i].node) {
                lights[i].node->remove();
                manager->drop(pool, lights[i].node);
                lights[i].node = 0;
            }
        }
    } else {
        for (int i = 0; i < LIGHT_COUNT; ++i) {
            if (!lights[i].node) {
                lights[i].node = manager->grab(pool, 0, 0, 0, true);
                if (lights[i].dummy)
                    lights[i].dummy->addChild(lights[i].node);
            }
        }
    }
}
