// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::explode has the retail size (1,012 bytes) and the same instructions. Only the order of three cold
// blocks differs: retail puts the __assert2 call of sceneNode-> before the setLastUsedVehicle and
// postExplosion blocks, this source puts it after them.

#define VEHICLE_CALLS_SOUND_MANAGER
#define VEHICLE_CALLS_SCRIPT_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

static inline void forget(Player *p, const Vehicle *v) { if (v != p->currentVehicle) return; p->setLastUsedVehicle(0); }
static inline bool isCurrent(const Vehicle *v) { return v == Player::s_player->currentVehicle; }
static inline bool isPlayer(const Character *c) { return c == Player::s_player; }
void Vehicle::explode(bool playSound, bool visible)
{
    if (exploding)
        return;
    forget(Player::s_player, this);
    if (getDriver() && isPlayer(getDriver()))
        getDriver()->reparentToWorld(true);
    if (isPlayerInCar())
        AchievementManager::getInstance()->recordDeath(*Player::s_player);
    exploding = true;
    if (explosionTimeline) {
        if (interior) {
            enableSkinning(true);
            toggleInterior(true);
        }
        setLod(0);
        sceneNode->addAnimator(explosionAnimator);
        explosionTimeline->setAnimation(0);
        explosionTimeline->setLoop(false);
        if (visible)
            explosionTimeline->setCurrentTime(explosionTimeline->startTime);
        else
            explosionTimeline->setCurrentTime(explosionTimeline->endTime);
        explosionTimeline->setAnimationEndCallback(VehicleExplosionAnimCallback, this);
    } else {
        postExplosion();
    }
    if (morphingMesh) {
        morphingMesh->addFrontWeight(1.0f);
        morphingMesh->addBackWeight(1.0f);
    }
    if (!unknown_56c && static_cast<float>(health) / static_cast<float>(maxHealth) < 0.5f) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (unknown_568)
            material = unknown_568->getMaterial(0);
        else
            material = unknown_0dc->getMaterial(0);
        GS3DStuff::ChangeMaterialTexture(material, unknown_564);
        unknown_56c = true;
    }
    health = 0;
    if (playSound) {
        if (ScriptManager::getInstance()->isInCinematic())
            SoundManager::getInstance()->playSound("car_explode");
        else
            SoundManager::getInstance()->playSound("car_explode", GetPosition(), false, 0.0f);
    }
    if (visible)
        Explosion::drawExplosion(explosionType, GetPosition(), vector3df(50.0f, 50.0f, 50.0f), true);
    Explosion::applyExplosionDamage(this, this, GetPosition(), 700.0f, 800, -1);
    destroy();
}
