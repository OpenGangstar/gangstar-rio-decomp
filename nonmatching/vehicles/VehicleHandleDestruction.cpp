// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_handleDestruction differs in 1 of 396 words. Retail compares the height with the water level with fcmps and
// this source with fcmpes (+0x248). The jump behind it is the same (bpl). GCC uses fcmps for a jump on "not less", so
// retail expanded the jump that way: the block for a wheel under water followed the comparison directly. Here the block
// that leads to the next wheel follows it, GCC expands a jump on "less" and turns it round later.
//
// Three attempts in round 10. The helper isStandingStill settled ten words. About 35 other forms of the loop
// (helpers for the wheel, the comparison and the whole loop, a negated flag, nested tests, the end of the loop in its
// condition) keep the word or change the size to 1,544, 1,548, 1,620 or 1,628 bytes. With !(height >= water) the
// comparison is fcmps, but the jump differs.
//
// Five attempts in round 12, all worse: the whole sinking inside the loop (1,564 bytes), one named bool over both tests and the
// sinking as the first branch (1,576 bytes each), the test for an aeroplane inside the loop as an assignment (1,576) and
// as a nested test (1,548). All of them keep fcmpes.

#define VEHICLE_CALLS_SOUND_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

// The name is inferred. As a function of its own, the test puts the last two cold blocks in the order of retail.
static inline bool isStandingStill(const Vehicle *vehicle)
{
    return vehicle->velocity.X == 0.0f && vehicle->velocity.Y == 0.0f && vehicle->velocity.Z == 0.0f;
}

void Vehicle::_handleDestruction(int elapsed)
{
    bool inWater = false;
    for (int i = 0; i <= wheelCount; ++i) {
        if (physics && physics->info[i].IsCurrentMaterialID(6)
            && GetPosition().Z < physics->GetWaterHeight(GetPosition())) {
            inWater = true;
            break;
        }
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
        if (isStandingStill(this) && bottom + height < 0.0f) {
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
