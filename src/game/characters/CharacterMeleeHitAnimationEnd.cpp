// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=5
// The limits are fitted. Retail expands AnimationManager::getInstance() twice in this function and calls
// it twice, which means that the original unit had reached its growth limit.
#include "CharacterInternal.h"

// Name inferred. As an inline predicate the test is not guessed unlikely as a comparison with a constant.
inline bool isChainsaw(const LevelObject *object)
{
    return object->metatype == 80;
}

bool Character::onMeleeHitAnimationEnd(Character *character, AnimationManager::Clip)
{
    if (character->isCurrentPlayer() && g_throwGrenadeStarted) {
        character->setWeapon(character->getWeapon()->getWeaponType());
        character->Character::leaveCombat();
        g_throwGrenadeStarted = false;
    }
    if (character->kicksLeft == 0) {
        if (Application::s_application->device->timer->getTime() - character->attackTimer < 300)
            return true;
    }
    character->resetAnimationToMonitor();
    Weapon *weapon = character->getWeapon();
    if (weapon && isChainsaw(weapon)) {
        weapon->stopChainsawSmokeParticles();
        weapon->stopChainsawBloodParticles();
    }
    bool result;
    Character *victim = static_cast<Character *>(character->target);
    if (victim) {
        if (!(victim->info->flags & 2)) {
            victim->applyDamage(0, 14, 0, -1);
        } else if (victim->isFallenDown || victim->unknown_77d || victim->getHealth() <= 0) {
            character->isMeleeing = false;
            AnimationManager::getInstance()->switchAnimation(character->animations, 119, character->animations, 129 + character->kickState);
            if (AnimationManager::getInstance()->getAnimation(character->animations, 119) > 0) {
                result = character->setAnimation(119, 1.0f, 1, onMeleeHitReturnAnimationEnd, false);
                character->setAnimationToMonitor(119, false);
            } else {
                result = character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
                character->kickState = -1;
            }
            if (character->isCurrentPlayer())
                Player::s_player->resetMeleeZoom();
            return result;
        }
    }
    if (character->kicksLeft > 0 && character->isMeleeing) {
        result = false;
        if (++character->kickState > 2) {
            character->isMeleeing = false;
            if (character->isCurrentPlayer())
                Player::s_player->resetMeleeZoom();
            character->kickState = -1;
            result = character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
        }
        --character->kicksLeft;
        character->attackTimer = Application::s_application->device->timer->getTime();
    } else if (character->kickState >= 0) {
        character->isMeleeing = false;
        AnimationManager::getInstance()->switchAnimation(character->animations, 119, character->animations, 129 + character->kickState);
        if (AnimationManager::getInstance()->getAnimation(character->animations, 119) > 0) {
            result = character->setAnimation(119, 1.0f, 1, onMeleeHitReturnAnimationEnd, false);
            character->setAnimationToMonitor(119, false);
        } else {
            result = false;
            character->kickState = -1;
        }
    } else {
        character->isMeleeing = false;
        result = character->setAnimation(142, 1.0f, 125, onAnimationEnd, false);
    }
    if (character->isCurrentPlayer())
        character->unknown_8e0 = g_canFlinch;
    return result;
}
