// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::triggerHeavyHitParticles, which calls the shared copies of the scene node pointer functions.

#define VEHICLE_CALLS_NODE_CONSTRUCT
#define VEHICLE_CALLS_NODE_DESTROY
#include "Vehicle.h"

void Vehicle::triggerHeavyHitParticles()
{
    if (heavyHitParticles.node)
        return;
    heavyHitParticles.grab(m_heavyHitParticlePoolId);
    sceneNode->addChild(heavyHitParticles.node);
    heavyHitParticles.node->setPosition(vector3df(0.0f, 0.0f, 0.0f));
    heavyHitActive = true;
    startParticlesFX(heavyHitParticles, false, false);
}
