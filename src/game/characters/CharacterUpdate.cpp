// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=3000
//
// The last parameter is a fitted stand-in and only the matching bytes support it. The tested values from 2400 to 100000 give the
// same code; 2300 and less leave the call of isMotorbike() (estimated frequency 0.042 of the function) in place.
//
// Character::isAlive() stands here because it shares isDeathOver() with Update(): with two callers GCC estimates the branches
// behind the call before it expands it. Without isAlive() in this file 87 words of Update() differ.

// Retail calls AnimationManager::getInstance() here.
#define SINGLETONS_OUT_OF_LINE
#include "CharacterInternal.h"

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

// Name inferred.
inline bool isDeathOver(const Character *character)
{
    return character->hasState(Character::STATE_DEAD) && !character->hasState(Character::STATE_DYING)
        && !character->isInSnipingHUD();
}

bool Character::isAlive() const
{
    return LevelObject::isAlive() && !isDeathOver(this);
}

// Name inferred.
inline bool isAtTheWheel(const Character *character)
{
    return character->hasState(Character::STATE_IN_VEHICLE) && character->hasState(Character::STATE_DRIVING);
}

// Name inferred. "used" is a stand-in for the other callers in retail's file: GCC expands this only after it has estimated the
// branches. CharacterCollisionWithVehicle.cpp has the same helper.
__attribute__((used)) inline bool isMotorbike(const LevelObject *object)
{
    bool result = GameObjectManager::sGom.groups[object->metatype].kind == 5;
    if (!result)
        result = object->metatype == 5;
    return result;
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
            // Fitted: "low" never gets a value. Retail proves that there is one: it sets the register of the flag to 0 for type 5 after
            // a failed test and still tests the flag, as GCC does for a register that is used without a value. One flag that type 5
            // forgets to set gives other code. Where the value comes from in the original source is unknown.
            bool low;
            if (vehicle->info->type != 5) {
                isSunk = height < 200.0f;
            } else {
                if (height < 200.0f)
                    isSunk = true;
                else
                    isSunk = low;
            }
            if (isSunk) {
                // Fitted: GCC merges these equal arms and removes both comparisons of isMotorbike(), so the condition itself cannot be
                // known. That there was one on the vehicle follows from the register that the flag gets (r2, not r3). The test of
                // unknown_908 above has equal arms as well, which retail shows because that test holds a call.
                if (isMotorbike(vehicle)) {
                    applyDamage(1, 7, 0, -1);
                    if (vehicle->getSpeed() <= 1.0f && (vehicle->unknown_188[32] || !isCurrentPlayer())) {
                        triggerExitVehicle(false, false);
                        unknown_620 = true;
                    }
                } else {
                    applyDamage(1, 7, 0, -1);
                    if (vehicle->getSpeed() <= 1.0f && (vehicle->unknown_188[32] || !isCurrentPlayer())) {
                        triggerExitVehicle(false, false);
                        unknown_620 = true;
                    }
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
            aim(angle * 57.295776f, GetFront().crossProduct(direction).Z);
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
    if (!isAtTheWheel(this))
        physicAttributes->Update(elapsed, getBoundingBox());
    if (unknown_610 != 2.0f && !hasState(STATE_EXITING_VEHICLE))
        vehiclePitch = unknown_610;
    if (gEnableAi) {
        aiController->update(elapsed);
        unknown_900 = false;
    }
    if (isAtTheWheel(this))
        unknown_76c = 0;
    if (isMainAnimationEnded() && nextMainAnimation.clip.fallback >= 0)
        setAnimation(nextMainAnimation.clip.action, nextMainAnimation.clip.speed, nextMainAnimation.clip.blend, onAnimationEnd, false);
    if (isSubAnimationEnded() && nextSubAnimation.clip.fallback >= 0) {
        setAnimation(nextSubAnimation.clip.action, nextSubAnimation.clip.speed, nextSubAnimation.clip.blend, onAnimationEnd, false);
        if (nextSubAnimation.clip.action == 89)
            updateSubAnimation();
    }
    if (isTurning && !isDead() && !isDeathOver(this)) {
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
