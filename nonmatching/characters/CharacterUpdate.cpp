// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::Update: advances everything that a character does in one frame.
//
// Difference: size 4544 as in retail; 51 words without relocations differ,
// first at +0x598. Sections (retail offsets):
//   +0x000..+0xd80  main path, arms, aiming        exact but branch targets
//   +0xd80..+0xdb4  height above the water         r2 in retail, r3 here
//   +0xdb4..+0xfd4  exits, boats, sniping          exact but branch targets
//   +0xfd4..+0xfec  height test for type 5         branch in retail, conditional move here
//   +0xfec..+0x1080 states                         exact
//   +0x1080..+0x116c turning, states               same code, two blocks in another place
//   +0x116c..+0x11c0 states                        exact
//
// Round 16:
// - The animation conditions have to go through an inline function (isMainAnimationEnded, isSubAnimationEnded).
//   The second setAnimation() then has a frequency of 3650 instead of 2624, and this alone puts all blocks of
//   +0x710..+0xfd4 into place (425 words before).
// - Turning: the tests behind isDead() need 29 percent of its frequency, here they have 39. All blocks fit with 29
//   to 33. canTurn() written as !isDead() && !isDeathOver() gives 29, but then isDeathOver() stays a call, because it is
//   expanded late at less than a tenth of the entry frequency. 4 attempts: nested conditions, the condition of
//   NPCUpdate.cpp as one function, the whole body in a function, two functions inside each other.
// - Height: retail gives the value 0 to type 5 after a failed test and does not skip the common test. Two equal
//   comparisons are merged (4488 bytes), so the condition is written as !(height >= 200). 5 attempts: the forms of
//   the two branches, functions with written-out results, a second test behind the first, and a search of 42 variants.
#include "../../src/game/characters/CharacterInternal.h"

namespace glitch {
namespace core {
template <typename T>
class aabbox3d {
public:
    aabbox3d(const BoundingBox &box) : MinEdge(box.min), MaxEdge(box.max) {} // Converts the box type of Character.h.
    aabbox3d(const aabbox3d &other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}
}

extern bool gEnableAi;

// Names inferred. "used" keeps both functions out of the early expansion, which decides the order of the blocks.
__attribute__((used)) inline bool isDeathOver(const Character *character)
{
    return character->hasState(Character::STATE_DEAD) && !character->hasState(Character::STATE_DYING)
        && !character->isInSnipingHUD();
}

__attribute__((used)) inline bool canTurn(const Character *character)
{
    if (character->isDead())
        return false;
    return !isDeathOver(character);
}

void Character::Update(int elapsed)
{
    if (unknown_b08 > 0) {
        unknown_b08 -= elapsed;
        if (unknown_b08 <= 0)
            health = -1;
    }
    updateParticles();
    if (health <= 0 && !hasState(STATE_DEAD) && !hasState(STATE_DYING)
        && ((mainAnimation.clip.action != 70 && mainAnimation.clip.action != 71) || mainAnimation.clip.unknown_02
            || bloodExplosionParticles.system || miniBloodExplosionParticles.system))
        aiController->setBehavior(BehaviorManager::DIE);
    if (!unknown_554 && isCovered())
        setCoverState(false);
    if (isInDeepWater()) {
        if (isFallenDown || unknown_77d || unknown_77e) {
            unknown_778 = 8;
            isFallenDown = false;
            unknown_77d = false;
            unknown_77e = false;
            resetAnimationToMonitor();
        }
    }
    if (unknown_77e && !unknown_77f) {
        unknown_90c += elapsed;
        unknown_908 += elapsed;
        if ((unsigned int)unknown_90c >= 2000)
            unknown_af1 = true;
        if ((unsigned int)unknown_908 >= (isCurrentPlayer() ? 2000u : 2000u)) {
            unknown_908 = 0;
            unknown_90c = 0;
            unknown_77f = true;
        }
    }
    fireUpdate();
    if (isInAVehicle()) {
        if (!vehicle->turretWeapon && getWeapon()) {
            if (aimingTimer || isInTurret())
                getWeapon()->show();
            else
                getWeapon()->hide();
        }
        if (vehicle->unknown_4f4) {
            const float height = vehicle->GetPosition().Z;
            bool isSunk;
            if (vehicle->info->type == 5)
                isSunk = !(height >= 200.0f);
            else
                isSunk = height < 200.0f;
            if (isSunk) {
                applyDamage(1, 7, 0, -1);
                if (vehicle->getSpeed() <= 1.0f && (vehicle->unknown_188[32] || !isCurrentPlayer())) {
                    triggerExitVehicle(false, false);
                    unknown_620 = true;
                }
            }
        }
        if (!isInTurret() && !unknown_9b4 && !unknown_9b3 && aimingTimer && isCombatTimerExpired()) {
            if (hasState(STATE_IN_VEHICLE) && !vehicleDoor)
                setAnimation(177, 1.0f, 125, onAnimationEnd, false);
            else
                setAnimation(199, 1.0f, 125, onAnimationEnd, false);
            aimingTimer = 0;
        }
    }
    if (Weapon *weapon = getWeapon()) {
        weapon->update(elapsed);
        if (weapon->getWeaponType() == 32 && weapon->clip == 1)
            shoot(weapon);
    }
    if (unknown_92c > 0)
        unknown_92c -= elapsed;
    if (isInAVehicle()) {
        if (getWeapon() && WeaponManager::getInstance()->isWeaponUsable(*this, getWeapon())
            && (mainAnimation.clip.id == AnimationManager::getInstance()->getAnimation(animations, 178)
                || mainAnimation.clip.id == AnimationManager::getInstance()->getAnimation(animations, 205))) {
            Vector3 direction;
            if (target)
                direction = difference(target->GetPosition(), GetPosition()).normalize();
            else
                direction = CameraManager::getInstance()->camera->getDirection();
            const float angle = acosf(direction.dotProduct(GetFront()));
            aim(angle * 57.29578f, GetFront().crossProduct(direction).Z);
        }
        if (GameObjectManager::isBoat(vehicle->metatype)) {
            const float front = vehicle->getWheel(0)->height;
            const float back = vehicle->getWheel(1)->height;
            if (front > -250.0f || back > -250.0f)
                stateFlags |= 0x40ULL;
            else
                stateFlags &= ~0x40ULL;
        }
    }
    filterSpeed(elapsed);
    if (unknown_a07) {
        if (isCurrentPlayer() && readyToShoot && getWeapon()->hasSpecialHUD()) {
            if (unknown_554 && !getProperty(13))
                lastShotTime = Application::getTime() + 300;
            if (target) {
                setTurnTowardPoint(target->GetPosition());
                aim(0.0f, 0.0f);
            } else {
                setTurnTowardPoint(unknown_9f4);
            }
            Application::s_application->controls->enterSniping(true);
            unknown_a07 = false;
        } else if (isReadyToShoot() && !isHurdling) {
            if (unknown_554 && !getProperty(13))
                lastShotTime = Application::getTime() + 300;
            shoot(getWeapon());
        }
        if (!unknown_a07 && !unknown_aac && !unknown_aad)
            stopShooting();
    }
    LevelObject::Update(elapsed);
    if (!hasState(STATE_IN_VEHICLE) || !hasState(STATE_DRIVING))
        physicAttributes->Update(elapsed, getBoundingBox());
    if (unknown_610 != 2.0f && !hasState(STATE_EXITING_VEHICLE))
        vehiclePitch = unknown_610;
    if (gEnableAi) {
        aiController->update(elapsed);
        unknown_900 = false;
    }
    if (hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING))
        unknown_76c = 0;
    if (isMainAnimationEnded() && nextMainAnimation.clip.fallback >= 0)
        setAnimation(nextMainAnimation.clip.action, nextMainAnimation.clip.speed, nextMainAnimation.clip.blend, onAnimationEnd, false);
    if (isSubAnimationEnded() && nextSubAnimation.clip.fallback >= 0) {
        setAnimation(nextSubAnimation.clip.action, nextSubAnimation.clip.speed, nextSubAnimation.clip.blend, onAnimationEnd, false);
        if (nextSubAnimation.clip.action == 89)
            updateSubAnimation();
    }
    if (isTurning && canTurn(this)) {
        if (isInAVehicle()) {
            resetTurning(false);
        } else if (turnToward(turnDirection, turnIntensity)) {
            setAnimation(79, 1.0f, 125, onAnimationEnd, false);
            resetTurning(false);
        }
    }
    if (!unknown_66a && blastZVelocity <= 0.0f)
        blastVelocity.y = blastVelocity.x = 0.0f;
    if (unknown_778 && !isCurrentMainAnimation(69) && !isCurrentMainAnimation(109) && !isCurrentMainAnimation(110)
        && !isCurrentMainAnimation(100) && !isCurrentMainAnimation(105) && !isCurrentMainAnimation(104)
        && !isCurrentMainAnimation(102) && !isCurrentMainAnimation(103) && !isCurrentMainAnimation(101)
        && !isCurrentMainAnimation(181)) {
        unknown_778 = 0;
        unknown_6bc = 0.0f;
    }
    if (unknown_555 && unknown_554 && isCovered()) {
        updateCoverFacing();
        unknown_555 = false;
    }
    updateVisibility();
    if (firstRandomAnimation != -1)
        updateRandomAnimations();
    if (isCurrentPlayer() || !hasState(STATE_HIDDEN))
        updateAnimation(elapsed);
    updatePhysic(elapsed);
    if (!isHurdling && !isClimbing && !isFallenDown && !unknown_77e && !unknown_77d && (!isInAVehicle() || isInTurret())) {
        if (hasTurnTowardPoint) {
            Vector3 direction = rotatesClockwise
                ? difference(turnTowardPoint, GetPosition())
                : difference(GetPosition(), turnTowardPoint);
            direction.Z = 0.0f;
            glitch::core::quaternion rotation;
            rotation.rotationFromTo(Vector3(0.0f, -1.0f, 0.0f), direction);
            rotation.normalize();
            getSceneNode()->setRotation(rotation);
            getSceneNode()->updateAbsolutePosition(false);
        }
        updateAim();
        if (hasTurnTowardPoint)
            hasTurnTowardPoint = false;
    }
    if (debugCover && isCovered()) {
        canMoveInCover(true);
        canMoveInCover(false);
    }
    sprint.Update(isSprinting, this);
    if (hasCustomMass) {
        updateMass();
        hasCustomMass = false;
    }
    const float scale = getSceneNode()->getScale().getLengthSQ();
    if (scale < 2.9f || scale > 3.1f) {
        getSceneNode()->setScale(Vector3(1.0f, 1.0f, 1.0f));
        getSceneNode()->setRotation(glitch::core::quaternion());
    }
    debug();
}
