// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=1
// NPC::updateState: following into vehicles, reactions to attacks, wanted level, target search, hijacking,
// chase driving and cover.
// The code is equal to retail (round 22). Only names keep this file here: six members of Vehicle, Player and
// WantedLevelManager are declared in derived classes, because Character.h and CharacterInternal.h do not have them. With the six
// declarations in those headers the function matches. The notes below describe the way to this form.
// Round 22: a null test of the character around the isFriendly() test gives it 85 percent (861 for the creation of the
// FactionsManager) if the failing side contains a call too. Without that call it gives 70 percent and another order.
// Before round 22:
// Not matching: equal size, 5 of 1929 words differ. All five are branches of the test before the exchange of seats
// (+0x6cc to +0x72c). Their targets, +0x4a8 and +0x788, are two copies of the same block, and retail chooses
// the other copy.
// The two limits on unit growth are fitted. They stand for the large file of retail: FactionsManager::getInstance is
// expanded at its first use, and the budget is spent before the second. They replace the stand-in of earlier drafts.
// Why: partial redundancy elimination puts a load of stateFlags on every edge into the test of isDriving(). The cross
// jumping of the csa pass then merges these loads in the order of the predecessors: those that stand before the first
// predecessor without a load form the copy at +0x788, the others the copy at +0x4a8.
// With the conditions nested as "hasAssignedVehicleDoor", "HIJACKING && driver && driver != this" and "IN_VEHICLE &&
// DRIVING" all five branches are right, but then cold blocks of equal frequency change places (114 words; 109 with the
// first if/else for the followed vehicle written the natural way round): the creation of the FactionsManager (+0x1144)
// comes before the block at +0x10f0, both with a frequency of 1013. GCC takes such ties from a Fibonacci heap, so their
// order depends on the number of all cold blocks.
// Round 8, five attempts: "used" and other callers for the helpers, 32 ways to nest the conditions, helpers for the
// exchange, 29 inverted if/else pairs, forms of the search for the closest vehicle.
// Round 9, four attempts on the stand-in caller. No other function of retail can be that caller: Ghidra lists only
// GS3DStuff::update, which has no test for a policeman, and the two calls in updateState as callers of checkVehicleProximity.
// One helper for both calls in updateState, 13 forms of the search, 12 of the test for a policeman (137 words without
// the stand-in, or other sizes) and a helper with a bool parameter for both calls: that helper has 16 instructions, and
// GCC leaves it a call because both places are cold (7664 bytes).
// Round 12, twelve attempts for the four sections. With the nested conditions above, the first if/else for the followed
// vehicle the natural way round and "if (unknown_6b4 != 0 && canMoveInCover(...)) coverFacingLeft = ...; else
// unknown_6b4 = 0;", 34 words differ. All five branches are right then, and only the creation of the FactionsManager
// (+0x1144) and the block at +0x10f0 change places. A model of the heap says that one cold block fewer, or another order
// of two blocks of the vehicle section, would exchange them. 24 forms of the exchange, 22 of single conditions, 24 near
// the two blocks, 45 helpers and 35 pairs of these did not do it. Without the stand-in caller (large-unit-insns 2005 to
// 2018 and no growth) the size is right too, but 137 words differ, in every one of six forms of the vehicle search.
// Round 14, four attempts: -finline-limit=300 with -fno-unit-at-a-time in place of the two growth limits gives 7816 bytes;
// 32 ways to nest the first exchange of seats (only the present one fits), 32 forms of the second with a local for the
// driver (14 words at best), and 8 forms of FactionsManager::getInstance() and its use on top of the nested conditions.
// Round 22, four attempts (16, 46, 48 and 37 forms), none better than 5 words. -fno-unit-at-a-time, -fno-toplevel-reorder and
// -fstack-protector change nothing. On top of the form with 34 words: each if/else inverted, and each condition with && split into
// nested ifs (34 words or more, the creation of the FactionsManager never at +0x1144). The 48 ways to split the second
// exchange mostly repeat earlier rounds. The dump of the block reordering confirms the tie: both blocks have the key -1013 in
// the third round, and both forms insert 61 blocks, but in another order (232, 294 and 296 earlier, 237 missing).
// Round 20, six attempts on top of the form with 34 words. A replay of the block order says that one frequency is enough:
// 861 to 1012 in place of 1013 for the creation of the FactionsManager, or 1014 to 1025 for the block at +0x10f0. None of the
// forms tried changes either number without changing other code: 16 forms before the two blocks, separate guards or a named
// bool for each of the 34 if/else pairs, and 16 forms of the tests near the two blocks. Separate guards for the test of the
// policeman ("const bool involved = ...; if (involved) ...; if (!involved && HOSTILE && hasGun()) ...") do put the creation in
// its place, but give 7708 bytes: the store of SHOOTING_FROM_AFAR at +0x3e0 is then merged with another copy, and a
// second copy of the test at +0x1334 is missing. 19 forms of that guard and of the store, and 24 of the value, keep this.
// Round 21, five attempts, none better. The corrected replay gives the same answer (1013 to 1012 or less, or 1014 for the
// other block), and its check is exact. Among regions of blocks scaled together, only the isFriendly() test with the creation
// gives the order, with the factors .85 to .999 that were tried. A null check of the character around that test, folded after
// the estimates, gives .70 (707), as the call of getInstance() lowers it; a helper for the guard radius does not change this.
// Separate guards for the policeman lose 8 bytes because the two stores of SHOOTING_FROM_AFAR (+0x3e0, +0x658) are merged and the
// clearing store moves into the hot code; retail keeps both and has a second test of vehicle at +0x1324. Nine helpers for
// the condition of the first store and each other if/else as separate guards (33 forms) keep this merge. The parts of the
// function as inline members (13 forms) leave the tie; for the wanted level and the friendly player they move stack slots.
// Sections (retail addresses are offsets from 0x4a979c):
//   000-464  following, collisions and attacks             instructions exact
//   464-724  seat exchange and choice of a vehicle         four exits of takeDriversSeat jump to the other of two
//                                                          equal blocks; its body stands in line in retail
//   788-ba0  chase driving                                 exact, but the cold blocks stand elsewhere
//   ba0-ce0  guard radius and detection                    two argument moves and one address register
//   ce0-1144 search for an attackable target               scratch register of one division
//   1144-1e24 cold blocks                                  order differs in eight places
// Useful forms: a guard helper (isDriving, isLookingForVehicle, hasLostTarget) gives a condition its final 50%
// test, which decides the order of the cold blocks.
// isNearFreeVehicle must be expanded late (frequency 12 against 27). With "used" it is not expanded at all (7660 bytes),
// so the function before updateState still stands in for a caller that is not known.
// Tried for the last five words: every way to split the six conditions into nested ifs, the same in a helper with
// early returns, helpers for one or two of the conditions, and every if/else of the function inverted.
// Tried for takeDriversSeat: early returns, nested ifs, a named condition, and the body written at the call.
// The names of the vehicleFlags bits are inferred.
#define SINGLETONS_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"

extern bool gCoverFromTarget;

namespace GS3DStuff {
bool checkVehicleProximity(Character *character, int door);
}

// Members of Vehicle that Character.h does not declare.
class VehicleSeats : public Vehicle {
public:
    bool canBeEntered(Character *character);
    bool hasAccessibleSeat() const;
    int getAccessibleSeat() const;
    bool isDoorClosing(int seat) const;

    bool hasDriver() const { return doorCount > 0 && doors[0].user; }
    // Name inferred.
    int getDoorSeat(int door) const { return door >= 0 && door < doorCount ? doors[door].seat : -1; }
};

// Members of WantedLevelManager that CharacterInternal.h does not declare.
class WantedLevel : public WantedLevelManager {
public:
    bool isAffected(const LevelObject &object) const;
    void incrementMayhemPoints(int offence);
    // Name inferred.
    int getLevel() const { return *reinterpret_cast<const int *>(&unknown_00[4]); }
};


class FollowedPlayer : public Player {
public:
    bool hasRoomForFollower(int type) const; // A member of Player.
};

inline FactionsManager *FactionsManager::getInstance()
{
    if (!s_factionsManager) {
        s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54, 1) FactionsManager;
        s_factionsManager->init();
    }
    return s_factionsManager;
}

class NPC : public Character {
public:
    virtual ~NPC();
    virtual void updateState();

    // Bits of vehicleFlags; the names are inferred.
    enum {
        WANTS_VEHICLE = 0x2,
        HOSTILE = 0x10,
        ENTERING = 0x20,
        WAITING_FOR_BURST = 0x40,
        HIJACKING = 0x100,
        SHOOTING_FROM_AFAR = 0x200
    };
    static const unsigned long long STATE_100000 = 0x100000ULL;
    static const unsigned long long STATE_GIVES_UP_SEAT = 0x800000000ULL; // Name inferred.

    bool isInvolvedCop() const { return GameObjectManager::isCop(metatype) && static_cast<WantedLevel *>(WantedLevelManager::getInstance())->isAffected(*this); }
    unsigned int burstInterval() const { return *reinterpret_cast<const unsigned int *>(unknown_a44); }
    int maximumBurstCount() const { return *reinterpret_cast<const int *>(unknown_a24); }
    bool isLookingForVehicle() const { return (vehicleFlags & (HIJACKING | WANTS_VEHICLE)) && !enterVehicleInstantly; }
    bool isCoverBlockingTarget()
    {
        if (!gCoverFromTarget)
            return true;
        Vector3 from = GetPosition();
        Vector3 to = target->GetPosition();
        from.Z += 50.0f;
        to.Z += 50.0f;
        const Vector3 direction = to - from;
        b2Fixture *hit = 0;
        TestRay(from, direction, false, false, false, true, 0, 0, &hit, 0);
        if (!hit)
            return false;
        return hit->body == coverFixture->body;
    }
    bool hasLostTarget() const { return (vehicleFlags & HOSTILE) && !target; }
    bool isTargeting(const LevelObject *object) const { return target == object; }
    bool isDriving() const
    {
        return hasState(STATE_IN_VEHICLE) && hasState(STATE_DRIVING) && !(vehicleFlags & 0xc);
    }
    // Name inferred.
    bool isNearFreeVehicle() { return !GameObjectManager::isCop(metatype) && GS3DStuff::checkVehicleProximity(this, -2); }
    void forgetVehicleDoor()
    {
        assignedVehicleDoor = -1;
        setState(STATE_THROWN_OUT, false);
    }
};

// Not in retail. A second caller of isNearFreeVehicle(), without which GCC expands it before the branch estimates.
bool secondCallerOfIsNearFreeVehicle(NPC *npc) { return npc->isNearFreeVehicle(); }

int unnamedRand(); // At 0x4a2ccc, a second import stub of lrand48, unnamed in retail.
void Assert(const char *file, int line, const char *format, ...);

// Inferred, and the only hint of this function: the null test is always true here. GCC removes it after it has estimated the
// branches, and it then gives the cold blocks retail's order. It needs a call on the failing side as well. Retail has Assert()
// with an empty body, but no call of it, so the check that stood here is not known.
static inline bool isFriendlyToPlayer(NPC *character)
{
    if (!character) {
        Assert(__FILE__, __LINE__, "character");
        return false;
    }
    return FactionsManager::getInstance()->isFriendly(character->faction, Player::s_player->faction);
}

void NPC::updateState()
{
    Character::updateState();

    const float playerDistance = (GetPosition() - Player::s_player->GetPosition()).getLengthSQ();
    unknown_a70 = playerDistance <= 1000000.0f;
    if (unknown_95c[0] && playerDistance <= maxGuardRadius * maxGuardRadius)
        vehicleFlags |= HOSTILE;

    if (followTarget) {
        if (getProperty(7)) {
            setProperty(159, 0);
        } else if (getProperty(41)) {
            if (getProperty(21)) {
                if (hasState(STATE_IN_VEHICLE) && vehicleDoor == 0) {
                    if (getProperty(25)) {
                        setDriveRecklessly(false);
                        setState(STATE_DRIVING, false);
                    } else {
                        setDriveRecklessly(true);
                        setState(STATE_DRIVING, true);
                        aiSetDestination(followTarget);
                    }
                } else if (lastVehicle) {
                    aiSetVehicle(lastVehicle);
                }
            } else if (getProperty(38)) {
                triggerExitVehicle(true, false);
            } else if (getProperty(138)) {
                setProperty(138, 0);
                setProperty(142, 0);
            }
        } else if (!isInAVehicle()) {
            if (getProperty(21)) {
                Vehicle *followed = static_cast<Character *>(followTarget)->getVehicle();
                if (followed->getFreeSeat(-1) != -1) {
                    aiSetVehicle(followed);
                    setProperty(155, 0);
                    vehicleFlags &= ~ENTERING;
                    triggerEnterVehicle(true, followed, true);
                } else if (lastVehicle) {
                    aiSetVehicle(lastVehicle);
                    setProperty(155, 1);
                    vehicleFlags &= ~ENTERING;
                    triggerEnterVehicle(true, lastVehicle, true);
                } else {
                    vehicleFlags |= HIJACKING;
                    vehicleFlags |= WANTS_VEHICLE;
                }
            } else if (getProperty(24) && !getProperty(25) && !getProperty(28)) {
                setProperty(153, 0);
            } else if (getProperty(23)) {
                vehicleFlags &= ~ENTERING;
                setProperty(153, 1);
            } else if (getProperty(25) && (!getProperty(146) || !target)) {
                vehicleFlags &= ~ENTERING;
                aiSetVehicle(0);
                setProperty(138, 0);
                setProperty(142, 0);
                setProperty(153, 0);
            }
        }
    }

    if (unknown_77e) {
        unknown_780 = isUnderVehicle();
        if (unknown_780)
            applyDamage(0, 9, collidingVehicle, -1);
    }

    if (isAggressive()) {
        if (unknown_62c > 2) {
            setAttacked(unknown_628, true);
            unknown_628 = 0;
            unknown_62c = 0;
        }
        if (isAttacked) {
            if (unknown_8f4)
                vehicleFlags |= HOSTILE;
            setAttacked(0, false);
        } else if (hasLostTarget()) {
            unknown_6a8 = false;
            if (unknown_9c8 == 0) {
                unknown_9c8 = Application::getTime();
            } else if (Application::getTime() >= unknown_9c8 + 15000u) {
                unknown_9c8 = 0;
                vehicleFlags &= ~HOSTILE;
            }
        }
    } else if (isAttacked) {
        isFleeing = true;
        setAttacked(0, false);
    }

    if (GameObjectManager::isCop(metatype) && static_cast<WantedLevel *>(WantedLevelManager::getInstance())->isAffected(*this)) {
        if (static_cast<WantedLevel *>(WantedLevelManager::getInstance())->getLevel() > 0) {
            if (Player::s_player->GetPosition().getDistanceFromSQ(GetPosition()) <= guard.currentRadius * guard.currentRadius
                && canSeeTarget(Player::s_player)) {
                static_cast<WantedLevel *>(WantedLevelManager::getInstance())->unknown_6b = true;
                vehicleFlags |= HOSTILE;
            } else if (s_hasCopsTargetLastKnowPosition) {
                vehicleFlags |= HOSTILE;
            } else if ((vehicleFlags & HOSTILE) && Application::getTime() >= unknown_9c8 + 30000u) {
                vehicleFlags &= ~HOSTILE;
            }
            if (vehicleFlags & HOSTILE) {
                target = Player::s_player;
                vehicleFlags |= HOSTILE;
                unknown_9c8 = Application::getTime();
                if (unknown_8f4
                    && (unknown_774
                        || (Player::s_player->isInAVehicle()
                            && GameObjectManager::isJetpack(Player::s_player->getVehicle()->metatype))
                        || (static_cast<WantedLevel *>(WantedLevelManager::getInstance())->getLevel() > 1 && !isInAVehicle())
                        || (vehicle && (GameObjectManager::isBoat(vehicle->metatype) || vehicle->turretWeapon))))
                    vehicleFlags |= SHOOTING_FROM_AFAR;
                else
                    vehicleFlags &= ~(SHOOTING_FROM_AFAR | ENTERING);
            }
        } else if (isTargeting(Player::s_player)) {
            target = 0;
            vehicleFlags &= ~HOSTILE;
        }
    } else if ((vehicleFlags & HOSTILE) && hasGun()) {
        vehicleFlags |= SHOOTING_FROM_AFAR;
    }

    if (isFriendlyToPlayer(this)) {
        if (!isActor() && !hasState(STATE_FOLLOWING)
            && Player::s_player->GetPosition().getDistanceFromSQ(GetPosition()) <= 1440000.0f
            && static_cast<FollowedPlayer *>(Player::s_player)->hasRoomForFollower(level))
            setFollowTarget(Player::s_player);
    } else if (guard.radius > 0.0f && !ScriptManager::getInstance()->isInCinematic()) {
        if (unknown_948 && hasGun() && !path && (vehicleFlags & HOSTILE)
            && GetPosition().getDistanceFromSQ(getGuardZone()->GetPosition()) > guard.radius * guard.radius) {
            setProperty(146, 0);
            setProperty(153, 1);
        } else if (Player::s_player->GetPosition().getDistanceFromSQ(GetPosition()) <= guard.radius * guard.radius
            && canDetectTarget(Player::s_player) && canSeeTarget(Player::s_player)) {
            target = Player::s_player;
            setProperty(146, 1);
            setProperty(145, 1);
            if (GameObjectManager::isCop(metatype) && static_cast<WantedLevel *>(WantedLevelManager::getInstance())->isAffected(*this))
                static_cast<WantedLevel *>(WantedLevelManager::getInstance())->incrementMayhemPoints(15);
        }
    }

    if (vehicleFlags & HOSTILE) {
        LevelObject *attackable = getAttackableTarget();
        if (attackable) {
            target = attackable;
            if (attackable->info->flags & 2) {
                const float range = guard.currentRadius * guard.currentRadius;
                const float distance = attackable->GetPosition().getDistanceFromSQ(GetPosition());
                unknown_6de = distance <= range && canSeeTarget(attackable);
                if (unknown_8f7 && !isInAVehicle() && !hasState(STATE_ENTERING_VEHICLE) && !hasState(STATE_EXITING_VEHICLE)
                    && !enterVehicleInstantly) {
                    Character *enemy = static_cast<Character *>(attackable);
                    if (distance >= range * 0.75f) {
                        Vehicle *closest = lastVehicle;
                        if (!closest && isNearFreeVehicle())
                            closest = unknown_770;
                        if (closest) {
                            const int closestDistance = static_cast<int>(closest->GetPosition().getDistanceFromSQ(GetPosition()));
                            if (distance >= closestDistance) {
                                assignedVehicleDoor = -1;
                                aiSetVehicle(closest);
                                unknown_770 = 0;
                                setState(STATE_DRIVING, true);
                                vehicleFlags |= WANTS_VEHICLE;
                            } else {
                                forgetVehicleDoor();
                                vehicleFlags &= ~WANTS_VEHICLE;
                            }
                        } else {
                            forgetVehicleDoor();
                            vehicleFlags &= ~WANTS_VEHICLE;
                        }
                    } else if (enemy->isInAVehicle()
                        && !(enemy->getVehicle()->unknown_7d8
                            && static_cast<VehicleSeats *>(enemy->getVehicle())
                                   ->isDoorClosing(static_cast<VehicleSeats *>(enemy->getVehicle())->getDoorSeat(enemy->vehicleDoor)))
                        && (distance <= 900000.0f || !(vehicleFlags & SHOOTING_FROM_AFAR))) {
                        Vehicle *stolen = enemy->getVehicle();
                        if (GameObjectManager::isJetpack(stolen->metatype)) {
                            target = stolen;
                            aiSetVehicle(stolen);
                            setAssignedVehicleDoor(-2, stolen);
                        } else {
                            vehicleFlags |= HIJACKING;
                            aiSetVehicle(stolen);
                            setAssignedVehicleDoor(-2, stolen);
                            if (hasAssignedVehicleDoor(stolen)) {
                                setState(STATE_100000, true);
                                Character *driver = static_cast<Character *>(stolen->getDriver());
                                if (driver && driver != this && driver->hasState(STATE_IN_VEHICLE) && driver->hasState(STATE_DRIVING)) {
                                    driver->setState(STATE_GIVES_UP_SEAT, true);
                                    static_cast<Character *>(stolen->getDriver())->unknown_6f4 = this;
                                }
                            } else {
                                forgetVehicleDoor();
                                vehicleFlags &= ~HIJACKING;
                                vehicleFlags &= ~WANTS_VEHICLE;
                            }
                        }
                    } else if (!followTarget) {
                        forgetVehicleDoor();
                        vehicleFlags &= ~HIJACKING;
                        vehicleFlags &= ~WANTS_VEHICLE;
                    }
                }
            } else {
                unknown_6de = true;
            }
            if (unknown_6de || unknown_6a8) {
                setTargetLastKnowPosition(attackable->GetPosition());
                unknown_6b0 = true;
            }
        }
    }

    if (isInAVehicle()) {
        if ((!isAggressive() && isAttacked) || getVehicle()->getHealth() <= 0 || getVehicle()->getProperty(168))
            triggerExitVehicle(false, getVehicle()->getHealth() <= 0);
        if (hasState(STATE_GIVES_UP_SEAT) && unknown_6f4
            && FactionsManager::getInstance()->isFriendly(faction, static_cast<Character *>(unknown_6f4)->faction)) {
            if (vehicleDoor == static_cast<Character *>(unknown_6f4)->vehicleDoor) {
                if (static_cast<VehicleSeats *>(vehicle)->hasAccessibleSeat()) {
                    vehicleDoor = static_cast<VehicleSeats *>(vehicle)->getAccessibleSeat();
                    setInSeat();
                } else {
                    triggerExitVehicle(false, false);
                    unknown_6f4 = 0;
                    setState(STATE_GIVES_UP_SEAT, false);
                }
            }
        }
        if (hasState(STATE_IN_VEHICLE) && vehicleDoor == 0) {
            if ((!isActor() || hasState(STATE_20000000)) && !(vehicleFlags & 0xc)) {
                const bool hostile = isFleeing || ((vehicleFlags & HOSTILE) && target);
                if (hostile) {
                    if (!hasState(STATE_DRIVING))
                        setState(STATE_DRIVING, true);
                    if (!hasState(STATE_BOATING))
                        setDriveRecklessly(true);
                } else if (!isActor() && hasState(STATE_BOATING) && !followTarget) {
                    setDriveRecklessly(false);
                }
            }
        } else if (hasState(STATE_DRIVING) && !static_cast<VehicleSeats *>(getVehicle())->hasDriver()) {
            getVehicle()->swapSeats(vehicleDoor, 0, false);
        }
    } else if (isLookingForVehicle()) {
        if ((vehicleFlags & WANTS_VEHICLE) && aiVehicle
            && !static_cast<VehicleSeats *>(aiVehicle)->canBeEntered(this))
            aiSetVehicle(0);
        if (!aiVehicle && GS3DStuff::checkVehicleProximity(this, -2)) {
            assignedVehicleDoor = -1;
            aiSetVehicle(unknown_770);
            unknown_770 = 0;
        }
        if (aiVehicle) {
            Vehicle *entered = static_cast<Vehicle *>(aiVehicle);
            setAssignedVehicleDoor(-2, entered);
            if (hasAssignedVehicleDoor(entered)) {
                if ((vehicleFlags & HIJACKING) && entered->getDriver() && entered->getDriver() != this) {
                    if (static_cast<Character *>(entered->getDriver())->hasState(STATE_IN_VEHICLE) && static_cast<Character *>(entered->getDriver())->hasState(STATE_DRIVING)) {
                        static_cast<Character *>(entered->getDriver())->setState(STATE_GIVES_UP_SEAT, true);
                        static_cast<Character *>(entered->getDriver())->unknown_6f4 = this;
                    }
                }
            }
        }
    }

    if (isDriving()) {
        if (hasState(STATE_BOATING) && target && unknown_8f4 && (isActor() || unknown_66d || GameObjectManager::isCop(metatype))) {
            if (unknown_af5) {
                if (getDrivingManeuver() != 9)
                    setDrivingManeuver(static_cast<eChaseDrivingAction>(9));
            } else if (unknown_6de) {
                if (getDrivingManeuver() == CHASE_NONE) {
                    if ((getProperty(33) && getProperty(35)) || !getProperty(93)) {
                        if (GetRight().dotProduct(target->GetRight()) > 0.0f)
                            setDrivingManeuver(static_cast<eChaseDrivingAction>(1));
                        else
                            setDrivingManeuver(CHASE_2);
                    } else {
                        const int chance = unnamedRand() % 100;
                        if (chance < 20)
                            setDrivingManeuver(CHASE_2);
                        else if (chance < 40)
                            setDrivingManeuver(static_cast<eChaseDrivingAction>(1));
                        else if (chance < 60)
                            setDrivingManeuver(static_cast<eChaseDrivingAction>(6));
                        else if (chance < 80)
                            setDrivingManeuver(static_cast<eChaseDrivingAction>(5));
                        else
                            setDrivingManeuver(static_cast<eChaseDrivingAction>(4));
                    }
                } else if (getDrivingManeuver() == CHASE_3) {
                    if (!(getProperty(33) && getProperty(35)) && getProperty(93))
                        setDrivingManeuver(static_cast<eChaseDrivingAction>(8));
                    else
                        setDrivingManeuver(static_cast<eChaseDrivingAction>(9));
                }
            } else if (getDrivingManeuver() != CHASE_NONE) {
                clearDrivingManeuver();
                setDestination(getTargetLastKnowPosition(), 100, true, false, false);
                setHasTargetLastKnowPosition(false);
            } else {
                setDestination(getTargetLastKnowPosition(), 100, true, false, false);
                setHasTargetLastKnowPosition(false);
            }
        }
    }

    if (!unknown_554)
        return;
    if (!unknown_6de)
        unknown_6b0 = false;
    if (!gCoverFromTarget || target)
        unknown_6b1 = isCoverBlockingTarget();

    if (isCovered()) {
        if (!getProperty(13)) {
            if (unknown_6b4 != 0 && canMoveInCover(unknown_6b4 == 1))
                coverFacingLeft = unknown_6b4 == 1;
            else
                unknown_6b4 = 0;
            if (!((vehicleFlags & HOSTILE) && Application::getTime() > unknown_9e0 + reloadingTimer2)) {
                if (unknown_6b4 == 0) {
                    unknown_6b4 = unnamedRand() % 100 < 5 ? unnamedRand() % 2 + 1 : 0;
                }
            } else {
                if (vehicleFlags & WAITING_FOR_BURST) {
                    burstCount = unnamedRand() % maximumBurstCount() + 1;
                    const unsigned int delay = unnamedRand();
                    unknown_a4c = burstInterval() - delay % burstInterval();
                    unknown_a50 = 0;
                    unknown_a48 = Application::getTime() + unknown_a4c;
                    vehicleFlags &= ~WAITING_FOR_BURST;
                }
            }
        }
    } else if (!unknown_a07 && Application::getTime() > lastShotTime + 300 && (getProperty(13) || burstCount == 0)
        && !(vehicleFlags & WAITING_FOR_BURST)) {
        unknown_a50 = burstInterval() - unknown_a4c;
        unknown_a4c = 0;
        unknown_a48 = currentTime() + unknown_a50;
        vehicleFlags |= WAITING_FOR_BURST;
    }
}
