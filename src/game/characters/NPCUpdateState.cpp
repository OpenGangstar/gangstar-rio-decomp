// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=0
// NPC::updateState: following into vehicles, reactions to attacks, wanted level, target search, hijacking,
// chase driving and cover.
// The two limits on unit growth are fitted. They stand for the large file of retail: FactionsManager::getInstance is
// expanded at its first use, and the budget is spent before the second.
// The names of the vehicleFlags bits and of the inline helpers are inferred.
#define SINGLETONS_OUT_OF_LINE
#include "CharacterInternal.h"

extern bool gCoverFromTarget;

namespace GS3DStuff {
bool checkVehicleProximity(Character *character, int distance);
}

// Members of Vehicle that Character.h does not declare.
class VehicleSeats : public Vehicle {
public:
    bool hasDriver() const { return doorCount > 0 && doors[0].user; }
    // Name inferred.
    int getDoorSeat(int door) const { return door >= 0 && door < doorCount ? doors[door].seat : -1; }
};

// Members of WantedLevelManager that CharacterInternal.h does not declare.
class WantedLevel : public WantedLevelManager {
public:
    // Name inferred.
    int getLevel() const { return *reinterpret_cast<const int *>(&unknown_00[4]); }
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
    void forgetVehicleDoor()
    {
        assignedVehicleDoor = -1;
        setState(STATE_THROWN_OUT, false);
    }
};

// Inferred, as is its form as a template. With a shared copy elsewhere GCC does not expand this before it estimates the branches.
// The constant distance then gives a local copy with one caller, which is expanded even in this cold place.
template <class T>
inline bool isNearFreeVehicle(T *character, int distance)
{
    return !GameObjectManager::isCop(character->metatype) && GS3DStuff::checkVehicleProximity(character, distance);
}
// Stand-in for instances elsewhere in the retail code: without it 137 of the 1929 words of NPC::updateState differ.
extern template bool isNearFreeVehicle<NPC>(NPC *, int);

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
            && Player::s_player->hasRoomForFollower(level))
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
                        if (!closest && isNearFreeVehicle(this, -2))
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
