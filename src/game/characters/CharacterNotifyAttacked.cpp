// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=0
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// Character::notifyAttacked() has 1432 bytes in place of 1220.
//
// Retail calls the destructor of the string here, because the inliner reached its
// limit in the large Character.cpp. The parameters apply that limit to this small
// file too.
#include "CharacterInternal.h"

void Character::notifyAttacked(LevelObject *attacker)
{
    if (!attacker || !attacker->isHuman())
        return;
    if (FactionsManager::getInstance()->isFriendly(faction, static_cast<Character *>(attacker)->faction))
        return;
    if (!target)
        target = attacker;
    if (unknown_736)
        attacker->getIdString();
    if (GameObjectManager::isCritter(this))
        return;
    Character *other = static_cast<Character *>(manager->GetFirst(0));
    while (other) {
        if (other != this && other->isHuman()) {
            if (unknown_736) {
                glf::Console::Println("\t[%s] [m_isAttacked: %s][isFactionActive: %s][isFriendly: %s][radius: %s {%i < %i}]",
                    other->getIdString().c_str(), other->isAttacked ? "true" : "false",
                    FactionsManager::getInstance()->isActive(other->faction) ? "true" : "false",
                    FactionsManager::getInstance()->isFriendly(other->faction, faction) ? "true" : "false",
                    other->GetPosition().getDistanceFromSQ(GetPosition()) <= 1000000.0f ? "true" : "false",
                    other->GetPosition().getDistanceFromSQ(GetPosition()), 1000000);
            }
            if (!other->isAttacked && !other->isFleeing && FactionsManager::getInstance()->isActive(other->faction) && FactionsManager::getInstance()->isFriendly(other->faction, faction)) {
                int radius = 1000000;
                if (other->isInAVehicle())
                    radius = 4000000;
                if ((other->GetPosition() - GetPosition()).getLengthSQ() <= radius) {
                    if (unknown_736)
                        glf::Console::Println(" >NOTIFIED<");
                    if (other->isAggressive()) {
                        other->setAttacked(attacker, true);
                        if (static_cast<Character *>(attacker)->isTargetable() && other->canDetect(attacker))
                            other->target = attacker;
                    } else {
                        other->isFleeing = true;
                    }
                }
            }
            if (unknown_736)
                glf::Console::Println("\n");
        }
        other = static_cast<Character *>(other->next);
    }
}
