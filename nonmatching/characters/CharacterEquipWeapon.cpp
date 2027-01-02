// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::equipWeapon: puts a weapon into the character's hands and restarts the animations.
//
// Difference: 9 of 282 words, first at +0x358. Size, instructions and registers agree; only the order of the four
// blocks that hold the second half of a 64-bit state test differs. Retail puts the block of state 0x80000 last,
// here it is the first of the four.
// Cause, from -fdump-rtl-bbro-details: the four blocks have the estimated frequencies 105, 59, 30 and 21, in the
// order of the tests. GCC splits the 64-bit comparison after it has dropped the estimate of the source, so each
// block gets 29 percent of the block that tests it. The test of 0x80000 itself would have to run more rarely than
// the three tests that follow it.
// Round 11: 4 attempts. 140 forms of the four tests (helpers early and late, local bools, nested tests).
// Round 13: 2 attempts. A hint on the test of 0x80000 (no effect, for the reason above), and a late helper for the
// four tests, which stays a call (1000 bytes).
#define SINGLETONS_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"

// "used" stands for the many callers in retail's file: GCC then expands this only after it has estimated the
// branches, and the rare second call below stays a call, as in retail. It replaces two fitted growth limits.
__attribute__((used)) inline AnimationManager *AnimationManager::getInstance()
{
    if (!s_animMgr) {
        s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager;
        s_animMgr->init();
    }
    return s_animMgr;
}

// Names inferred.
inline bool isChangingVehicleState(const Character *character)
{
    if (character->hasState(0x80000000ULL) || character->hasState(0x100000000ULL) || character->hasState(0x200000000ULL))
        return true;
    return false;
}

inline bool isInFirstMoveState(const Character *character)
{
    if (character->hasState(0x80000ULL))
        return true;
    return false;
}

void Character::equipWeapon(Weapon *weapon, bool animate, bool lower)
{
    if (GameObjectManager::isCritter(this) || !weapon || weapon->isVehicleMounted())
        return;
    const bool swapped = hasState(STATE_IN_VEHICLE) && vehicleDoor == 0 && !(GameObjectManager::sGom.groups[vehicle->metatype].kind == 5 || vehicle->metatype == 5) && !GameObjectManager::isBoat(vehicle->metatype) && !GameObjectManager::isJetpack(vehicle->metatype);
    glitch::scene::ISceneNode *second = 0;
    glitch::scene::ISceneNode *main = 0;
    if (weapon->getWeaponType() != 1) { main = weapon->model ? weapon->model : weapon->sceneNode.get();
    if (weapon->isDouble()) second = weapon->secondModel ? weapon->secondModel : weapon->unknown_160;
    }
    if (swapped) {
        attachWeaponToHand(otherHandNode, main);
        attachWeaponToHand(handNode, second);
    } else {
        attachWeaponToHand(otherHandNode, second);
        attachWeaponToHand(handNode, main);
    }
    AnimationManager::getInstance()->getCombatAnimList(*this, *weapon);
    unknown_a54 = true;
    weapon->unknown_a8 = 0.0f;
    if (lower)
        aimingTimer = 0;
    if (!animate || isDead() || unknown_778 || isFallenDown || unknown_77d || unknown_77e || (unknown_8fa && busted) || unknown_af2)
        return;
    if (isCovered()) {
        if (aimingTimer) {
            const int animation = getAimAnimation();
            if (AnimationManager::getInstance()->getAnimation(animations, animation) > 0)
                setAnimationSet(1, animation, 1.0f, 125.0f);
        } else {
            moveCovered(0.0f, 0.0f);
        }
        return;
    }
    if (!unknown_554 && !(vehicle && hasState(STATE_IN_VEHICLE) && !isInTurret())) { if (isChangingVehicleState(this)) return;     updateSubAnimation();
    if (!isInFirstMoveState(this) && !hasState(0x200000ULL) && !hasState(0x100000ULL) && !hasState(0x400000ULL))
        setMoveAnimation(0.0f, rotatesClockwise);
    if (aimingTimer)
        lowerWeapon(true);
 }
}
