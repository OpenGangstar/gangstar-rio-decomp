// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// The marked type of the character is a police officer's; name inferred. "used" makes GCC expand it only
// after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used Character::getThreatFactor has 632 bytes in place of 636.
__attribute__((used)) inline bool isPolice(const Character *character)
{
    return GameObjectManager::isCop(character->metatype);
}

// Name inferred. GCC expands this static function late, because it is called once.
static bool isHarmless(const LevelObject *object)
{
    if ((object->info->flags & 8) == 0 && !object->isVehicle())
        return false;
    return true;
}

float Character::getThreatFactor(LevelObject *object)
{
    float factor = 1.0f;
    if (object->getHealth() <= 25)
        factor = 0.0f;
    if (object->isHuman()) {
        Character *character = static_cast<Character *>(object);
        if (character == target && !character->isDown() && !character->isKnockedOut())
            factor *= g_NPCCurrentTargetThreatFactor * 0.01f;
        if (character->isInAVehicle())
            factor *= 0.5f;
        if (character->isCurrentPlayer()) {
            factor += factor;
            if (isPolice(this))
                factor += factor;
        }
        if (this == character->target)
            factor *= 1.8f;
        if (character->isDown())
            factor *= 0.099999994f;
        if (character->isKnockedOut())
            factor *= 0.0f;
        if (character->faction == 1)
            factor *= 0.0f;
        else
            factor *= 1.5f;
        factor -= FactionsManager::getInstance()->getReputationLevel(faction, character->faction);
    } else if (isHarmless(object)) {
        factor = 0.0f;
    }
    return factor;
}
