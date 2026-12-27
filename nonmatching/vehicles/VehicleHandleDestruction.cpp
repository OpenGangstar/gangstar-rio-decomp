// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_handleDestruction differs in 11 of 396 words. Retail compares the height with the water level
// with fcmps and this source with fcmpes (+0x248): the combine pass picks fcmps when it moves the result of the call
// into a comparison whose jump already skips the body, so retail had no block between the two there. The two last cold blocks (the arguments of
// setLastUsedVehicle and of Lock::setTarget) are in the other order.

#define VEHICLE_CALLS_SOUND_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

void Vehicle::_handleDestruction(int elapsed)
{
    bool inWater = false;
    for (int i = 0; i <= wheelCount; ++i) {
        inWater = physics && physics->info[i].IsCurrentMaterialID(6)
                  && GetPosition().Z < physics->GetWaterHeight(GetPosition());
        if (inWater)
            break;
    }

    if (!inWater || GameObjectManager::isAirplane(metaType)) {
        if (effectsParent && isDead()) {
            if (!skidPlaying && !destroyed && !exploding && !unknown_5ec) {
                skidHandle = SoundManager::getInstance()->playSound("car_fire", GetPosition(), true, 0.0f);
                if (SoundManager::getInstance()->isSoundPlaying(skidHandle))
                    skidPlaying = true;
            } else if (skidPlaying) {
                SoundManager::getInstance()->setSourcePos(skidHandle, GetPosition());
            }
            unknown_5ec += elapsed;
            if (unknown_5ec >= 6000) {
                unknown_5ec = 0;
                if (this == Lock::getInstance()->target)
                    Lock::getInstance()->setTarget(0, true);
                explode(true, true);
            }
            fireNode = getFireNode(true);
            fireNode->setVisible(true);
            if (fireTimeline) {
                fireTimeline->setCurrentTime((fireTimeline->startTime + fireTimeline->endTime) * 0.5f);
                fireTimeline->setSpeed(1.0f);
            }
            smokeNode = getSmokeNode(true);
            smokeNode->setVisible(true);
            if (smokeTimeline) {
                smokeTimeline->setCurrentTime((smokeTimeline->startTime + smokeTimeline->endTime) * 0.5f);
                smokeTimeline->setSpeed(1.0f);
            }
        } else if (smokeNode && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.3
                   && static_cast<float>(health) / static_cast<float>(maxHealth) > 0.0f) {
            if (!unknown_793)
                sirenPlaying = true;
            unknown_793 = true;
            smokeNode->setVisible(true);
            if (smokeTimeline) {
                smokeTimeline->setCurrentTime((smokeTimeline->startTime + smokeTimeline->endTime) * 0.5f);
                smokeTimeline->setSpeed(1.0f);
            }
        } else {
            if (unknown_793)
                sirenPlaying = true;
            unknown_793 = false;
            smokeNode = getSmokeNode(true);
            if (smokeTimeline) {
                smokeTimeline->setCurrentTime(smokeTimeline->startTime);
                smokeTimeline->setSpeed(0.0f);
            }
            fireNode = getFireNode(true);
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
    } else if (this != Player::s_player->getVehicle()) {
        const float height = unknown_0dc->getLocalBoundingBox().MaxEdge.Z;
        const float bottom = GetPosition().Z;
        if (velocity.X == 0.0f && velocity.Y == 0.0f && velocity.Z == 0.0f && bottom + height < 0.0f) {
            if (static_cast<LevelObject *>(this) == Player::s_player->currentVehicle)
                Player::s_player->setLastUsedVehicle(0);
            exploded = true;
            health = 0;
            stopDriving();
            Stop();
            stopSiren();
            destroyed = true;
        }
    }
}
