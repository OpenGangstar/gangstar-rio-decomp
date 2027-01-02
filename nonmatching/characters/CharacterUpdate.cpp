// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::Update: advances everything that a character does in one frame.
//
// Difference: size 4544 as in retail; 8 of 1136 words differ, first at +0xd88 (9 words until round 39). Sections (retail offsets):
//   +0x000..+0xd80  main path, arms, aiming        exact
//   +0xd80..+0xdb4  height above the water         r2 in retail, r3 here (7 words)
//   +0xdb4..+0xfd4  exits, boats, sniping          exact
//   +0xfd4..+0xfec  height test for type 5         r2 in retail, r3 here (1 word; until round 39 a conditional move, 3 words)
//   +0xfec..+0x11c0 states, turning                exact
//
// Character::isAlive() stands in this file because it shares isDeathOver() with Update. It is the function of
// src/game/characters/Character.cpp and matches here too. When Update matches, isAlive() has to move with it.
//
// Round 16:
// - The animation conditions have to go through an inline function (isMainAnimationEnded, isSubAnimationEnded).
//   The second setAnimation() then has a frequency of 3650 instead of 2624, and this alone puts all blocks of
//   +0x710..+0xfd4 into place (425 words before).
// - Height: retail gives the value 0 to type 5 after a failed test and does not skip the common test. Two equal
//   comparisons are merged (4488 bytes), so the condition is written as !(height >= 200). 5 attempts: the forms of
//   the two branches, functions with written-out results, a second test behind the first, and a search of 42 variants.
// Round 17:
// - Turning (2 attempts, solved): the tests behind isDead() need 29 percent, which takes a call at the time of the
//   estimate that is still expanded later. A "used" function with one rare caller stays a call when it grows, and is
//   expanded early when it does not. A plain inline function with two real callers does both: its own copy is saved
//   in the end, so the growth does not count. isAlive() is the second caller.
// - The branch at +0x7c4 (1 attempt, solved): the test for driving is one function, as Character::isDriving().
// - Height (5 attempts): an operand of || as a function, switch, references, values set first and the excluded case
//   give 4488, 4500 or 4528 bytes. With an int result and "limit > height" after a failed "height < limit" the tree
//   passes do not see that both are equal. This gives retail's "bmi +0xdb4" and 4540 bytes; only "mov r2, #0" is
//   missing, because GCC shares the conditional moves of the other branch. A stored first test changes nothing.
// Round 18: 6 attempts on the height test, none better (126 forms). A switch on the test or on the type, helpers with
// "return", written-out results or a variable that an "if" sets, and "!a && !b" with exchanged arms give 4488, 4496, 4500,
// 4528 or 4540 bytes. The same helpers as templates with "extern template" and an int result give this size and 9 words, in
// no better form. The whole test in a function with an int result gives 4540 bytes with "limit > height" behind the
// failed test: everything is retail's but "mov r2, #0" and the register. A test for type 5 in front of a second test for
// all types gives 4488 to 4536 bytes. In all of them the value 0 is known to the tree passes, which then skip the
// common test, or it is not known at all. In retail only the RTL passes can have found it.
// Round 23: 3 attempts on the height test, none better. The result for the other types stored first, then "type 5 and low,
// or stored" (40 forms: 4488 or 4528 bytes); a helper that returns early and repeats the test with exchanged sides (one form:
// 4536 bytes); the second test as the opposite of a helper isAbove() (48 forms: 4488, 4532 or 4548 bytes). In the early return
// form the tree keeps the second comparison, and it is expanded as a value: cse does not fold that from the failed branch,
// so a movpl/movmi pair stays where retail has "mov r2, #0". The cause in the source is not known.
// Round 28 (w14): 5 attempts on the height test, none better; the code is unchanged. All 9 words have this one cause.
// - The tree passes merge two equal comparisons only if their types are equal. An int "height < 200" behind a bool one stays, without
//   a "limit" variable. Types of the two results and five forms (45 variants): 4488, 4500, 4532 or 4540 bytes.
// - In the forms of 4540 bytes only "mov r2, #0", its branch and the register are missing. The first RTL pass sees that the second compare
//   repeats the first, but after a failed "lt" it knows only "unge", so the value of "lt" is not folded to 0.
// - Probes, no proposals for the source: the type read a second time through a cast pointer (4 forms: 4488 bytes, or 4540 with the
//   second half in an inline helper, where the second read and test stay); __builtin_isless() for the second value (4556 bytes: it needs
//   fcmps and a compare of its own); "(type != 5) & low" as the second half (4488 bytes).
// - r2 instead of r3 suggests that the vehicle in r3 is still needed while the flag is set. This is not proved.
// Round 36 (w01): 6 attempts on the height test (5 single forms and one search of 48 variants), none better; the code is unchanged.
// - How an RTL pass can know the 0: the branch for type 5 tests a bool and copies an int made from it ("value = low; if (low) ...;
//   isSunk = value"). vrp2 folds the copy if "value" has no other use, because sink then moves it behind the branch. With a use on both
//   sides of the branch the copy reaches RTL. cse1 learns from the failed test that it is 0 (not through the flags of fcmpes).
//   cse1 writes this 0 only into a note (REG_EQUAL) of the copy.
// - gcse1 then skips the common test as well (4488 bytes), since its jump bypass follows a constant into a block that holds only a compare
//   and a jump. It gives up if another instruction stands in front of the compare. A conversion in the common test, (unsigned char)isSunk,
//   does that, and combine removes the conversion later. The common test and the branch back to it then stay as in retail (4556 bytes).
// - Open there: cse1 knows the 0 but keeps the copy of the register, and the test on the way in from type 5 is not folded. Types of the
//   flag, the copy and the test (48 variants): 4488, 4500, 4548 or 4564 bytes.
// - So the source probably has an int or char that becomes a truth value only in the common test. This is not proved.
// Round 37 (w01): 6 attempts on the base of round 36 (5 single forms and one search of 49 variants), none adopted; the code is unchanged.
// - Why "mov r2, #0" is missing there: for cse1 and cse2 a register costs nothing, so they write a known 0 as a copy of any register that
//   they know to be 0. The tested flag is such a register. The copy then shares its register and disappears. The mode of the copy and a
//   conversion in it, (unsigned char) or (signed char), change nothing.
// - The second test disappears if the two ways are separated in the condition: "(low && isSunk) || (!low && (unsigned char)isSunk)", with
//   isSunk set in both arms from the int copy of low. Then only the 0 and the register are wrong at this place, but the cold blocks
//   from +0x1148 on change their order (4548 bytes, 43 differing lines of the listing).
// - The flag inverted (value == 0 behind a failed "above"): vrp1 makes "value ^ 1" of it, which cse1 does not fold (4552 bytes).
// - The type test stored as a flag ("other = type != 5", an int copy of it as the result for type 5): gcse1 takes a register that failed a
//   test as 0 in the later blocks and does write "isSunk = 0" in the right place. cse2 then replaces the 0 by the register of the flag again.
//   The flag also stays in the code (subs, movne). 4548 bytes, 35 lines. An arm that gives the constant 0 in the source lets PRE move the
//   conversion out of the common test, and the bypass is back (4488 bytes).
// - So in retail no register was known to be 0 when cse2 ran: the type was probably compared directly with 5, and the 0 came from something
//   that only the RTL passes know to follow from type == 5. No form for that is known.
// Round 40 (w01): 6 attempts on the height test (4 single forms, searches of 36 and 12 variants). Two of the three causes are solved,
// and all instructions now have retail's shape and order. Only the register of the type and of the flag is wrong.
// - "mov r2, #0", solved: init-regs, which runs after cse2, gives 0 to a register that is used without a value. So in retail the flag has
//   no value for type 5 after a failed test. A helper that ends without a return there gives 4540 bytes, because the value without a
//   definition belongs to the same variable as the result and needs no copy. A local of a helper is set to 0 by the inliner (4488
//   bytes). A second local of Update, "low", gives the instruction. "low" is fitted: retail's real variable is not known.
// - The branch to it, solved: ce3 makes a conditional move of a block that ends with a jump, but not of one that falls into the next
//   block (find_if_case_1). So the arm for type 5 stands directly in front of the common test, and the source tests "type != 5" first.
// - r2, open: the vehicle in r3 has to be needed until the flag is tested. Nine ways to read the type and four to read the height change
//   nothing. Probe, no proposal for the source: applyDamage() in both arms of a test of the vehicle (metatype or doorCount). GCC merges
//   the arms after the allocation and removes the test and its load, and all eight registers are right. But then the arguments of the
//   call have another order and the cold blocks from +0x1148 on move (24 words). So retail probably had such a use of the vehicle that
//   disappears after the allocation. Which one is not known.
// Round 41 (w01): 6 attempts, none adopted; the code is unchanged. The same 8 words are open, all of them r2 in retail and r3 here.
// - One flag that type 5 forgets to set, without "low" (type 5 second or first, the flag outside of the test of unknown_4f4, an int flag):
//   4540 bytes, without "mov r2, #0". The empty value and the result are one variable and get one register, so there is no copy for
//   init-regs to fill. A late helper without a return on that path (16 variants) gives 4540 bytes, or 4544 with other code. Its flag
//   counts as live from the start of the function and gets r7. So in retail the empty value belongs to another variable than the flag.
// - The vehicle in r3 cannot be kept by a use behind a call, because r3 does not survive calls. On the way to applyDamage() and on the way to
//   isInTurret() nothing else stands in front of the call, and retail loads the vehicle anew behind applyDamage(). So the use stands between
//   the test of the flag and the next call, and it is gone after the allocation.
// - Probes, no proposals for the source: the whole block of the damage in both arms of a test of the vehicle (doorCount or metatype). Then
//   all registers and the order of the arguments are right, and one block is in the wrong place: isCurrentPlayer() of +0x1170 stands at
//   +0x1148 (19 words). It has the frequency 105 and must have less than 68. Here it has 61, because the block behind the flag starts with
//   a call when GCC estimates it (29 percent); with the test in front of the call it is 50 percent. With only applyDamage(), or that and
//   getSpeed(), in both arms the arguments or the speed comparison differ as well (24 and 20 words).
// - So the test would have to be a function that is expanded after the estimates. Two small ones are expanded before them or leave code
//   behind (4552 bytes). An artificial one stayed a call; then the cold blocks are in retail's order. With
//   hot-bb-frequency-fraction=2000 other calls are expanded too (4688 bytes without the test). No form was exact, so this is not proved.
// - gangstar-mv-decomp has no such height test in Character::Update.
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
            bool low; // Fitted: it never gets a value. See round 40.
            if (vehicle->info->type != 5) {
                isSunk = height < 200.0f;
            } else {
                if (height < 200.0f)
                    isSunk = true;
                else
                    isSunk = low;
            }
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
