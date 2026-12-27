// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// Vehicle::init matches with the default inlining limits; Vehicle.cpp needs lower ones.
// -fno-early-inlining is fitted: only the matching bytes support it.

#include "Vehicle.h"

extern int gSmoke01PoolId;

void Vehicle::init()
{
    if (!body)
        CreateBody();
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].grounded = false;
    unknown_090 = 0.0f;
    vehicleFlags = 0;
    speed = 0.0f;
    objectFlags = 0;
    collisionFlags = 0;
    unknown_108 = 0;
    unknown_10c = 0;
    hornPlaying = false;
    skidPlaying = false;
    unknown_5ec = 0;
    setTargetSpeed(maxSpeed, false);
    repair(false);
    unknown_795 = false;
    unknown_544 = true;
    immobilized = false;
    unknown_4f4 = false;
    unknown_5e0 = 0;
    swappedFrom = -1;
    swappedTo = -1;
    maxHealth = baseMaxHealth;
    SetUv(false);
    targetingCharacter = 0;
    rearLights.SetVisible(false);
    resetDoorsAnimations();
    objectFlags8 &= ~0x20000;
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].node) {
            wheels[i].smoke = static_cast<TireSmoke *>(
                SceneNodeManager::getInstance()->grab(gSmoke01PoolId, 0, 0, 0, true));
            wheels[i].smoke->setVisible(false);
            glitch::scene::ITimelineController *timeline =
                wheels[i].smoke->getAnimators().front()->getTimelineController().get();
            if (timeline)
                timeline->setLoop(false);
            wheels[i].node->addChild(wheels[i].smoke);
            wheels[i].smoke->setPosition(vector3df(0.0f, 0.0f, -static_cast<float>(unknown_488 / 2)));
            wheels[i].smoke->updateAbsolutePosition(false);
        }
    }
    SoundManager *soundManager = SoundManager::getInstance();
    npcSecondEngineHandle = soundManager->getEmitter(npcSecondEngineSound.c_str(), 0);
    npcEngineHandle = soundManager->getEmitter(npcEngineSound.c_str(), 0);
}
