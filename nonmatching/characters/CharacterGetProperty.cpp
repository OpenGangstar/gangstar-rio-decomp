// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::getProperty: the property numbers that the AI scripts read.
//
// Difference: size 9268 as in retail, 269 of 2317 words, first at +0x3b8 (since round 18; the text below
// describes the version without the six callers, 9272 bytes).
//   Jump table, range check and return     exact
//   Main blocks of all 146 cases           exact, in retail order
//   Out-of-line blocks of the cases        same code, about 12 of 50 at other
//                                          positions
//   Case 115, the isCop part               "lsl, sub, add" for the retail "mla"
//
// The last two have one cause: GCC estimates how often each block runs after
// its early inlining pass, which takes a function only when all its callers in
// the file together do not grow. Retail inlined isCop later, because
// Character.cpp was one file with many callers. With six more callers of isCop
// in this file the size is exact (9268), the "mla" appears, and only the order
// of the out-of-line blocks with equal frequencies differs.
//
// Round 8 proves this with real functions: together with the seven matching
// functions of Character that call isCop (onCombat, setScared, isAggressive,
// getTargetLastKnowPosition, hasTargetLastKnowPosition, meleeAttack, canDetect)
// the size is 9268 and 269 of 2317 words differ, first at +0x3b8. A "used" helper
// around isCop does not replace them: GCC keeps the rare calls (9172 bytes).
// Attempts in round 8: 5.
//
// Sections of that version (464 bytes each; words that differ, without relocations):
//   +0x0000 jump table, first cases           exact
//   +0x01d0                                   exact
//   +0x03a0, +0x0570                          exact but for 3 branch targets
//   +0x0740, +0x0910                          exact
//   +0x0ae0, +0x0cb0, +0x0e80                 exact but for 12 branch targets
//   +0x1050 sweet spot ranges                 2 branch targets, s13 for s14 (2)
//   +0x1220                                   exact
//   +0x13f0, +0x15c0, +0x1790                 exact but for 10 branch targets
//   +0x1960                                   1 branch target, 3 pool offsets
//   +0x1b30 end of the main blocks            8 branch targets, 1 pool offset, 3
//   +0x1d00 out-of-line blocks                98, same blocks in another order
//   +0x1ed0, +0x20a0 out-of-line blocks       21, same blocks in another order
//   +0x2270 out-of-line blocks                87, same blocks in another order
//
// Round 9: each displaced block is a tie between equal keys in the heap of the block reordering pass
// (-fdump-rtl-bbro), so its place follows from the order of insertion. A simulation of that heap, in
// which one or two cases or groups of similar cases change their keys, never gives the retail order; the
// best result leaves 6 wrong pairs. One attempt on the source: "used" helpers around isCop, 269 words
// or another size.
// Round 12: the instruction too many is the multiplication by 56 in isCop, case 115 (retail +0x2400): "mla"
// in retail, "lsl" and "sub" in front of the "add" here. One search on case 115 (33 forms of the driver test,
// the nesting and helpers), none better. None of -fno-unit-at-a-time, -fno-toplevel-reorder and
// -fno-early-inlining helps.
// Round 13: 3 attempts, on the version with the seven real callers (9268 bytes, "mla" present). It has all 49
// out-of-line blocks with retail's contents; 11 of them stand at other places among blocks of equal frequency.
// The whole Character file as one unit gives the same order, so the neighbours are not the cause. 64 other forms
// of single cases and of isInAVehicle, hasState, isHuman and getDriver change the code or keep that order; the
// order of the cases in the source has almost no effect. In a replay of the heap no single change of one block's
// frequency, and no pair of changes that was tried, gives retail's order.
// State with the seven callers (round 14, no attempt): the source of onCombat, setScared,
// getTargetLastKnowPosition, meleeAttack, isAggressive, hasTargetLastKnowPosition and canDetect stands in this
// order before getProperty. The size is 9268. These out-of-line blocks are misplaced (case/number of the branch
// that leads there, address in retail, address here); the others only move with them:
//   159/1 1ce4 1cfc   76/1 1d14 1d2c   37/1 1e88 1ce4   retail has 159, 76, 37; here 37, 159, 76
//   25/3  1f3c 1f4c   24/3 1f4c 1f3c                     exchanged
//   31/1  2078 2088   127/1 2080 2078  155/3 2098 2080   31, 127, 93, 30, 155; here 127, 155, 31, 93, 30
//   116/1 20b0 20d4   114/1 20d4 20b0                    exchanged
//   113/3 2244 224c   116/3 224c 2244                    exchanged
//   23/3  225c 22ac   15/3  2270 225c                    exchanged
//   17/2  22c0 234c   35/4  2348 22c0                    exchanged
//   113/2 23b0 23ec   116/2 23c4 2414  114/2 23d8 2400  115/4 23ec 23b0
//                     retail has 113, 116, 114, 115; here 115, 113, 114, 116
// Round 15: without the literal pools retail has 2,293 instructions and this draft 2,294, so the four bytes are an
// instruction and no padding; the version with the seven callers has 2,293. 3 attempts on the out-of-line blocks of
// that version (36, 36 and 44 forms): a bool with two separate tests in place of else, the inverted bool, a value
// set first, and conditional expressions, for 31 cases. Either the code changes or the order stays. The inverted
// test in case 11 lowers the number of wrong pairs from 16 to 14, but it changes the main blocks (929 words).
// Round 16: 2 attempts (19 forms of case 70, and written-out results at each of the 29 tests of isInAVehicle, isHuman and
// hasState), on the version with the seven callers. All 230 traces are paired with retail's by walking both flow graphs
// from the jump table, and the replay of the heap is exact. 46 pairs of the 53 out-of-line traces are in the wrong
// order. One factor on all frequencies leaves 41, one changed frequency 37 (the second half of the flag test in case
// 70, 25 in place of 10), two 33, and one trace more or less 39. So several causes add up. Of the 29 tests only those
// of cases 36, 64, 70 and 151 react to written-out results; case 70 then has 263 words with relocations in place of
// 275, but 50 wrong pairs.
// Round 17: the instruction too many is explained. GCC expands a block below a thousandth of the highest possible
// frequency (10 of 10000) for size, and only then multiplies by 56 with "mov, mla". The block of isCop in case 115 has 12
// here and 7 in the version with the seven callers: 24 for isHostile(), times 50 percent here, times 29 percent when
// isCop is still a call at the time of the estimate. 1 attempt on the source (8 forms of case 115 with nested
// tests, returns, a flag and a variable for the driver): all change the main block (9240 to 9264 bytes). So isCop needs
// its other callers in the same file, and only the order of the out-of-line blocks is open.
// Round 18: 3 attempts. The six functions in front of getProperty are copies of matching functions of src/game/characters
// and match here too. They are real callers of isCop: with six of the seven known callers GCC no longer takes isCop
// early, with five it still does (14 combinations). The size is now 9268, with 269 of 2317 words and only the order of
// the out-of-line blocks open. When getProperty matches, these six have to leave their files.
// No gain: isInAVehicle(), hasState() and isHuman() as templates with an "extern template" declaration (13 forms; the
// first then stays a call, 8804 to 9040 bytes, the others change nothing), and one shared function for the equal
// conditions of cases 30/31, 93/127, 132/133 and 24/25 (10 forms, 269 words or another size).
// Round 19: 6 attempts on the out-of-line blocks, no gain; decompiled in Ghidra. Comparing places in the code (and not
// the order in which the heap gives the blocks, as rounds 9 to 16 did, which adds 28 pairs that are right) leaves only 18
// pairs of the 53 traces in the wrong order. The replay is exact. With that target one changed frequency leaves 10 pairs,
// two leave 8, four (by a beam search) 3; one factor on all frequencies leaves 11, a trace split in two 18. One more
// trace of frequency 39 with the first block of case 155 at 50 in place of 68 leaves 5. None gives retail's order.
// Forms tried: 1. isCop with two returns, a flag, a conditional expression and others (10; two returns give 9272 bytes);
// 2. all cases or groups of cases with "return" in place of value and break (7; all cases together: no change);
// 3. one returning case at a time (46); 4. case 13 with one other, and all cases with several results but one (33);
// 5. "return false" and "return true" only, or only the other results (45); 6. the 15 numbers without a result as cases
// of their own, a default, and the cases in numerical or reverse order (26). Mixed returns keep the size of 9268 and, if
// case 13 is among them, all main blocks, but leave 36 or more wrong pairs.
#define VECTOR_DIFFERENCE_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"
extern "C" char *strstr(const char *text, const char *part);

void Character::onCombat()
{
    getWeapon();
    if (!target)
        return;
    const unsigned int now = Application::s_application->device->timer->getTime();
    if (now < attackedShoutTimer + 10000)
        return;
    if (GameObjectManager::isCop(target->metatype))
        shout(38);
    else if (GameObjectManager::isCritter(target))
        shout(39);
    else if (target->isHuman())
        shout(12);
    attackedShoutTimer = now;
}

void Character::setScared(LevelObject *)
{
    if (!isHuman())
        return;
    if (GameObjectManager::isCop(metatype))
        s_shooter->isCurrentPlayer(); // The result is not used.
    else if (!isAggressive())
        isFleeing = true;
}

Vector3 Character::getTargetLastKnowPosition() const
{
    if (knowsTargetLastPosition || !GameObjectManager::isCop(metatype) || !s_hasCopsTargetLastKnowPosition)
        return targetLastKnownPosition;
    return s_copsTargetLastKnowPosition;
}

void Character::meleeAttack()
{
    if (kickState == 2)
        return;
    if (isCovered() || (isCurrentPlayer() && Application::s_application->controls->isLocked())) {
        meleeReset();
        return;
    }
    const unsigned int now = currentTime();
    const int elapsed = now - attackTimer;
    if (!isCurrentPlayer()) {
        const int roll = lrand48() % 100;
        int chance;
        if (GameObjectManager::isCop(metatype))
            chance = kickState > 0 ? 16 : 4;
        else
            chance = kickState > 0 ? 8 : 2;
        bool attacks = false;
        if (chance > roll)
            attacks = elapsed <= 300;
        if (!attacks && elapsed < 1000)
            return;
    }
    if (kickState == 0 || kickState == 1) {
        if (target && !target->isHuman())
            isMeleeing = false;
        else
            isMeleeing = elapsed <= 300;
    }
    attackTimer = now;
    if (kicksLeft <= 0)
        ++kicksLeft;
    onCombat();
}

bool Character::isAggressive() const
{
    if (unknown_66d)
        return true;
    if (GameObjectManager::isCop(metatype))
        return true;
    return hasState(STATE_IN_VEHICLE) && vehicleDoor == 0 && path && unknown_920 == 1;
}

bool Character::hasTargetLastKnowPosition() const
{
    if (!knowsTargetLastPosition && GameObjectManager::isCop(metatype))
        return s_hasCopsTargetLastKnowPosition;
    return knowsTargetLastPosition;
}

int Character::getProperty(int property) const
{
    int value;
    switch (property) {
    case 130:
        if (!hasTargetLastKnowPosition())
            value = true;
        else
            value = GetPosition().getDistanceFromSQ(getTargetLastKnowPosition()) < 10000.0f;
        break;
    case 76:
        value = physicAttributes->ground->unknown_5c
            && (physicAttributes->ground->unknown_60 - GetPosition()).getLength() - vehicle->unknown_328 * 0.5f < 3000.0f
            && vehicle->GetFront().dotProduct(physicAttributes->ground->unknown_60 - GetPosition()) > 0.0f
            && (driveDestination - GetPosition()).dotProduct(physicAttributes->ground->unknown_60 - GetPosition()) > 0.0f;
        break;
    case 0:
        value = unknown_8c4;
        break;
    case 1:
        value = unknown_8c8;
        break;
    case 3:
        value = unknown_92c;
        break;
    case 5:
        value = isAttacked;
        break;
    case 6:
        value = unknown_6f0 != 0;
        break;
    case 7:
        value = isFleeing;
        break;
    case 9:
        value = getVehicle() && GameObjectManager::isBoat(getVehicle()->metatype);
        break;
    case 10:
        value = !getWeapon() || getWeapon()->getWeaponType() == 1;
        break;
    case 11:
        value = !getWeapon()->isMelee() && (isCurrentPlayer() || unknown_a54);
        break;
    case 12: {
        if (unknown_8e3) {
            value = getWeapon()->getWeaponType() == 5 && getWeapon()->IsVisible();
        } else if (getWeapon()->getWeaponType() == 1) {
            const Weapon *weapon = WeaponManager::getInstance()->getWeaponInList(lastUsedWeapon, *weaponInfos);
            if (lastUsedWeapon != 1 && weapon->isMelee())
                value = false;
            else if (unknown_8e2)
                value = !weapon->isUseableInMelee();
            else
                value = true;
        } else {
            value = (getWeapon()->isMelee() || (unknown_8e2 && getWeapon()->isUseableInMelee())) && getWeapon()->IsVisible();
        }
        break;
    }
    case 13:
        if (getWeapon()) {
            if (getWeapon()->isGun())
                value = getWeapon()->clip <= 0;
            else if (getWeapon()->isProjectile())
                value = getWeapon()->projectileCount == 0;
            else
                value = false;
        } else {
            value = false;
        }
        break;
    case 14:
        value = getWeapon()->hasAmmo(weaponInfos);
        break;
    case 15: {
        bool ready = false;
        if (getWeapon() && !getWeapon()->isMelee()) {
            if (getWeapon()->isGun())
                ready = canBurst();
            else if (getWeapon()->isProjectile())
                ready = getWeapon()->isReady(unknown_a28 * 0.25f);
        }
        value = ready;
        break;
    }
    case 16:
        value = isCurrentPlayer() || !unknown_9b5;
        break;
    case 17: {
        if (target) {
            const float distance = GetPosition().getDistanceFromSQ(target->GetPosition());
            if (meleeRange > 0)
                value = distance < meleeRange * meleeRange;
            else
                value = distance < getMinSweetSpotWeaponRange(0) * getMinSweetSpotWeaponRange(0) && !unknown_900;
        } else {
            value = false;
        }
        break;
    }
    case 18: {
        if (target) {
            const float distance = GetPosition().getDistanceFromSQ(target->GetPosition());
            value = distance > getMaxSweetSpotWeaponRange(0) * getMaxSweetSpotWeaponRange(0) && !unknown_900;
        } else {
            value = false;
        }
        break;
    }
    case 19:
        value = isCurrentPlayer() || unknown_6de;
        break;
    case 21:
        if (followTarget && followTarget->isHuman())
            value = static_cast<Character *>(followTarget)->isInAVehicle();
        else
            value = false;
        break;
    case 28:
        value = static_cast<Character *>(followTarget)->hasState(0x100000ULL) || static_cast<Character *>(followTarget)->hasState(0x400000ULL);
        break;
    case 30: {
        const Character *occupant = static_cast<Vehicle *>(aiVehicle)->getSeatOccupant(
            static_cast<Vehicle *>(aiVehicle)->getSeatDoor(assignedVehicleDoor));
        value = !occupant || !occupant->unknown_622
            || FactionsManager::getInstance()->isFriendly(faction, occupant->faction);
        break;
    }
    case 31: {
        const Character *occupant = static_cast<Vehicle *>(aiVehicle)->getSeatOccupant(
            static_cast<Vehicle *>(aiVehicle)->getSeatDoor(static_cast<Vehicle *>(aiVehicle)->getDoorCloseIndex(vehicleDoor)));
        value = !occupant || !occupant->unknown_622
            || FactionsManager::getInstance()->isFriendly(faction, occupant->faction);
        break;
    }
    case 33:
        value = GetPosition().getDistanceFromSQ(target->GetPosition()) <= 2250000.0f;
        break;
    case 35: {
        const Character *character = static_cast<Character *>(target);
        if (character && character->isHuman()) {
            if (character->isInAVehicle()) {
                value = character->getVehicle()->getSpeed() <= 1.0f;
            } else {
                const Vector3 difference = GetPosition() - character->GetPosition();
                value = !(difference.dotProduct(character->getLinearVelocity()) < 0.0f
                    && character->getSpeed() - getSpeed() > 5.0f);
            }
        } else {
            value = false;
        }
        break;
    }
    case 36:
        value = target && target->isHuman() && static_cast<Character *>(target)->isInDeepWater();
        break;
    case 37:
        value = hasState(STATE_IN_VEHICLE) && vehicleDoor == 0;
        break;
    case 38:
        value = isInAVehicle();
        break;
    case 39:
        value = hasState(STATE_40000000);
        break;
    case 41:
        value = enterVehicleInstantly || (vehicleFlags & 0x102);
        break;
    case 42:
        value = isMeleeFlinching;
        break;
    case 43:
        value = knockedOut;
        break;
    case 44:
        value = isFallenDown;
        break;
    case 45:
        value = unknown_77d;
        break;
    case 46:
        value = unknown_77e;
        break;
    case 47:
        value = unknown_77f;
        break;
    case 48:
        value = target && (GameObjectManager::isCritter(target) || (target->isHuman() && static_cast<Character *>(target)->unknown_77e));
        break;
    case 49:
        value = target && target->isHuman() && static_cast<Character *>(target)->isFallenDown;
        break;
    case 50:
        value = target && GameObjectManager::isCritter(target) && static_cast<Character *>(target)->unknown_77d;
        break;
    case 51:
        value = isOnFire;
        break;
    case 52:
        value = isAtWaterLevel();
        break;
    case 53:
        value = isInDeepWater();
        break;
    case 54:
        value = hasState(STATE_IDLE);
        break;
    case 55:
        value = isHurdling;
        break;
    case 56:
        value = climbKind != 0;
        break;
    case 57:
        value = unknown_625;
        break;
    case 59:
        value = isLockedToTarget();
        break;
    case 60:
        value = unknown_6ea;
        break;
    case 61:
        value = aimingTimer != 0;
        break;
    case 62:
        value = !gDebugAim && isCombatTimerExpired();
        break;
    case 63:
        value = vehicle ? vehicle->getProperty(63) : 0;
        break;
    case 64:
        if (target) {
            value = target->isHuman()
                ? (static_cast<Character *>(target)->isInAVehicle()
                    ? GameObjectManager::isJetpack(static_cast<Character *>(target)->getVehicle()->metatype)
                    : true)
                : GameObjectManager::isJetpack(target->metatype);
        } else {
            value = false;
        }
        break;
    case 65:
        value = isInMeleeRange(0);
        break;
    case 66:
        value = GetPosition().getDistanceFromSQ(target->GetPosition()) <= 360000.0f;
        break;
    case 67:
        value = target && isInMeleeRange(target);
        break;
    case 68: {
        const float distance = GetPosition().getDistanceFromSQ(target->GetPosition());
        value = distance <= (isCurrentPlayer()
                    ? (getWeapon()->meleeRange * 1.5f) * (getWeapon()->meleeRange * 1.5f)
                    : 90000.0f);
        break;
    }
    case 69:
        value = GetPosition().getDistanceFromSQ(static_cast<Character *>(target)->getVehicle()->GetPosition()) <= 1000000.0f;
        break;
    case 23: {
        if (followTarget) {
            const float distance = GetPosition().getDistanceFromSQ(followTarget->GetPosition());
            float nearRange;
            float farRange;
            if (isInAVehicle()) {
                nearRange = 25000000.0f;
                farRange = 250000000.0f;
            } else {
                farRange = 900000.0f;
                nearRange = 90000.0f;
            }
            value = ((vehicleFlags & 0x10) ? farRange : nearRange) < distance;
        } else {
            value = false;
        }
        break;
    }
    case 24: {
        if (followTarget) {
            const float distance = GetPosition().getDistanceFromSQ(followTarget->GetPosition());
            value = distance <= (isInAVehicle() ? 9000000.0f : 40000.0f);
        } else {
            value = false;
        }
        break;
    }
    case 25: {
        if (followTarget) {
            const float distance = GetPosition().getDistanceFromSQ(followTarget->GetPosition());
            value = distance <= (isInAVehicle() ? 1000000.0f : 15625.0f);
        } else {
            value = false;
        }
        break;
    }
    case 117: {
        Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        if (other) {
            if (hasAssignedVehicleDoor(other)) {
                Vector3 position = GetPosition();
                Vector3 door = other->getDoorPosition(assignedVehicleDoor);
                if (isInDeepWater())
                    door.Z = position.Z = 0.0f;
                value = position.getDistanceFromSQ(door) <= other->destinationRadius * other->destinationRadius;
            } else {
                value = false;
            }
        } else {
            value = false;
        }
        break;
    }
    case 27: {
        if (followTarget && target) {
            const float distance = target->GetPosition().getDistanceFromSQ(followTarget->GetPosition());
            value = (followTarget->isVehicle() ? 2500000000.0f : 9000000.0f) >= distance;
        } else {
            value = false;
        }
        break;
    }
    case 70:
        value = isCurrentPlayer() || isInAVehicle() || hasCombatToken();
        break;
    case 71:
        value = isCurrentPlayer() || hasCombatToken();
        break;
    case 72:
        value = unknown_66c && Application::s_application->device->timer->getTime() >= attackedShoutTimer + 10000;
        break;
    case 73:
        value = unknown_8e0;
        break;
    case 75:
        value = hasDestination();
        break;
    case 77:
        value = (vehicle->driveFlags & 0x80000) != 0;
        break;
    case 78:
        value = vehicle->unknown_108 && vehicle->unknown_10c;
        break;
    case 79:
        value = !isCurrentPlayer() && hasState(0x800000000ULL);
        break;
    case 80:
        value = (isCurrentPlayer() && ScriptManager::getInstance()->isInCinematic() && (path || pausedPath))
            || (!isCurrentPlayer() && (path || pausedPath || guard.radius > 0.0f));
        break;
    case 81:
        value = (path || pausedPath) && unknown_91e;
        break;
    case 82:
        value = path && unknown_920 == 1;
        break;
    case 83:
        value = hasState(STATE_BOATING);
        break;
    case 84:
        value = getDrivingManeuver() == 5 || getDrivingManeuver() == 6;
        break;
    case 85:
        value = getDrivingManeuver() == 1 || getDrivingManeuver() == 2;
        break;
    case 86:
        value = getDrivingManeuver() == 8;
        break;
    case 87:
        value = getDrivingManeuver() == 4;
        break;
    case 88:
        value = getDrivingManeuver() == 7;
        break;
    case 89:
        value = getDrivingManeuver() == 9;
        break;
    case 90:
        value = hasState(0x40ULL);
        break;
    case 92:
        value = target && !target->isDead();
        break;
    case 93:
        value = target && target->isHuman() && static_cast<Character *>(target)->isInAVehicle();
        break;
    case 94:
        value = aiVehicle != 0;
        break;
    case 95:
        value = unknown_620;
        break;
    case 96:
        value = unknown_6b0;
        break;
    case 97:
        value = (coverFixture && !coverFixture->body->cover->user) || unknown_554;
        break;
    case 98:
        value = unknown_554;
        break;
    case 99:
        value = isCovered();
        break;
    case 100:
        value = isCurrentPlayer() || !target || unknown_6b1;
        break;
    case 101:
        value = unknown_890 == 7;
        break;
    case 102:
        value = unknown_780;
        break;
    case 103:
        value = unknown_8dc;
        break;
    case 104:
        value = unknown_8dd;
        break;
    case 105:
        value = unknown_8c0 == 0;
        break;
    case 106:
        value = unknown_8c0 == 1;
        break;
    case 107:
        value = !isCurrentPlayer() && unknown_8f4 && isAggressive();
        break;
    case 108:
        value = unknown_8f6;
        break;
    case 109:
        value = unknown_8f7;
        break;
    case 110:
        value = unknown_8f8;
        break;
    case 111:
        value = monitoredFinished;
        break;
    case 112:
        value = monitoredAnimation;
        break;
    case 113: {
        const Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        if (enterVehicleInstantly) {
            if (hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)))
                value = other->isDoorClosed(assignedVehicleDoor);
            else
                value = other->isDoorClosed(other->getDoorSeat(vehicleDoor));
        } else {
            value = hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)) && other->isDoorClosed(assignedVehicleDoor);
        }
        break;
    }
    case 114: {
        const Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        if (enterVehicleInstantly) {
            if (hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)))
                value = other->isDoorOpened(assignedVehicleDoor);
            else
                value = other->isDoorOpened(other->getDoorSeat(vehicleDoor));
        } else {
            value = hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)) && other->isDoorOpened(assignedVehicleDoor);
        }
        break;
    }
    case 115: {
        Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        bool usable = false;
        if (hasAssignedVehicleDoor(other) && other->getDriver()
            && (FactionsManager::getInstance()->isHostile(
                    faction, static_cast<Character *>(other->getDriver())->faction)
                || GameObjectManager::isCop(metatype)))
            usable = other->unknown_7d8 && other->unknown_7d9;
        value = usable;
        break;
    }
    case 116: {
        const Vehicle *other = static_cast<Vehicle *>(aiVehicle);
        if (enterVehicleInstantly) {
            if (hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)))
                value = other->isDoorOpening(assignedVehicleDoor);
            else
                value = other->isDoorOpening(other->getDoorSeat(vehicleDoor));
        } else {
            value = hasAssignedVehicleDoor(static_cast<Vehicle *>(aiVehicle)) && other->isDoorOpening(assignedVehicleDoor);
        }
        break;
    }
    case 118:
        value = enterVehicleInstantly;
        break;
    case 120:
        value = unknown_901 || unknown_902;
        break;
    case 121:
        value = isDead();
        break;
    case 122:
        value = (unknown_a4c == 0 && unknown_a50 == 0) || Application::getTime() >= (unsigned int)unknown_a48;
        break;
    case 123: {
        const bool ready = (unknown_8fa && busted) || unknown_af2;
        value = ready || (isCurrentPlayer() && StateMachine::s_wasArrested);
        break;
    }
    case 124:
        value = unknown_af1;
        break;
    case 125:
        value = target && target->isHuman() && static_cast<Character *>(target)->unknown_8fa && static_cast<Character *>(target)->busted;
        break;
    case 126:
        value = target && target->isHuman() && static_cast<Character *>(target)->unknown_af1;
        break;
    case 127:
        value = target && target->isHuman() && static_cast<Character *>(target)->isInAVehicle();
        break;
    case 128:
        value = GS3DStuff::isInGame() && !isLockedToTarget() && !aimingTimer && !unknown_901 && !isInDeepWater()
            && !hasState(STATE_IDLE)
            && (!getWeapon() || (getWeapon()->getWeaponType() == 1 && !isCurrentMainAnimation(142)));
        break;
    case 129:
        value = unknown_a70;
        break;
    case 131:
        value = unknown_778 != 0;
        break;
    case 132:
        value = unknown_778 == 1 && !isSprinting && (isCurrentPlayer() || !hasState(0x100000ULL));
        break;
    case 133:
        value = unknown_778 == 1 && (isSprinting || (!isCurrentPlayer() && hasState(0x100000ULL)));
        break;
    case 134:
        value = unknown_778 == 6;
        break;
    case 135:
        value = unknown_778 == 2;
        break;
    case 136:
        value = unknown_778 == 8;
        break;
    case 137:
        value = unknown_778 == 9;
        break;
    case 138:
        value = (vehicleFlags & 0x2) != 0;
        break;
    case 139:
        value = (vehicleFlags & 0x4) != 0;
        break;
    case 140:
        value = (vehicleFlags & 0x100) != 0;
        break;
    case 141:
        value = (vehicleFlags & 0x8) != 0;
        break;
    case 142:
        value = hasState(STATE_THROWN_OUT);
        break;
    case 143:
        value = wantToMeleeHit();
        break;
    case 144:
        if (!isCurrentPlayer() && isInAVehicle() && vehicleDoor > 0 && vehicle->turretWeapon)
            value = false;
        else
            value = (vehicleFlags & 0x210) == 0x210 && hasGun();
        break;
    case 145:
        value = (vehicleFlags & 0x200) != 0;
        break;
    case 146:
        value = (vehicleFlags & 0x10) != 0;
        break;
    case 147:
        value = (vehicleFlags & 0x20) != 0;
        break;
    case 148:
        value = unknown_6b4 == 1;
        break;
    case 149:
        value = unknown_6b4 == 2;
        break;
    case 150:
        value = (vehicleFlags & 0x80) != 0;
        break;
    case 151:
        value = GameObjectManager::isCop(metatype)
            && (!target || !target->isHuman() || !static_cast<Character *>(target)->getVehicle()
                || !GameObjectManager::isJetpack(static_cast<Character *>(target)->getVehicle()->metatype));
        break;
    case 152:
        value = (vehicleFlags & 0x40) != 0;
        break;
    case 153:
        value = hasState(0x100000ULL);
        break;
    case 155:
        value = (!isCurrentPlayer() && hasState(STATE_DRIVING)) || (isCurrentPlayer() && unknown_901 && path);
        break;
    case 156:
        value = isInDeepWater();
        break;
    case 157:
        value = hasState(0x400000ULL);
        break;
    case 158:
        value = hasState(0x200000ULL);
        break;
    case 159:
        value = hasState(STATE_FOLLOWING) && followTarget;
        break;
    case 160:
        value = hasState(STATE_20000000);
        break;
    }
    return value;
}
