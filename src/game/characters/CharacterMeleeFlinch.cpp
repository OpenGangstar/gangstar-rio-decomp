// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Names inferred. "used" makes GCC expand isKnockedDown only after it has estimated the branches.
inline bool isProtectedFromFlinching(Character *character)
{
    if (character->isCurrentPlayer()) {
        if ((character->stateFlags & Character::STATE_IDLE) != 0)
            return true;
        if (character->hasAttacked(500))
            return true;
    }
    return false;
}

// Stand-in for callers elsewhere in the retail file: without used 31 of the 119 words of Character::meleeFlinch differ.
__attribute__((used)) inline bool isKnockedDown(Character *character)
{
    return character->flinchVariant == 2 || character->fallHealth > character->getHealth();
}

void Character::meleeFlinch(Character *source)
{
    if (!isInAVehicle() && !isFallenDown) {
        if (!isProtectedFromFlinching(this)) {
            if (!isCurrentPlayer())
                setTurnTowardPoint(source->GetPosition());
            if (!GameObjectManager::isCritter(this)) {
                if (source->faction == 6)
                    AnimationManager::getInstance()->switchAnimations(*this, animations, AnimationManager::getInstance()->getAnimationSet(116));
                else
                    AnimationManager::getInstance()->switchAnimations(*this, animations, AnimationManager::getInstance()->getAnimationSet(source->getWeapon()->animationSet));
            }
            flinchVariant = source->kickState;
            if (isKnockedDown(this)) {
                setAction(70, 122);
                fallDown();
                isMeleeFlinching = false;
            } else {
                setAction(71, flinchVariant + 120);
                isMeleeFlinching = true;
            }
        } else {
            applyDamage(0, 14, 0, -1);
        }
    }
}
