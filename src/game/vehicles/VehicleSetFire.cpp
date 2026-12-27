// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_setFire matches with the default inlining limits; Vehicle.cpp needs lower ones.

#define VEHICLE_CALLS_SOUND_MANAGER
#include "Vehicle.h"

void Vehicle::_setFire(int)
{
    bool inWater = false;
    for (int i = 0; i <= wheelCount; ++i) {
        if (physics->info[i].IsCurrentMaterialID(6)) {
            inWater = true;
            break;
        }
    }
    (void)inWater;
    fireNode = getFireNode(true);
    smokeNode = getSmokeNode(true);
    if (fireNode) {
        fireNode->setVisible(true);
        if (fireTimeline) {
            fireTimeline->setCurrentTime((fireTimeline->startTime + fireTimeline->endTime) * 0.5f);
            fireTimeline->setSpeed(1.0f);
        }
        if (!skidPlaying && !destroyed && !exploding && !unknown_5ec) {
            skidHandle = SoundManager::getInstance()->playSound("car_fire", GetPosition(), true, 0.0f);
            if (SoundManager::getInstance()->isSoundPlaying(skidHandle))
                skidPlaying = true;
        } else if (skidPlaying) {
            SoundManager::getInstance()->setSourcePos(skidHandle, GetPosition());
        }
        smokeNode->setVisible(true);
        if (smokeTimeline) {
            smokeTimeline->setCurrentTime((smokeTimeline->startTime + smokeTimeline->endTime) * 0.5f);
            smokeTimeline->setSpeed(1.0f);
        }
    } else if (smokeNode && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3
               && static_cast<float>(health) / static_cast<float>(maxHealth) > 0.0f) {
        unknown_793 = true;
        smokeNode->setVisible(true);
        if (smokeTimeline) {
            smokeTimeline->setCurrentTime((smokeTimeline->startTime + smokeTimeline->endTime) * 0.5f);
            smokeTimeline->setSpeed(1.0f);
        }
    } else {
        unknown_793 = false;
        if (smokeTimeline) {
            smokeTimeline->setCurrentTime(smokeTimeline->startTime);
            smokeTimeline->setSpeed(0.0f);
        }
        if (fireTimeline) {
            fireTimeline->setCurrentTime(fireTimeline->startTime);
            fireTimeline->setSpeed(0.0f);
        }
        if (skidPlaying) {
            SoundManager::getInstance()->stop(skidHandle, 0.0f);
            skidPlaying = false;
        }
    }
    if (!unknown_56c && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (unknown_568)
            material = unknown_568->getMaterial(0);
        else
            material = unknown_0dc->getMaterial(0);
        GS3DStuff::ChangeMaterialTexture(material, unknown_564);
        unknown_56c = true;
    }
}
