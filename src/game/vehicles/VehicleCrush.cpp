// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::crush destroys the vehicle that another one rolls over.

#include "Vehicle.h"

void Vehicle::crush(Vehicle *attacker)
{
    unknown_370 = 0;
    unknown_374 = 2;
    setLod(0);
    crushedNode = getCrushedDebrisNode(true);
    if (crushedNode) {
        sceneNode->addChild(crushedNode);
        crushedNode->setVisible(true);
        crushedTimeline->setClip("crush");
    }
    const int previousHealth = health;
    applyDamage(maxHealth, 9, attacker, -1);
    const int remainingHealth = health;
    const bool killed = previousHealth > 0 && remainingHealth <= 0;
    if (attacker && killed && attacker->isPlayerDriving()) {
        Player::s_player->onObjectKilled(this, 0);
        // The two types of vehicle that can crush others.
        const bool isType491 = attacker->metaType == 491;
        const bool isType492 = attacker->metaType == 492;
        if (isType491 || isType492)
            AchievementManager::getInstance()->recordCrushedVehicle(*this);
    }
}
