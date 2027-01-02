// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Script commands: the actions that mission and cinematic scripts run. Started
// from the matched Miami Vindication source and checked against Rio's bytes.

#include "ScriptCommands.h"

#define SOURCE_FILE "../../project_vs2008/../sources_spec/Game/Scripts/ScriptCommands.cpp"

// Line is the line of the original source: retail passes it to the allocator.
#define IMPLEMENT_COMMAND(Name, Line)                            \
    IScriptCommand *Name::create(Script *owner)                  \
    {                                                            \
        return new (SOURCE_FILE, Line, 1) Name(owner);           \
    }                                                            \
    const char *Name::getName() const { return #Name; }

// Most commands have an ordinary constructor; the others define it inline.
#define IMPLEMENT_CONSTRUCTOR(Name) \
    Name::Name(Script *owner) : ScriptCommand<Data::Name>(owner) {}

namespace ScriptCommands {

// Unnamed in retail, like playSound() below.
static __attribute__((noinline)) void resetAnimator(Animator *animator)
{
    if (animator->active && animator->track && !animator->track->unknown_3a)
        animator->track->node->controller->unknown_0c = 0;
    animator->active = false;
    animator->unknown_03 = true;
    animator->unknown_04 = false;
    animator->unknown_05 = false;
    animator->unknown_08 = 4;
    animator->unknown_0c = -1;
    animator->unknown_10 = 0.0f;
    animator->track = 0;
    animator->unknown_5c = false;
}

// Holds a flag for the length of a scope.
class ScopedFlag {
public:
    explicit ScopedFlag(SoundManager *owner) : manager(owner) { manager->unknown_13c = true; }
    ~ScopedFlag() { manager->unknown_13c = false; }

private:
    SoundManager *manager;
};

// An inline SoundManager method in retail, judging by its place among this
// file's functions; it has no symbol, so its name is provisional.  Retail calls it
// everywhere, so it is kept out of line here.
static __attribute__((noinline)) vox::EmitterHandle playSound(SoundManager *manager, const char *sound, bool loop)
{
    if (manager->isSuspended())
        return vox::EmitterHandle();
    ScopedFlag playing(manager);
    return manager->playEx(sound, 0, loop, 1.0f, 0.0f, true, 1.0f, 0);
}

// Marks a mission target as one to kill, or clears the mark.
static inline void tagForKill(LevelObject *object, bool tag, bool tracked)
{
    if (object->type->kind == TypeInfo::KIND_NPC)
        static_cast<NPC *>(object)->tagForKill(tag, tracked);
    else if (object->type->vehicle)
        static_cast<Vehicle *>(object)->tagForKill(tag, tracked);
    else if (object->type->hasFlag(TypeInfo::USABLE))
        static_cast<UsableObject *>(object)->tagForKill(tag, tracked);
}

// Closes the active menu if it is of the given class.
template <class Menu> static inline bool closeMenu(StateMachine *states)
{
    if (!glf::DynamicCast<Menu, StateBase>(states->getState()))
        return false;
    Menu *menu = glf::DynamicCast<Menu, StateBase>(states->getState());
    if (menu)
        menu->askForClosing();
    return true;
}

IMPLEMENT_COMMAND(ActorAttack, 166)
IMPLEMENT_CONSTRUCTOR(ActorAttack)

void ActorAttack::revert()
{
    Character *actor = script->findCharacter(actorName);
    if (!actor)
        return;
    actor->target = 0;
    if (targetName == "Random") {
        actor->setProperty(146, 0);
        actor->setProperty(145, 0);
        actor->unknown_6a8 = false;
        return;
    }
    LevelObject *victim = script->findObject(targetName);
    if (!victim)
        return;
    if (actor->isPlayer())
        return;
    if (victim->isCharacter()) {
        Character *other = static_cast<Character *>(victim);
        FactionsManager::getInstance()->setReputationLevel(actor->faction, other->faction, reputation);
    }
    actor->target = 0;
    actor->setProperty(146, 0);
    actor->setProperty(145, 0);
    actor->unknown_6a8 = false;
    actor->minimumRange = 0;
}

void ActorAttack::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (targetName == "Random") {
        actor->setProperty(146, 1);
        actor->setProperty(145, actor->hasGun());
        actor->unknown_6a8 = false;
    } else {
        LevelObject *object = script->findObject(targetName);
        if (object) {
            actor->target = object;
            if (!actor->isPlayer()) {
                if (object->isCharacter()) {
                    Character *other = static_cast<Character *>(object);
                    reputation = FactionsManager::getInstance()->getReputationLevel(actor->faction, other->faction);
                    FactionsManager::getInstance()->lowerReputation(actor->faction, other->faction);
                }
                actor->minimumRange = mode;
            }
            actor->target = object;
            actor->setProperty(146, 1);
            actor->setProperty(145, actor->hasGun());
            actor->unknown_6a8 = !unknown_08;
        } else {
            if (actor->target == actor->destinationObject)
                actor->aiSetDestination(0);
            actor->target = 0;
            actor->setProperty(146, 0);
            actor->setProperty(145, 0);
            actor->unknown_6a8 = false;
        }
    }
    if (actor->hasState(Character::STATE_IN_VEHICLE) && actor->seat == 0) {
        actor->state |= Character::STATE_DRIVING;
        actor->setDriveRecklessly(true);
    }
}

IMPLEMENT_COMMAND(ActorDie, 266)
IMPLEMENT_CONSTRUCTOR(ActorDie)

void ActorDie::setup()
{
    Character *actor = script->findCharacter(actorName);
    script->target = actor;
    if (actor->getAIController()->getBehavior() == BehaviorManager::DIE) {
        if (actor->hasState(Character::STATE_DEAD) || actor->hasState(Character::STATE_DYING))
            return;
    } else {
        actor->getAIController()->setBehavior(BehaviorManager::DIE);
        actor->setHealth(0);
    }
    actor->die(silent, instant);
}

IMPLEMENT_COMMAND(ActorFollow, 292)
IMPLEMENT_CONSTRUCTOR(ActorFollow)

void ActorFollow::setup()
{
    Character *actor = characterOf(script->findObject(actorName));
    actor->setFollowTarget(script->findObject(targetName));
    if (actor->hasState(Character::STATE_IN_VEHICLE) && !actor->seat)
        actor->state |= Character::STATE_DRIVING;
}

void ActorFollow::revert()
{
    characterOf(script->findObject(actorName))->setFollowTarget(0);
}

IMPLEMENT_COMMAND(ActorFollowPath, 338)
IMPLEMENT_CONSTRUCTOR(ActorFollowPath)

void ActorFollowPath::revert()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i executing ActorFollowPath(%s)\n", this, actorName.c_str());
    script->findCharacter(actorName)->followPathIndex = -1;
}

void ActorFollowPath::skip()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i skipping ActorFollowPath(%s)\n", this, actorName.c_str());
    Character *actor = script->targetCharacter();
    if (!actor->unknown_91c) {
        vec3 position;
        if (actor->nextWaypoint(position)) {
            if (actor->hasState(Character::STATE_IN_VEHICLE) && actor->hasState(Character::STATE_DRIVING))
                actor->getVehicle()->SetPosition(position);
            else
                actor->SetPosition(position);
        }
    }
}

void ActorFollowPath::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i executing ActorFollowPath(%s)\n", this, actorName.c_str());
    Character *actor = script->findCharacter(actorName);
    script->target = actor;
    if (!actor->hasDestination()) {
        vec3 position;
        if (actor->nextWaypoint(position))
            actor->setDestination(position, actor->isInVehicle() ? 500 : 100, true, false, false);
        else
            actor->clearFollowPath();
    } else {
        vec3 current;
        vec3 next;
        if (actor->currentWaypoint(current) && actor->getNextWaypoint(next)) {
            vec3 position = actor->GetPosition();
            vec3 flatNext(next.X, next.Y, 0.0f);
            vec3 flatCurrent(current.X, current.Y, 0.0f);
            position.Z = 0.0f;
            if ((flatNext - position).getLengthSQ() < (flatNext - flatCurrent).getLengthSQ()) {
                actor->nextWaypoint(next);
                actor->setDestination(next, actor->isInVehicle() ? 500 : 100, true, false, false);
            }
        }
    }
}

IMPLEMENT_COMMAND(ActorFollowTarget, 419)
IMPLEMENT_CONSTRUCTOR(ActorFollowTarget)

void ActorFollowTarget::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->aiSetDestination(actor->followTarget);
}

IMPLEMENT_COMMAND(ActorMove, 468)
IMPLEMENT_CONSTRUCTOR(ActorMove)

void ActorMove::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->checkDestination();
    actor->setTurnTowardPoint(actor->destination);
}

IMPLEMENT_COMMAND(ActorStartHurdle, 484)
IMPLEMENT_CONSTRUCTOR(ActorStartHurdle)

void ActorStartHurdle::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->removeCollisions(true);
    actor->setAnimation(78, 1.0f, 125, Character::onAnimationEnd, false);
}

IMPLEMENT_COMMAND(ActorUpdateHurdle, 500)
IMPLEMENT_CONSTRUCTOR(ActorUpdateHurdle)

void ActorUpdateHurdle::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->unknown_47e) {
        actor->resetCollisions();
        actor->unknown_623 = false;
        actor->setAnimation(79, 1.0f, 125, Character::onAnimationEnd, false);
    }
}

IMPLEMENT_COMMAND(ActorStartClimb, 520)
IMPLEMENT_CONSTRUCTOR(ActorStartClimb)

void ActorStartClimb::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->removeCollisions(false);
    if (actor->climbing) {
        switch (actor->climbType) {
        case 1:
            actor->climbInterpolated = false;
            actor->setAction(43, 53);
            break;
        case 2:
            actor->climbInterpolated = false;
            actor->setAction(43, 50);
            break;
        case 3:
            actor->climbInterpolated = true;
            actor->climbSpeed = actor->body->getVelocity().Z;
            actor->setAction(43, 51);
            break;
        case 4:
            actor->resetClimb();
            actor->setAction(43, 52);
            break;
        case 5:
            actor->climbInterpolated = false;
            actor->setAction(43, 44);
            break;
        case 6:
            actor->climbInterpolated = true;
            actor->climbSpeed = actor->body->getVelocity().Z;
            actor->setAction(43, 45);
            break;
        case 7:
            actor->resetClimb();
            actor->setAction(43, 46);
            break;
        case 8:
            actor->climbInterpolated = false;
            actor->setAction(43, 47);
            break;
        case 9:
            actor->climbInterpolated = true;
            actor->climbSpeed = actor->body->getVelocity().Z;
            actor->setAction(43, 48);
            break;
        case 10:
            actor->resetClimb();
            actor->setAction(43, 49);
            break;
        }
        actor->setAnimation(43, 1.0f, 0, Character::onAnimationEnd, false);
        actor->setAnimationToMonitor(43, true);
        actor->climbing = false;
    }
}

IMPLEMENT_COMMAND(ActorExitClimb, 590)
IMPLEMENT_CONSTRUCTOR(ActorExitClimb)

IMPLEMENT_COMMAND(ActorDrive, 620)
IMPLEMENT_CONSTRUCTOR(ActorDrive)

void ActorDrive::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->checkDestination();
    actor->drive();
}

IMPLEMENT_COMMAND(ActorStartDriving, 636)

void ActorStartDriving::setup()
{
    Vehicle *vehicle = script->targetCharacter()->getVehicle();
    if (vehicle)
        vehicle->startDriving();
}

IMPLEMENT_COMMAND(ActorStopDriving, 650)

void ActorStopDriving::setup()
{
    Character *actor = script->targetCharacter();
    Vehicle *vehicle = actor->getVehicle();
    if (vehicle) {
        actor->aiSetDestination(0);
        if (!vehicle->getDriver() || actor == vehicle->getDriver())
            vehicle->stopDriving();
    }
}

IMPLEMENT_COMMAND(ActorSetHijackable, 668)

void ActorSetHijackable::setup()
{
    script->findCharacter(actorName)->hijackable = hijackable;
}

void ActorSetHijackable::revert()
{
    script->findCharacter(actorName)->hijackable = !hijackable;
}

IMPLEMENT_COMMAND(ActorSetThrowable, 686)

void ActorSetThrowable::setup()
{
    script->findCharacter(actorName)->throwable = throwable;
}

void ActorSetThrowable::revert()
{
    script->findCharacter(actorName)->throwable = !throwable;
}

IMPLEMENT_COMMAND(ActorGetIn, 704)
IMPLEMENT_CONSTRUCTOR(ActorGetIn)

void ActorGetIn::skip()
{
    Character *actor = script->findCharacter(actorName);
    Vehicle *vehicle = script->findVehicle(vehicleName);
    if (!actor->isInVehicle()) {
        actor->seat = vehicle->getSeat(actor->door);
        actor->moveToVehicle(vehicle, actor->door == 0);
    }
}

void ActorGetIn::setup()
{
    Character *actor = script->findCharacter(actorName);
    Vehicle *vehicle = script->findVehicle(vehicleName);
    if (!actor->isInVehicle()) {
        actor->triggerEnterVehicle(true, vehicle, actor->door == 0);
        if (!actor->isCurrentPlayer())
            actor->unknown_840 = vehicle;
    }
    if (!actor->isCurrentPlayer())
        actor->unknown_61c = unknown_08 == 0;
    actor->setAssignedVehicleDoor(unknown_08, vehicle);
    actor->hijackable = unknown_0c;
    actor->throwable = unknown_14;
}

IMPLEMENT_COMMAND(ActorGetOut, 749)
IMPLEMENT_CONSTRUCTOR(ActorGetOut)

void ActorGetOut::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->isInVehicle()) {
        actor->getVehicle()->swapSeats(actor->seat, actor->getVehicle()->getSeat(unknown_08), true);
        actor->setAssignedVehicleDoor(unknown_08, 0);
        if (unknown_10)
            actor->moveOutOfVehicle();
        else
            actor->triggerExitVehicle(true, false);
    }
}

void ActorGetOut::skip()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->isInVehicle()) {
        actor->getVehicle()->swapSeats(actor->seat, actor->getVehicle()->getSeat(unknown_08), true);
        actor->setAssignedVehicleDoor(unknown_08, 0);
        actor->moveOutOfVehicle();
    }
}

IMPLEMENT_COMMAND(ActorDriveBad, 792)
IMPLEMENT_CONSTRUCTOR(ActorDriveBad)

void ActorDriveBad::suspend()
{
    CHudManager::getInstance()->showSpyGauge(false);
}

void ActorDriveBad::resume()
{
    CHudManager::getInstance()->showSpyGauge(true);
}

void ActorDriveBad::setup()
{
    speedTime = 0.0f;
    airTime = 0.0f;
    target = 0;
    health = 0;
    destroyedCount = 0;
    score = 1000.0f;
    wantedLevel = WantedLevelManager::instance()->level;
    CHudManager::getInstance()->useDriveBadBGInSpyGauge();
    CHudManager::getInstance()->showSpyGauge(true);
    ScriptManager *manager = ScriptManager::getInstance();
    manager->objectiveText = StoryManager::getInstance()->mission->getLastObjectiveText();
}

IMPLEMENT_COMMAND(ActorDriveRecklessly, 1052)
IMPLEMENT_CONSTRUCTOR(ActorDriveRecklessly)

void ActorDriveRecklessly::setup()
{
    script->findCharacter(actorName)->setDriveRecklessly(enable);
}

IMPLEMENT_COMMAND(ActorDriveTo, 1065)
IMPLEMENT_CONSTRUCTOR(ActorDriveTo)

void ActorDriveTo::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorDriveTo(%s, %s)\n", this, actorName.c_str(), targetName.c_str());
    Character *actor = script->findCharacter(actorName);
    actor->state |= Character::STATE_DRIVING;
    LevelObject *destination = script->findObject(targetName);
    if (destination)
        actor->aiSetDestination(destination);
}

void ActorDriveTo::skip()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i skipping ActorDriveTo(%s, %s)\n", this, actorName.c_str(), targetName.c_str());
    script->target->moveTo(script->targetCharacter()->destinationObject);
}

IMPLEMENT_COMMAND(ActorFlee, 1097)
IMPLEMENT_CONSTRUCTOR(ActorFlee)

void ActorFlee::setup()
{
    script->findCharacter(actorName)->flee(enable);
}

IMPLEMENT_COMMAND(ActorSail, 1110)

void ActorSail::setup()
{
    Character *actor = script->targetCharacter();
    actor->checkDestination();
    actor->drive();
}

IMPLEMENT_COMMAND(ActorSteerTowardDeepWater, 1122)

void ActorSteerTowardDeepWater::setup()
{
    script->targetCharacter()->steerTowardDeepWater();
}

IMPLEMENT_COMMAND(ActorAllowCatchup, 1133)
IMPLEMENT_CONSTRUCTOR(ActorAllowCatchup)

void ActorAllowCatchup::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorAllowCatchup(%s)\n", this, actorName.c_str());
    script->targetCharacter()->allowCatchup();
}

IMPLEMENT_COMMAND(ActorDriveWell, 1150)
IMPLEMENT_CONSTRUCTOR(ActorDriveWell)

void ActorDriveWell::setup()
{
    if (Player::s_player->getVehicle()) {
        Mission *mission = StoryManager::getInstance()->mission;
        Vehicle *vehicle = Player::s_player->getVehicle();
        mission->registerCondition(new (SOURCE_FILE, 1161, 1) MissionConditionDriveWell(vehicle, unknown_0c, unknown_08));
    }
}

IMPLEMENT_COMMAND(ActorApproachIntersection, 1177)
IMPLEMENT_CONSTRUCTOR(ActorApproachIntersection)

void ActorApproachIntersection::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorApproachIntersection(%s)\n", this, actorName.c_str());
    script->findCharacter(actorName)->slowToStop(unknown_08);
}

IMPLEMENT_COMMAND(ActorCorrectCrash, 1192)
IMPLEMENT_CONSTRUCTOR(ActorCorrectCrash)

void ActorCorrectCrash::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorCorrectCrash(%s)\n", this, actorName.c_str());
    script->findCharacter(actorName)->correctCrash();
}

IMPLEMENT_COMMAND(ActorStopForObject, 1208)
IMPLEMENT_CONSTRUCTOR(ActorStopForObject)

void ActorStopForObject::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorStopForObject(%s)\n", this, actorName.c_str());
    Character *actor = script->findCharacter(actorName);
    actor->stopForObject();
    if (actor->unknown_61e) {
        actor->triggerExitVehicle(false, false);
        actor->flee(true);
    }
}

IMPLEMENT_COMMAND(ActorOvertakeManeuver, 1229)

void ActorOvertakeManeuver::setup()
{
    script->findCharacter(actorName)->overtakeManeuver();
}

IMPLEMENT_COMMAND(ActorPitManeuver, 1239)
IMPLEMENT_CONSTRUCTOR(ActorPitManeuver)

void ActorPitManeuver::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorPitManeuver(%s)\n", this, actorName.c_str());
    script->findCharacter(actorName)->pitManeuver();
}

IMPLEMENT_COMMAND(ActorCutoffManeuver, 1255)
IMPLEMENT_CONSTRUCTOR(ActorCutoffManeuver)

void ActorCutoffManeuver::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorCutoffManeuver(%s)\n", this, actorName.c_str());
    script->findCharacter(actorName)->cutoffManeuver();
}

IMPLEMENT_COMMAND(ActorBumpManeuver, 1271)
IMPLEMENT_CONSTRUCTOR(ActorBumpManeuver)

void ActorBumpManeuver::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorBumpManeuver(%s)\n", this, actorName.c_str());
    script->findCharacter(actorName)->bumpManeuver();
}

IMPLEMENT_COMMAND(ActorCopStop, 1287)
IMPLEMENT_CONSTRUCTOR(ActorCopStop)

void ActorCopStop::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing ActorCopStop(%s)\n", this, actorName.c_str());
    script->findCharacter(actorName)->copStop();
}

IMPLEMENT_COMMAND(ActorWalkTo, 1303)
IMPLEMENT_CONSTRUCTOR(ActorWalkTo)

void ActorWalkTo::skip()
{
    Character *actor = script->findCharacter(actorName);
    LevelObject *destination = actor->destinationObject;
    actor->aiSetDestination(0);
    actor->moveTo(destination);
}

void ActorWalkTo::setup()
{
    Character *actor = script->findCharacter(actorName);
    LevelObject *destination = script->findObject(targetName);
    if (destination)
        actor->aiSetDestination(destination);
    actor->state &= ~0x900000ULL;
    actor->state |= 0x80000;
}

IMPLEMENT_COMMAND(ActorRunTo, 1335)
IMPLEMENT_CONSTRUCTOR(ActorRunTo)

void ActorRunTo::skip()
{
    LevelObject *actor = script->findObject(actorName);
    LevelObject *destination = script->findObject(targetName);
    actor->moveTo(destination);
}

void ActorRunTo::setup()
{
    Character *actor = script->findCharacter(actorName);
    LevelObject *destination = script->findObject(targetName);
    if (destination)
        actor->aiSetDestination(destination);
    actor->state &= ~0x880000ULL;
    actor->state |= 0x100000;
}

IMPLEMENT_COMMAND(ActorSetAnim, 1366)
IMPLEMENT_CONSTRUCTOR(ActorSetAnim)

void ActorSetAnim::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (ScriptManager::debugOn)
        glf::Console::Println("SETTING ANIM TO %i\n", animation);
    if (actor->isDead())
        return;
    actor->removeRandomAnimation();
    if (random)
        actor->setRandomAnimation(animation, 3);
    else
        actor->setAnimation(animation, speed, 125, Character::onAnimationEnd, false);
}

IMPLEMENT_COMMAND(ActorSetAnim2, 1392)
IMPLEMENT_CONSTRUCTOR(ActorSetAnim2)

void ActorSetAnim2::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (!actor->isDead()) {
        actor->setAnimation(firstAnimation, 1.0f, 125, Character::onAnimationEnd, false);
        actor->setNextAnimation(animation, 1.0f, 125, Character::onAnimationEnd);
    }
}

void ActorSetAnim2::skip()
{
    Character *actor = script->findCharacter(actorName);
    if (!actor->isDead())
        actor->setAnimation(animation, 1.0f, 125, Character::onAnimationEnd, false);
}

IMPLEMENT_COMMAND(ActorSetMood, 1418)
IMPLEMENT_CONSTRUCTOR(ActorSetMood)

void ActorSetMood::setup()
{
    Character *actor = script->findCharacter(actorName);
    AnimationManager *manager = AnimationManager::instance();
    manager->switchAnimations(*actor, actor->animations, manager->getAnimationSet(animationSet));
}

IMPLEMENT_COMMAND(ActorSetWeapon, 1433)
IMPLEMENT_CONSTRUCTOR(ActorSetWeapon)

void ActorSetWeapon::setup()
{
    Character *actor = script->findCharacter(actorName);
    previousWeapon = actor->getWeapon()->getWeaponType();
    if (weapon > 0) {
        setWeapon(actor, weapon);
    } else if (weapon == 0) {
        setWeapon(actor, 1);
        WeaponManager::getInstance()->lockAllWeapons(*actor->weaponInfos);
    } else {
        removeWeapon(actor, -weapon);
    }
}

void ActorSetWeapon::skipInGame()
{
    Character *actor = static_cast<Character *>(ScriptManager::getInstance()->findObject(actorName));
    if (actor && actor->isEnabled()) {
        previousWeapon = actor->getWeapon()->getWeaponType();
        if (weapon > 0) {
            setWeapon(actor, weapon);
        } else if (weapon == 0) {
            setWeapon(actor, 1);
            WeaponManager::getInstance()->lockAllWeapons(*actor->weaponInfos);
        } else {
            removeWeapon(actor, -weapon);
        }
    }
}

void ActorSetWeapon::removeWeapon(Character *actor, int removed)
{
    if (actor->isPlayer() && removed != 1) {
        WeaponManager::getInstance()->lockWeapon(removed, *actor->weaponInfos);
        actor->leaveCombat();
    }
    restorePreviousWeapon(actor, removed);
    actor->lowerWeapon(true);
}

void ActorSetWeapon::restorePreviousWeapon(Character *actor, int removed)
{
    int previous = actor->getPreviousWeapon();
    if (previous == -1)
        setWeapon(actor, 1);
    else if (actor->getWeapon()->getWeaponType() == removed)
        setWeapon(actor, previous);
    actor->setPreviousWeapon(-1);
}

void ActorSetWeapon::revert()
{
    Character *actor = script->findCharacter(actorName);
    if (actor) {
        int weaponClass = WeaponManager::getInstance()->getWeaponClass(previousWeapon);
        if (WeaponManager::getInstance()->getCurrentlyEquippedWeapon(weaponClass))
            actor->setWeapon(previousWeapon);
    }
}

void ActorSetWeapon::setWeapon(Character *actor, int index)
{
    if (actor->getPreviousWeapon() == -1) {
        if (actor->isPlayer()) {
            if (!actor->getWeapon()->isVehicleMounted())
                actor->setPreviousWeapon(actor->getWeapon()->getWeaponType());
        } else {
            actor->setPreviousWeapon(actor->weaponIndex);
        }
    }
    if (actor->isPlayer()) {
        WeaponManager *manager = WeaponManager::getInstance();
        Weapon *selected = manager->getWeaponInList(index, *actor->weaponInfos);
        if (unknown_08 > 0) {
            int ammo = manager->getAmmo(selected->getAmmoType(), *actor->weaponInfos);
            int clipSize = selected->getClipSize();
            if (ammo < unknown_08 * clipSize)
                manager->setAmmo(selected->getAmmoType(), unknown_08 * clipSize, *Player::s_player->weaponInfos);
        }
        static_cast<Player *>(actor)->addWeapon(index, true);
    } else {
        actor->weaponIndex = index;
        actor->setWeapon(index);
    }
}

IMPLEMENT_COMMAND(ActorShutdown, 1575)
IMPLEMENT_CONSTRUCTOR(ActorShutdown)

void ActorShutdown::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->hasState(Character::STATE_IN_VEHICLE) && actor->hasState(Character::STATE_DRIVING))
        actor->getVehicle()->brake(1.0f);
}

IMPLEMENT_COMMAND(ActorSpyTarget, 1591)
IMPLEMENT_CONSTRUCTOR(ActorSpyTarget)

void ActorSpyTarget::setup()
{
    LevelObject *spied = script->findObject(targetName);
    Mission *mission = StoryManager::getInstance()->mission;
    mission->registerCondition(new (SOURCE_FILE, 1601, 1) MissionConditionStayBetween(spied, minimum, maximum));
}

IMPLEMENT_COMMAND(ActorStayWithin, 1604)
IMPLEMENT_CONSTRUCTOR(ActorStayWithin)

void ActorStayWithin::setup()
{
    LevelObject *actor = script->findObject(actorName);
    Mission *mission = StoryManager::getInstance()->mission;
    mission->registerCondition(new (SOURCE_FILE, 1614, 1)
        MissionConditionStayWithin(actor, minimum, unknown_18, maximum, unknown_10, unknown_14));
}

IMPLEMENT_COMMAND(ActorArrestTarget, 1617)
IMPLEMENT_CONSTRUCTOR(ActorArrestTarget)

void ActorArrestTarget::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor && actor->target && actor->target->isCharacter()) {
        static_cast<Character *>(actor->target)->setBusted(true);
        actor->playSFX(14);
    }
}

IMPLEMENT_COMMAND(ActorSetBusted, 1634)
IMPLEMENT_CONSTRUCTOR(ActorSetBusted)

void ActorSetBusted::setup()
{
    script->findCharacter(actorName)->setBusted(busted);
}

IMPLEMENT_COMMAND(ActorInteractWithVehicle, 1647)

void ActorInteractWithVehicle::setup()
{
    Character *actor = script->findCharacter(actorName);
    Vehicle *vehicle = script->findVehicle(vehicleName);
    switch (action) {
    case 12:
        actor->openVehicleDoor(vehicle);
        break;
    case 13:
        actor->closeVehicleDoor(vehicle);
        break;
    case 14:
        actor->forceVehicleDoor(vehicle, actor->door);
        break;
    case 15:
        actor->initializeEnterVehicle(false);
        actor->startEnterVehicle(vehicle, actor->door);
        break;
    case 16:
        actor->endEnterVehicle(vehicle, actor->door);
        break;
    case 17:
        actor->initializeExitVehicle(false);
        actor->startExitVehicle(vehicle);
        break;
    case 18:
        actor->endExitVehicle();
        actor->finalizeExitVehicle(false);
        break;
    case 19:
        actor->initializeExitVehicle(false);
        actor->startEjectVehicle(vehicle);
        break;
    case 20:
        actor->endEjectVehicle();
        actor->finalizeExitVehicle(false);
        break;
    case 21:
        actor->initializeExitVehicle(false);
        actor->startThrownOutVehicle(vehicle);
        break;
    case 22:
        actor->endThrownOutVehicle();
        actor->finalizeExitVehicle(false);
        break;
    case 23:
        actor->startThrowOutOfVehicle(vehicle, actor->door);
        break;
    case 24:
        actor->endThrowOutOfVehicle(vehicle, actor->door);
        break;
    case 25:
        actor->startPushOutOfVehicle(vehicle, actor->door);
        break;
    case 26:
        actor->endPushOutOfVehicle(vehicle, actor->door);
        break;
    case 27:
        actor->finalizeEnterVehicle(false);
        break;
    }
}

IMPLEMENT_COMMAND(ActorWaitAndSet, 1716)
ActorWaitAndSet::ActorWaitAndSet(Script *owner) : ScriptCommand<Data::ActorWaitAndSet>(owner), timer(-9999) {}

void ActorWaitAndSet::setup()
{
    if (timer == -9999)
        timer = delay;
    timer -= static_cast<unsigned int>(GS3DStuff::s_dt);
    if (ScriptManager::debugOn)
        glf::Console::Println("TIME LEFT %i\n", timer);
    if (timer > 0)
        return;
    if (ScriptManager::debugOn)
        glf::Console::Println("RESET !!!\n");
    script->target->setProperty(property, value);
    timer = -9999;
}

IMPLEMENT_COMMAND(ActorWaitCurrentAnimAndSet, 1740)
IMPLEMENT_CONSTRUCTOR(ActorWaitCurrentAnimAndSet)

void ActorWaitCurrentAnimAndSet::setup()
{
    Character *actor = script->targetCharacter();
    if (subAnimation) {
        if (actor->unknown_4a6) {
            if (ScriptManager::debugOn)
                glf::Console::Println("ANIM ENDED !!!\n");
            actor->setProperty(property, value);
            actor->updateSubAnimation();
        }
    } else if (actor->unknown_47e) {
        if (ScriptManager::debugOn)
            glf::Console::Println("ANIM ENDED !!!\n");
        actor->setProperty(property, value);
    }
}

IMPLEMENT_COMMAND(ActorDown, 1769)

void ActorDown::setup()
{
}

IMPLEMENT_COMMAND(ActorStunned, 1776)
IMPLEMENT_CONSTRUCTOR(ActorStunned)

void ActorStunned::setup()
{
    unsigned int stunTime = script->targetCharacter()->stunTime;
    if (Application::s_application->device->timer->getTime() >= stunTime + 2000)
        script->targetCharacter()->stunTime = 0;
}

IMPLEMENT_COMMAND(ActorRaiseWeapon, 1793)
IMPLEMENT_CONSTRUCTOR(ActorRaiseWeapon)

void ActorRaiseWeapon::setup()
{
    script->findCharacter(actorName)->drawWeapon();
}

IMPLEMENT_COMMAND(ActorLowerWeapon, 1808)
IMPLEMENT_CONSTRUCTOR(ActorLowerWeapon)

void ActorLowerWeapon::setup()
{
    script->findCharacter(actorName)->leaveCombat();
}

IMPLEMENT_COMMAND(ActorMeleeReset, 1823)

void ActorMeleeReset::setup()
{
    script->findCharacter(actorName)->meleeReset();
}

IMPLEMENT_COMMAND(ActorMeleeHit, 1833)

void ActorMeleeHit::setup()
{
    script->findCharacter(actorName)->meleeHit();
}

IMPLEMENT_COMMAND(ActorMeleeKick, 1843)

void ActorMeleeKick::setup()
{
    script->findCharacter(actorName)->meleeKick();
}

IMPLEMENT_COMMAND(ActorMeleeAttack, 1853)
IMPLEMENT_CONSTRUCTOR(ActorMeleeAttack)

void ActorMeleeAttack::setup()
{
    script->findCharacter(actorName)->meleeAttack();
}

IMPLEMENT_COMMAND(ActorShoot, 1868)
IMPLEMENT_CONSTRUCTOR(ActorShoot)

void ActorShoot::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->getWeapon()->isGrenade())
        actor->useGrenade();
    else
        actor->shoot(actor->getWeapon());
    actor->setAimingTimer();
}

IMPLEMENT_COMMAND(ActorStopShooting, 1891)
IMPLEMENT_CONSTRUCTOR(ActorStopShooting)

void ActorStopShooting::setup()
{
    script->findCharacter(actorName)->stopShooting();
}

IMPLEMENT_COMMAND(ActorReload, 1906)
IMPLEMENT_CONSTRUCTOR(ActorReload)

void ActorReload::setup()
{
    script->findCharacter(actorName)->reloadWeapon();
}

IMPLEMENT_COMMAND(ActorReloadWeapon, 1921)
IMPLEMENT_CONSTRUCTOR(ActorReloadWeapon)

void ActorReloadWeapon::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (!actor->isCurrentPlayer() && actor->getWeapon()) {
        actor->getWeapon()->reload(actor->weaponInfos);
        if (actor->getWeapon()->getWeaponType() == 33 || actor->getWeapon()->getWeaponType() == 34
            || actor->getWeapon()->getWeaponType() == 28 || actor->getWeapon()->getWeaponType() == 29
            || actor->getWeapon()->getWeaponType() == 30)
            actor->getWeapon()->reloadProjectile(actor->weaponInfos);
    }
}

IMPLEMENT_COMMAND(ActorEquipWeapon, 1947)
IMPLEMENT_CONSTRUCTOR(ActorEquipWeapon)

void ActorEquipWeapon::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->isPlayer()) {
        static_cast<Player *>(actor)->equipBestWeapon();
    } else {
        actor->setWeapon(actor->weaponIndex);
        actor->equipWeapon(actor->getWeapon(), true, true);
    }
}

IMPLEMENT_COMMAND(ActorEquipMeleeWeapon, 1970)
IMPLEMENT_CONSTRUCTOR(ActorEquipMeleeWeapon)

void ActorEquipMeleeWeapon::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->isPlayer()) {
        static_cast<Player *>(actor)->equipBestMeleeWeapon();
    } else {
        int index = actor->weaponIndex;
        Weapon *weapon = WeaponManager::getInstance()->getWeaponInList(index, *actor->weaponInfos);
        if (actor->unknown_8e3)
            actor->setWeapon(5);
        else if (weapon->isMelee() || (actor->unknown_8e2 && weapon->isUseableInMelee()))
            actor->setWeapon(index);
        else
            actor->setWeapon(1);
        actor->equipWeapon(actor->getWeapon(), true, true);
    }
}

IMPLEMENT_COMMAND(ActorUnequipWeapon, 2009)
IMPLEMENT_CONSTRUCTOR(ActorUnequipWeapon)

void ActorUnequipWeapon::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->isPlayer()) {
        actor->setWeapon(1);
    } else {
        actor->setWeapon(1);
        actor->equipWeapon(actor->getWeapon(), true, true);
    }
}

IMPLEMENT_COMMAND(ActorCombat, 2032)
IMPLEMENT_CONSTRUCTOR(ActorCombat)

void ActorCombat::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (!actor->target)
        actor->setProperty(5, 0);
}

IMPLEMENT_COMMAND(ActorRun, 2050)
IMPLEMENT_CONSTRUCTOR(ActorRun)

void ActorRun::setup()
{
    script->findObject(actorName)->setProperty(153, 1);
}

IMPLEMENT_COMMAND(ActorWalk, 2065)
IMPLEMENT_CONSTRUCTOR(ActorWalk)

void ActorWalk::setup()
{
    LevelObject *actor = script->findObject(actorName);
    actor->setProperty(153, 0);
    actor->setProperty(154, 1);
}

IMPLEMENT_COMMAND(ActorStop, 2081)
IMPLEMENT_CONSTRUCTOR(ActorStop)

void ActorStop::setup()
{
    script->findCharacter(actorName)->state &= ~Character::STATE_MOVEMENT;
}

IMPLEMENT_COMMAND(ActorMoveCovered, 2099)

void ActorMoveCovered::setup()
{
    script->targetCharacter()->move(angle * DEGREES_TO_RADIANS, speed);
}

IMPLEMENT_COMMAND(ActorFaceTarget, 2109)

void ActorFaceTarget::setup()
{
}

IMPLEMENT_COMMAND(ActorAimTarget, 2126)

void ActorAimTarget::setup()
{
    script->findCharacter(actorName)->setAimingTimer();
}

IMPLEMENT_COMMAND(ActorSearchForWanted, 2134)
IMPLEMENT_CONSTRUCTOR(ActorSearchForWanted)

void ActorSearchForWanted::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->target)
        actor->setDestination(actor->target->GetPosition(), 100, true, false, false);
}

IMPLEMENT_COMMAND(ActorGuard, 2153)
IMPLEMENT_CONSTRUCTOR(ActorGuard)

void ActorGuard::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (ScriptManager::getInstance()->isInCinematic())
        return;
    if (actor->canDetectTarget(Player::s_player) && actor->canSeeTarget(Player::s_player))
        actor->target = Player::s_player;
    else if (actor->target && actor->target->isCharacter() && !actor->canSeeTarget(actor->target))
        actor->target = 0;
}

IMPLEMENT_COMMAND(ActorWaitGetIn, 2179)
IMPLEMENT_CONSTRUCTOR(ActorWaitGetIn)

void ActorWaitGetIn::setup()
{
    script->target = script->findObject(actorName);
    waiting = true;
}

bool ActorWaitGetIn::update(int elapsed)
{
    Character *actor = script->targetCharacter();
    script->findObject(vehicleName);
    if (waiting) {
        waiting = false;
        return false;
    }
    return actor->isInVehicle();
}

void ActorWaitGetIn::skip()
{
    Character *actor = script->targetCharacter();
    Vehicle *vehicle = script->findVehicle(vehicleName);
    vehicle->closeAllDoors();
    if (!actor->isInVehicle()) {
        actor->reparentToWorld(true);
        actor->seat = vehicle->getSeat(actor->door);
        actor->moveToVehicle(vehicle, actor->door == 0);
    }
}

IMPLEMENT_COMMAND(ActorWaitGetOut, 2221)
IMPLEMENT_CONSTRUCTOR(ActorWaitGetOut)

void ActorWaitGetOut::setup()
{
    script->target = script->findObject(actorName);
    waiting = true;
}

void ActorWaitGetOut::skip()
{
    Character *actor = script->targetCharacter();
    if (actor->isInVehicle()) {
        actor->getVehicle()->swapSeats(actor->seat, actor->getVehicle()->getSeat(actor->door), true);
        actor->setAssignedVehicleDoor(actor->door, 0);
        actor->moveOutOfVehicle();
    }
}

bool ActorWaitGetOut::update(int elapsed)
{
    Character *actor = script->targetCharacter();
    if (waiting) {
        waiting = false;
        return false;
    }
    return !(actor->isInVehicle() || actor->hasState(0x80000000ULL) || actor->hasState(0x100000000ULL)
             || actor->hasState(0x400000000ULL) || actor->unknown_620)
        || actor->isDead();
}

IMPLEMENT_COMMAND(ActorWaitStop, 2260)
IMPLEMENT_CONSTRUCTOR(ActorWaitStop)

void ActorWaitStop::setup()
{
    script->target = script->findObject(actorName);
    waiting = true;
}

bool ActorWaitStop::update(int elapsed)
{
    Character *actor = script->targetCharacter();
    if (waiting) {
        waiting = false;
        return false;
    }
    return isStopped(actor);
}

void ActorWaitStop::skip()
{
    Character *actor = script->targetCharacter();
    if (actor->destinationObject) {
        actor->moveTo(actor->destinationObject);
        actor->aiSetDestination(0);
    }
}

bool ActorWaitStop::isStopped(Character *actor)
{
    if (actor->isDead())
        return true;
    if (actor->isCurrentPlayer()) {
        if (actor->unknown_914 && actor->getProperty(120)) {
            if (actor->isStopped() && !actor->hasNextWaypoint()) {
                actor->clearFollowPath();
                actor->move(0.0f, 0.0f);
                actor->setProperty(75, 0);
            }
        }
        return actor->isStopped();
    }
    bool stopped = false;
    if (actor->unknown_914) {
        if (!actor->unknown_918 && actor->isStopped() && !actor->hasNextWaypoint())
            stopped = true;
    } else if (!actor->unknown_918 && actor->isStopped()
        && (!actor->hasDestination() || actor->hasReachedDestination())) {
        stopped = true;
    }
    if (actor->isInVehicle() && stopped && actor->hasState(Character::STATE_DRIVING)) {
        actor->brake(1.0f);
        return actor->getVehicle()->getSpeed() < 1.0f;
    }
    return stopped;
}

IMPLEMENT_COMMAND(ActorTakeCover, 2347)

void ActorTakeCover::setup()
{
    script->targetCharacter()->takeCover(unknown_08);
}

IMPLEMENT_COMMAND(ActorLeaveCover, 2357)

void ActorLeaveCover::setup()
{
    script->targetCharacter()->leaveCover(unknown_08);
}

IMPLEMENT_COMMAND(ActorSneakFrom, 2367)
IMPLEMENT_CONSTRUCTOR(ActorSneakFrom)

void ActorSneakFrom::revert()
{
    StoryManager::getInstance()->mission->removeCondition(condition);
}

void ActorSneakFrom::setup()
{
    Character *actor = script->findCharacter(actorName);
    condition = new (SOURCE_FILE, 2377, 1) MissionConditionSneakFrom(actor, unknown_08, unknown_09);
    StoryManager::getInstance()->mission->registerCondition(condition);
}

IMPLEMENT_COMMAND(ActorCanFight, 2386)

void ActorCanFight::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->canFight = canFight;
    actor->canFightPlayer = canFightPlayer;
}

IMPLEMENT_COMMAND(ActorCanCombatMove, 2395)

void ActorCanCombatMove::setup()
{
    script->findCharacter(actorName)->canCombatMove = enable;
}

IMPLEMENT_COMMAND(ActorCanUseVehiclesInCombat, 2403)

void ActorCanUseVehiclesInCombat::setup()
{
    script->findCharacter(actorName)->canUseVehiclesInCombat = enable;
}

IMPLEMENT_COMMAND(ActorCanUseCoversInCombat, 2411)

void ActorCanUseCoversInCombat::setup()
{
    script->findCharacter(actorName)->canUseCoversInCombat = enable;
}

IMPLEMENT_COMMAND(ActorCanGetOut, 2419)

void ActorCanGetOut::setup()
{
    script->findCharacter(actorName)->canGetOut = enable;
}

IMPLEMENT_COMMAND(ActorSetScriptedBehavior, 2427)
IMPLEMENT_CONSTRUCTOR(ActorSetScriptedBehavior)

void ActorSetScriptedBehavior::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->setProperty(120, unknown_14);
    actor->behaviorScript = scriptID;
    actor->unknown_902 = unknown_08;
}

void ActorSetScriptedBehavior::revert()
{
    Character *actor = script->findCharacter(actorName);
    actor->setProperty(120, !unknown_14);
    actor->behaviorScript = -1;
    actor->unknown_902 = false;
}

IMPLEMENT_COMMAND(ActorActivateScriptedBehaviorScript, 2459)
IMPLEMENT_CONSTRUCTOR(ActorActivateScriptedBehaviorScript)

void ActorActivateScriptedBehaviorScript::setup()
{
    int scriptID = script->findCharacter(actorName)->behaviorScript;
    if (scriptID >= 0)
        ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->run();
}

void ActorActivateScriptedBehaviorScript::revert()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->behaviorScript >= 0)
        ScriptManager::getInstance()->getScript(actor->behaviorScript, Script::TYPE_MISSION)->lock();
}

IMPLEMENT_COMMAND(ActorSetPath, 2485)

void ActorSetPath::skip()
{
    Character *actor = script->findCharacter(actorName);
    actor->clearFollowPath();
    actor->aiSetDestination(0);
}

void ActorSetPath::revert()
{
    Character *actor = script->findCharacter(actorName);
    actor->clearFollowPath();
    actor->aiSetDestination(0);
}

void ActorSetPath::setup()
{
    Character *actor = script->findCharacter(actorName);
    const Path *path = static_cast<const Path *>(script->findObject(pathName));
    actor->aiSetDestination(0);
    if (path) {
        actor->setFollowPath(path, unknown_09, unknown_10, unknown_08, 0, unknown_18);
        if (actor->hasState(Character::STATE_IN_VEHICLE) && !actor->seat)
            actor->state |= Character::STATE_DRIVING;
    } else {
        actor->clearFollowPath();
    }
}

IMPLEMENT_COMMAND(ActorSetPathDestination, 2531)

void ActorSetPathDestination::setup()
{
    Character *actor = script->targetCharacter();
    if (pause)
        actor->pauseFollowPath();
    else
        actor->resumeFollowPath();
}

IMPLEMENT_COMMAND(ActorSetGuard, 2548)

void ActorSetGuard::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->setGuard(unknown_0c, unknown_10);
    if (unknown_08 != -1.0f)
        actor->unknown_940 = unknown_08;
}

IMPLEMENT_COMMAND(ActorSetDetectionRadius, 2562)

void ActorSetDetectionRadius::setup()
{
    script->findCharacter(actorName)->detectionRadius = radius;
}

IMPLEMENT_COMMAND(ActorTurnToward, 2572)

void ActorTurnToward::setup()
{
    Character *actor = script->targetCharacter();
    if (unknown_08 == 6) {
        if (!actor->unknown_9c0) {
            if (actor->followTarget)
                actor->setTurnTowardPoint(actor->followTarget->GetPosition());
            else if (actor->unknown_934 > 0.0f)
                actor->SetRotation(glitch::core::quaternion(actor->unknown_930->GetRotation()));
        }
    } else {
        LevelObject *object = script->findObject(unknown_08);
        if (object)
            actor->setTurnTowardPoint(object->GetPosition());
    }
}

IMPLEMENT_COMMAND(ActorSetInTurret, 2604)
IMPLEMENT_CONSTRUCTOR(ActorSetInTurret)

void ActorSetInTurret::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("ActorSetInTurret::setup() %s\n", actorName.c_str());
    Character *actor = script->findCharacter(actorName);
    LevelObject *turret = script->findObject(turretName);
    actor->state |= 0x4000000;
    actor->moveTo(turret);
    if (actor->isCurrentPlayer() && static_cast<Player *>(actor)->unknown_b8c)
        actor->parkVehicle(turret->GetPosition(), false);
}

IMPLEMENT_COMMAND(ActorRequestToken, 2627)

void ActorRequestToken::setup()
{
    Character *actor = script->targetCharacter();
    if (!actor->isCurrentPlayer())
        actor->requestCombatToken();
}

IMPLEMENT_COMMAND(ActorRelinquishToken, 2640)

void ActorRelinquishToken::setup()
{
    script->targetCharacter()->relinquishCombatToken();
}

IMPLEMENT_COMMAND(ActorSetFaction, 2650)

void ActorSetFaction::setup()
{
    script->findCharacter(actorName)->faction = faction;
}

IMPLEMENT_COMMAND(ActorSetMoveAnimation, 2660)

void ActorSetMoveAnimation::setup()
{
    script->targetCharacter()->setMoveAnimation(speed * 0.001f, loop);
}

IMPLEMENT_COMMAND(ActorGetInCover, 2670)

void ActorGetInCover::revert()
{
    inCover = !inCover;
    setup();
    inCover = !inCover;
}

void ActorGetInCover::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->setProperty(147, inCover);
    if (!actor->isPlayer())
        actor->setProperty(96, inCover);
}

IMPLEMENT_COMMAND(ActorSetMinimumRange, 2692)

void ActorSetMinimumRange::setup()
{
    script->findCharacter(actorName)->minimumRange = range;
}

void ActorSetMinimumRange::revert()
{
    script->findCharacter(actorName)->minimumRange = 0;
}

IMPLEMENT_COMMAND(VehicleDestroy, 2714)
IMPLEMENT_CONSTRUCTOR(VehicleDestroy)

void VehicleDestroy::setup()
{
    LevelObject *vehicle = script->findObject(vehicleName);
    script->target = vehicle;
}

void VehicleDestroy::skip()
{
    static_cast<Vehicle *>(script->target)->explode(false, false);
}

bool VehicleDestroy::update(int elapsed)
{
    static_cast<Vehicle *>(script->target)->explode(unknown_09, unknown_08);
    return true;
}

IMPLEMENT_COMMAND(VehicleEnableRadio, 2742)
IMPLEMENT_CONSTRUCTOR(VehicleEnableRadio)

void VehicleEnableRadio::setup()
{
    if (Player::s_player->getVehicle() && !(CHudManager::getInstance()->radioDisplay->flags & 1)) {
        if (enable) {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        } else {
            SoundManager::getInstance()->stopRadio();
        }
    }
}

void VehicleEnableRadio::revert()
{
    if (Player::s_player->getVehicle() && !(CHudManager::getInstance()->radioDisplay->flags & 1)) {
        if (enable) {
            SoundManager::getInstance()->stopRadio();
        } else {
            SoundManager::getInstance()->playRadio(-1);
            Player::s_player->getVehicle()->s_radioOn = true;
        }
    }
}

IMPLEMENT_COMMAND(VehicleSetSpeed, 2781)
IMPLEMENT_CONSTRUCTOR(VehicleSetSpeed)

void VehicleSetSpeed::setup()
{
    Vehicle *vehicle = script->findVehicle(vehicleName);
    if (vehicle) {
        float targetSpeed = speed * 1000.0f / 3600.0f;
        vehicle->controlFlags &= ~Vehicle::CONTROL_SPEED_SET;
        vehicle->setTargetSpeed(targetSpeed, false);
        vehicle->targetSpeed = targetSpeed;
        vehicle->controlFlags |= Vehicle::CONTROL_SPEED_SET;
    }
}

IMPLEMENT_COMMAND(VehicleChasePlayer, 2801)
IMPLEMENT_CONSTRUCTOR(VehicleChasePlayer)

void VehicleChasePlayer::revert()
{
    GameObjectManager::sGom.disable(script->findObject(driverName), false);
}

void VehicleChasePlayer::setup()
{
    Character *driver = script->findCharacter(driverName);
    Vehicle *vehicle = script->findVehicle(vehicleName);
    Player *player = Player::s_player;
    if (!driver->isEnabled()) {
        driver->enable();
        driver->moveToVehicle(vehicle, true);
    }
    driver->aiSetDestination(0);
    driver->setAttacked(player, true);
    driver->target = player;
    driver->setFollowTarget(0);
    driver->setProperty(155, 1);
    driver->setProperty(87, 1);
    driver->setDriveRecklessly(true);
}

IMPLEMENT_COMMAND(VehicleSetLock, 2840)
IMPLEMENT_CONSTRUCTOR(VehicleSetLock)

void VehicleSetLock::revert()
{
    ScriptManager::getInstance()->setLockedVehicle(0);
}

void VehicleSetLock::setup()
{
    if (locked) {
        Vehicle *vehicle = script->findVehicle(vehicleName);
        ScriptManager::getInstance()->setLockedVehicle(vehicle);
    } else {
        ScriptManager::getInstance()->setLockedVehicle(0);
    }
}

IMPLEMENT_COMMAND(VehicleBounce, 2867)
IMPLEMENT_CONSTRUCTOR(VehicleBounce)

void VehicleBounce::setup()
{
    Vehicle *vehicle = script->findVehicle(vehicleName);
    for (int i = 0; i < vehicle->getWheelCount(); i++) {
        Wheel *wheel = vehicle->getWheel(i);
        if (i < vehicle->getWheelCount() / 2)
            wheel->bounce = frontBounce;
        else
            wheel->bounce = rearBounce;
    }
}

IMPLEMENT_COMMAND(VehicleLockDoors, 2885)
IMPLEMENT_CONSTRUCTOR(VehicleLockDoors)

void VehicleLockDoors::setup()
{
    script->findObject(vehicleName)->flags |= LevelObject::FLAG_DOORS_LOCKED;
}

void VehicleLockDoors::revert()
{
    script->findObject(vehicleName)->flags &= ~LevelObject::FLAG_DOORS_LOCKED;
}

IMPLEMENT_COMMAND(VehicleUnlockDoors, 2908)
IMPLEMENT_CONSTRUCTOR(VehicleUnlockDoors)

void VehicleUnlockDoors::setup()
{
    script->findObject(vehicleName)->flags &= ~LevelObject::FLAG_DOORS_LOCKED;
}

IMPLEMENT_COMMAND(CamDefault, 2929)
IMPLEMENT_CONSTRUCTOR(CamDefault)

void CamDefault::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CamDefault(%i)\n", this, blendTime);
    CameraManager::getInstance()->target = 0;
    Vehicle *vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->isEnabled() && Player::s_player->isInVehicle()) {
        if (GameObjectManager::sGom.types[vehicle->id].kind == TypeInfo::KIND_BOAT
            || GameObjectManager::isAirplane(vehicle->id))
            CameraManager::getInstance()->enterMode(2, vehicle, blendTime / 1000.0f, 0);
        else if (GameObjectManager::isJetpack(vehicle->id))
            CameraManager::getInstance()->enterMode(7, vehicle, blendTime / 1000.0f, 0);
        else
            CameraManager::getInstance()->enterMode(1, vehicle, blendTime / 1000.0f, 0);
    } else {
        CameraManager::getInstance()->enterMode(0, Player::s_player, blendTime / 1000.0f, 0);
    }
}

void CamDefault::skip()
{
    CameraManager::getInstance()->target = 0;
    Vehicle *vehicle = Player::s_player->getVehicle();
    if (vehicle && vehicle->isEnabled() && Player::s_player->isInVehicle()) {
        if (GameObjectManager::sGom.types[vehicle->id].kind == TypeInfo::KIND_BOAT)
            CameraManager::getInstance()->enterMode(2, vehicle, 0.0f, 0);
        else if (GameObjectManager::isJetpack(vehicle->id))
            CameraManager::getInstance()->enterMode(7, vehicle, blendTime / 1000.0f, 0);
        else
            CameraManager::getInstance()->enterMode(1, vehicle, 0.0f, 0);
    } else {
        CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
    }
}

IMPLEMENT_COMMAND(CamSet, 2988)
IMPLEMENT_CONSTRUCTOR(CamSet)

void CamSet::skip()
{
    CameraTarget *camera = static_cast<CameraTarget *>(script->target);
    CameraManager::getInstance()->target = camera;
    CameraManager::getInstance()->enterMode(3, 0, 0.0f, 0);
}

void CamSet::setup()
{
    LevelObject *object = script->findObject(cameraName);
    script->target = object;
    CameraTarget *camera = static_cast<CameraTarget *>(script->target);
    camera->unknown_d0 = unknown_0c;
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CamSet(%s, %i)\n", this, camera->name.c_str(), blendTime);
    LevelObject *target = script->findObject(targetName);
    CameraManager::getInstance()->target = camera;
    CameraManager::getInstance()->enterMode(3, target, blendTime / 1000.0f, 0);
}

IMPLEMENT_COMMAND(CamToggleSniperScope, 3018)
IMPLEMENT_CONSTRUCTOR(CamToggleSniperScope)

void CamToggleSniperScope::setup()
{
    CHudManager::getInstance()->toggleSnipingScope(enable);
}

IMPLEMENT_COMMAND(ControlsSetLock, 3034)

static inline bool isSameObject(const LevelObject *left, const LevelObject *right)
{
    return left == right;
}

void ControlsSetLock::setup()
{
    if (isSameObject(Player::s_player, script->target) || !script->target) {
        if (locked) {
            glf::Console::Println("LOCKING FROM SCRIPT...\n");
            Application::s_application->controlManager->lock();
        } else {
            glf::Console::Println("UNLOCKING FROM SCRIPT...\n");
            Application::s_application->controlManager->unlock();
        }
    }
}

IMPLEMENT_COMMAND(CineStart, 3057)
IMPLEMENT_CONSTRUCTOR(CineStart)

bool CineStart::needCleanUp(LevelObject *object)
{
    return object->isCharacter();
}

void CineStart::setup()
{
    ScriptManager::s_useSnipingTransition = useSnipingTransition;
    Player::s_player->setProperty(120, 1);
}

bool CineStart::canStartCinematic()
{
    return !Application::s_application->controlManager->isInTransition();
}

bool CineStart::update(int elapsed)
{
    if (!canStartCinematic())
        return false;
    GameObjectManager::sGom.testGameObjects(0, needCleanUp, cleanUp);
    checkVehicleForQuickFix();
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CineStart()\n", this);
    ScriptManager::getInstance()->setState(ScriptManager::STATE_UNKNOWN_1);
    script->unknown_28 = true;
    return true;
}

void CineStart::cleanUp(LevelObject *object)
{
    if (object->isCharacter()) {
        Character *actor = static_cast<Character *>(object);
        LevelObject *followed = actor->followTarget;
        if (Player::s_player == followed && !actor->isActor()) {
            actor->flags &= ~LevelObject::FLAG_UNKNOWN_80;
            actor->hide(true);
        }
        actor->aiSetDestination(0);
        actor->target = 0;
        actor->setProperty(146, 0);
        actor->setProperty(145, 0);
    }
}

IMPLEMENT_COMMAND(CineStop, 3119)
IMPLEMENT_CONSTRUCTOR(CineStop)

void CineStop::skip()
{
    ScriptManager::getInstance()->setState(ScriptManager::STATE_STOPPING);
    ScriptManager::getInstance()->setState(ScriptManager::STATE_NONE);
}

bool CineStop::needCleanUp(LevelObject *object)
{
    return object->isCharacter();
}

bool CineStop::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CineStop()\n", this);
    return ScriptManager::getInstance()->state == ScriptManager::STATE_NONE;
}

void CineStop::setup()
{
    if (ScriptManager::getInstance()->state == ScriptManager::STATE_UNKNOWN_2) {
        script->unknown_28 = false;
        ScriptManager::getInstance()->setState(ScriptManager::STATE_STOPPING);
    }
    Player::s_player->setProperty(120, 0);
    if (Player::s_player->hasDestination())
        Player::s_player->clearGoto();
    GameObjectManager::sGom.testGameObjects(0, needCleanUp, cleanUp);
}

void CineStop::cleanUp(LevelObject *object)
{
    if (object->isCharacter()) {
        Character *actor = static_cast<Character *>(object);
        LevelObject *followed = actor->followTarget;
        if (Player::s_player == followed && !actor->isActor()) {
            actor->flags |= LevelObject::FLAG_UNKNOWN_80;
            actor->show(false);
        }
    }
}

IMPLEMENT_COMMAND(CinePlay, 3173)
IMPLEMENT_CONSTRUCTOR(CinePlay)

void CinePlay::revertTime()
{
    if (!timeStopped)
        DayTime::Get()->stopped = false;
}

void CinePlay::revert()
{
    ScriptManager *manager = ScriptManager::getInstance();
    if (manager->playingCinematic) {
        ScriptManager::endCinematicCallback(0, manager);
        manager->cleanCinematic();
    }
    revertTime();
    ScriptManager::getInstance()->resumeRunningScripts();
}

void CinePlay::skip()
{
    ScriptManager *manager = ScriptManager::getInstance();
    ScriptManager::endCinematicCallback(0, manager);
    manager->cleanCinematic();
    revertTime();
    ScriptManager::s_fadeIntensity = 255;
    ScriptManager::getInstance()->resumeRunningScripts();
}

void CinePlay::setup()
{
    ScriptManager::getInstance()->pauseRunningScripts(script);
    timeStopped = DayTime::Get()->stopped;
    DayTime::Get()->stopped = true;
    checkVehicleForQuickFix();
    ScriptManager::getInstance()->fadeIn(100);
    ScriptManager::getInstance()->updateFading(0);
    if (!StateMachine::s_isInMainMenu)
        SoundManager::getInstance()->stopAllSfx();
    ScriptManager::getInstance()->playCinematic(unknown_10.c_str(), unknown_08.c_str(), unknown_0c.c_str());
    fadingOut = false;
}

bool CinePlay::update(int elapsed)
{
    ScriptManager *manager = ScriptManager::getInstance();
    bool playing = manager->playingCinematic;
    bool streaming = GS3DStuff::isStreaming();
    if (!fadingOut && streaming)
        return false;
    if (g_showNothingUntilFirstCinematicHasLoaded) {
        g_showNothingUntilFirstCinematicHasLoaded = false;
        Application::s_application->touchScreen->enable();
    }
    if (manager->isFading())
        manager->updateFading(elapsed);
    if (!playing) {
        revertTime();
        ScriptManager::s_fadeIntensity = 255;
        ScriptManager::getInstance()->resumeRunningScripts();
        return true;
    }
    if (manager->isInBdaeCinematic()) {
        float remaining = manager->getCinematicDuration() - manager->getCinematicCurrentTime();
        if (!fadingOut && remaining <= 700.0f) {
            manager->fadeOut(500);
            fadingOut = true;
        }
    }
    return false;
}

IMPLEMENT_COMMAND(CineEnd, 3267)

void CineEnd::setup()
{
}

IMPLEMENT_COMMAND(CineFadeIn, 3315)
IMPLEMENT_CONSTRUCTOR(CineFadeIn)

void CineFadeIn::setup()
{
}

void CineFadeIn::skip()
{
    init();
}

void CineFadeIn::init()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("\t\tFadeIn init\n");
    ScriptManager::s_fadeTime = -999;
    ScriptManager::s_fadeIntensity = -999;
    StoryManager::getInstance()->missionResumeFadeOut();
}

bool CineFadeIn::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CineFadeIn(%i): s_fadeTime: %i, s_fadeIntensity: %i\n", duration,
            ScriptManager::s_fadeTime, ScriptManager::s_fadeIntensity);
    bool done = false;
    if (duration <= 0) {
        init();
        done = true;
    } else {
        if (ScriptManager::s_fadeTime == -999) {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeIn init\n");
            ScriptManager::s_fadeIntensity = 255;
            ScriptManager::s_fadeTime = duration;
        } else if (ScriptManager::s_fadeTime > 0) {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeIn update\n");
            ScriptManager::s_fadeTime -= elapsed;
            ScriptManager::s_fadeIntensity = 255 * ScriptManager::s_fadeTime / duration;
        } else {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeIn done\n");
            ScriptManager::s_fadeTime = -999;
            ScriptManager::s_fadeIntensity = -999;
            StoryManager::getInstance()->missionResumeFadeOut();
            done = true;
        }
    }
    if (done && !ScriptManager::getInstance()->isInCinematic() && !StateMachine::s_isInMainMenu) {
        CHudManager::getInstance()->show();
        CHudManager::getInstance()->activateScreen();
        CHudManager::getInstance()->unlock();
    }
    return done;
}

IMPLEMENT_COMMAND(CineFadeOut, 3387)
IMPLEMENT_CONSTRUCTOR(CineFadeOut)

void CineFadeOut::setup()
{
    CHudManager::getInstance()->deactivateScreen();
    CHudManager::getInstance()->hide();
}

void CineFadeOut::skip()
{
    init();
    CHudManager::getInstance()->deactivateScreen();
    CHudManager::getInstance()->hide();
}

void CineFadeOut::init()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("\t\tFadeOut Skipped\n");
    ScriptManager::s_fadeIntensity = 255;
    ScriptManager::s_fadeTime = -999;
    StoryManager::getInstance()->missionSkipFadeOut();
}

bool CineFadeOut::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CineFadeOut(%i): s_fadeTime: %i, s_fadeIntensity: %i\n", duration,
            ScriptManager::s_fadeTime, ScriptManager::s_fadeIntensity);
    bool done = false;
    if (duration <= 0) {
        init();
        done = true;
    } else {
        if (ScriptManager::s_fadeIntensity == -999) {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut fadeintensity init\n");
            ScriptManager::s_fadeIntensity = 0;
            ScriptManager::s_fadeTime = duration;
        } else if (ScriptManager::s_fadeTime <= 0) {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut fadetime done\n");
            ScriptManager::s_fadeIntensity = 255;
            ScriptManager::s_fadeTime = -999;
            StoryManager::getInstance()->missionSkipFadeOut();
            done = true;
        } else {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut update\n");
            ScriptManager::s_fadeTime -= elapsed;
            ScriptManager::s_fadeIntensity = 255 - 255 * ScriptManager::s_fadeTime / duration;
        }
    }
    return done;
}

IMPLEMENT_COMMAND(CineExplosion, 3455)
IMPLEMENT_CONSTRUCTOR(CineExplosion)

void CineExplosion::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CineExplosion()\n", this);
    LevelObject *object = script->findObject(objectName);
    Explosion::drawExplosion(2, object->GetPosition(), vec3(1.0f, 1.0f, 1.0f), true);
    playSound(SoundManager::getInstance(), "car_explode", false);
}

IMPLEMENT_COMMAND(Dialog, 3471)
Dialog::Dialog(Script *owner) : ScriptCommand<Data::Dialog>(owner), soundDone(true) {}

void Dialog::skip()
{
    end();
    MenuMgr::getInstance()->cinematicLayout->setDialog(-1);
}

void Dialog::revert()
{
    end();
}

void Dialog::computeTextTime(int textID)
{
    textTime = strlen(Application::s_application->strings->getString(textID)) * 50;
}

void Dialog::soundCompleted(vox::EmitterHandle &completed, int time)
{
    if (completed == emitter) {
        soundTime = time;
        soundDone = true;
    }
}

void Dialog::endSoundCallback(vox::EmitterHandle &emitter, void *, vox::EmitterExternState state)
{
    if (state == vox::EMITTER_STATE_ENDED && ScriptManager::getInstance()->getCurrentDialog()) {
        Dialog *dialog = static_cast<Dialog *>(ScriptManager::getInstance()->getCurrentDialog());
        dialog->soundTime = -dialog->soundTime * 0.1f;
        dialog->soundCompleted(emitter, dialog->soundTime);
    }
}

void Dialog::end()
{
    SoundManager *manager = SoundManager::getInstance();
    manager->stop(emitter, 0.0f);
    manager->resetEmitterHandle(emitter);
    displayTime = -1;
    soundDone = true;
    soundTime = -1;
    textTime = -1;
    if (this == ScriptManager::getInstance()->getCurrentDialog()) {
        if (MenuMgr::getInstance()->cinematicLayout)
            MenuMgr::getInstance()->cinematicLayout->setName(-1);
        ScriptManager::getInstance()->setCurrentDialog(0);
        if (MenuMgr::getInstance()->textLayout && !ScriptManager::getInstance()->isInCinematic()) {
            MenuMgr::getInstance()->textLayout->setInGameTextDialog(-1);
            MenuMgr::getInstance()->textLayout->setInGameTextSpeaker(-1);
        }
    }
}

void Dialog::setListenAnimation()
{
    Character *listener = script->targetCharacter();
    if (listener && !listening && !(listener->state & 1) && !listener->isInVehicle()) {
        listener->removeRandomAnimation();
        if (listenAnimation != -1) {
            if (listenDelay)
                listener->setRandomAnimation(listenAnimation, -listenDelay);
            else
                listener->setAnimation(listenAnimation, 1.0f, 300, Character::onAnimationEnd, false);
        }
        listening = true;
    }
}

void Dialog::setup()
{
    end();
    if (ScriptManager::getInstance()->getCurrentDialog())
        static_cast<Dialog *>(ScriptManager::getInstance()->getCurrentDialog())->end();
    ScriptManager *manager = ScriptManager::getInstance();
    Character *speaker = 0;
    int speakerText = -2;
    if (strcmp(speakerName.c_str(), "") != 0) {
        speaker = script->findCharacter(speakerName);
        if (speaker->isDead())
            return;
        speakerText = speaker->getNameStrID();
    }
    script->target = speaker;
    manager->setCurrentDialog(this);
    if (MenuMgr::getInstance()->cinematicLayout && ScriptManager::getInstance()->isInCinematic()) {
        MenuMgr::getInstance()->cinematicLayout->setDialog(text);
    } else if (MenuMgr::getInstance()->textLayout && !ScriptManager::getInstance()->isInCinematic()) {
        MenuMgr::getInstance()->textLayout->setInGameTextDialog(text);
        MenuMgr::getInstance()->textLayout->setInGameTextSpeaker(speakerText);
    }
    if (MenuMgr::getInstance()->cinematicLayout)
        MenuMgr::getInstance()->cinematicLayout->setName(speakerText);
    displayTime = duration;
    computeTextTime(text);
    soundTime = 0;
    if (speaker) {
        speaker->removeRandomAnimation();
        if (animation != -1 && !(speaker->state & 1) && !speaker->isInVehicle()) {
            if (animationDelay)
                speaker->setRandomAnimation(animation, -animationDelay);
            else
                speaker->setAnimation(animation, 1.0f, 300, Character::onAnimationEnd, false);
        }
    }
    if (!SoundManager::getInstance()->isSoundPlaying(emitter)) {
        emitter = SoundManager::getInstance()->playEx(soundName.c_str(), 0, false, 1.0f, 0.0f, false, 1.0f, endSoundCallback);
        soundDone = !SoundManager::getInstance()->isSoundPlaying(emitter);
    }
    listening = false;
}

bool Dialog::update(int elapsed)
{
    Character *speaker = script->targetCharacter();
    if (speaker && speaker->isDead()) {
        end();
        return true;
    }
    StringManager *strings = Application::s_application->strings;
    AnimationManager::instance();
    if (ScriptManager::debugOn)
        glf::Console::Println("TEXT %s\n", strings->getString(text));
    ScriptManager *manager = ScriptManager::getInstance();
    soundTime -= elapsed;
    displayTime -= elapsed;
    textTime -= elapsed;
    if (ScriptManager::debugOn)
        glf::Console::Println("TIMERS: soundCompleted %i \t sound %i \t text %i \t time %i \n",
            SoundManager::getInstance()->isSoundPlaying(emitter), soundTime, textTime, displayTime);
    if (manager->unknown_18 && manager->canSkipDialog()) {
        end();
        manager->setCanSkipDialog(false);
    }
    int clip = -1;
    if (animation >= 0)
        clip = AnimationManager::instance()->getAnimation(speaker->animations, animation);
    int delay = animationDelay;
    if (speaker) {
        bool finished = delay == 0;
        if (delay == 0 && clip >= 0) {
            bool main = !AnimationManager::isSubAnimation(clip);
            CharacterAnimator *animator = speaker->getAnimator();
            bool current = animator->isCurrentAnimation(animation, main);
            bool ended = animator->isAnimationEnded(main);
            animationDelay = current && ended;
        }
        if (finished && !listening)
            setListenAnimation();
    }
    if ((soundDone && soundTime <= 0 && textTime <= 0 && displayTime <= 0)
        || (manager->unknown_18 && manager->canSkipDialog())) {
        displayTime = -1;
        if (ScriptManager::getInstance()->getCurrentDialog() == this) {
            if (MenuMgr::getInstance()->cinematicLayout) {
                MenuMgr::getInstance()->cinematicLayout->setDialog(-1);
                MenuMgr::getInstance()->cinematicLayout->setName(-1);
                MenuMgr::getInstance()->cinematicLayout->setName(-1);
            }
            if (MenuMgr::getInstance()->textLayout && !ScriptManager::getInstance()->isInCinematic()) {
                MenuMgr::getInstance()->textLayout->setInGameTextDialog(-1);
                MenuMgr::getInstance()->textLayout->setInGameTextSpeaker(-1);
            }
        }
        if (!listening)
            setListenAnimation();
        return true;
    }
    return false;
}

IMPLEMENT_COMMAND(GameSave, 3739)
IMPLEMENT_CONSTRUCTOR(GameSave)

void GameSave::setup()
{
    SaveGame save;
    save.MiniSaveSave(script, StoryManager::getInstance()->mission);
}

IMPLEMENT_COMMAND(IngameTextSet, 3757)
IMPLEMENT_CONSTRUCTOR(IngameTextSet)

void IngameTextSet::setup()
{
    MenuMgr::getInstance()->textLayout->setInGameTextDialog(text);
}

IMPLEMENT_COMMAND(IngameTextSetVar, 3769)
IMPLEMENT_CONSTRUCTOR(IngameTextSetVar)

void IngameTextSetVar::revert()
{
    ScriptManager::getInstance()->resetVariableString();
}

void IngameTextSetVar::setup()
{
    if (text != -1) {
        const char *value = Application::s_application->strings->getString(text);
        ScriptManager::getInstance()->setVariableString(variable, value);
    } else {
        ScriptManager::getInstance()->resetVariableString();
    }
}

IMPLEMENT_COMMAND(HudHighlight, 3798)
IMPLEMENT_CONSTRUCTOR(HudHighlight)

void HudHighlight::setup()
{
}

void HudHighlight::skip()
{
}

bool HudHighlight::update(int elapsed)
{
    if (StoryManager::getInstance()->flags & 1)
        CHudManager::getInstance()->blink(element);
    return true;
}

IMPLEMENT_COMMAND(ItemPlace, 3828)
IMPLEMENT_CONSTRUCTOR(ItemPlace)

void ItemPlace::revert()
{
    Item::removeAllPlacedItems();
}

void ItemPlace::setup()
{
    LevelObject *object = script->findObject(objectName);
    Item::place(item, object->GetPosition());
}

IMPLEMENT_COMMAND(ItemRemoveAll, 3847)
IMPLEMENT_CONSTRUCTOR(ItemRemoveAll)

void ItemRemoveAll::setup()
{
    Item::removeAllPlacedItems();
}

IMPLEMENT_COMMAND(FactionStatus, 3863)
IMPLEMENT_CONSTRUCTOR(FactionStatus)

void FactionStatus::setup()
{
    FactionsManager::instance()->setStatus(faction, status);
}

void FactionStatus::revert()
{
    FactionsManager::instance()->setStatus(faction, true);
}

IMPLEMENT_COMMAND(MissionStart, 3884)
IMPLEMENT_CONSTRUCTOR(MissionStart)

int MissionStart::getMissionID()
{
    return mission;
}

void MissionStart::skip()
{
    StoryManager::getInstance()->missionStart(mission, 0, true);
    ScriptManager::getInstance()->freezeRunningScripts(script, Player::CONTEXT_ANY, -1);
}

void MissionStart::setup()
{
    ScriptManager::getInstance()->haveToSkipVarWait(false);
    SaveGame save;
    save.MiniSaveErase();
    ScriptManager::getInstance()->missionScript = script;
    if (Player::s_player->getVehicle() && !(CHudManager::getInstance()->radioDisplay->flags & 1))
        SoundManager::getInstance()->stopRadio();
    checkVehicleForQuickFix();
    Player::switchPlayer(Player::s_defaultPlayer);
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->closeTutorial();
    ScriptManager::getInstance()->unknown_28 = 1;
    if (unknown_0d)
        GS3DStuff::streamingInit();
    Application::s_application->SetDrawAll(true);
    if (!ScriptManager::getInstance()->isInCinematic()) {
        CHudManager::getInstance()->show();
        CHudManager::getInstance()->activateScreen();
        CHudManager::getInstance()->unlock();
    }
}

void MissionStart::revert()
{
    ScriptManager::getInstance()->unlockFrozenScripts();
    Mission *mission = StoryManager::getInstance()->mission;
    if (mission)
        mission->idle();
    StoryManager::getInstance()->clearProtectList();
    Player::s_player->hijackable = true;
    Player::s_player->throwable = true;
    RandomEncounterManager::getInstance()->Start();
}

bool MissionStart::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing MissionStart(%i)\n", this, mission);
    bool done = false;
    switch (StoryManager::getInstance()->mission->getState()) {
    case 4:
    case 5:
        if (unknown_0d)
            ScriptManager::getInstance()->WaitForStreaming(true);
        done = true;
        break;
    case 0:
        if (MenuMgr::getInstance()->unknown_e0) {
            StoryManager::getInstance()->missionStart(
                mission, ScriptManager::getInstance()->areBlockingCommandsSkipped() ? 0 : -1, !unknown_0c);
            ScriptManager::getInstance()->freezeRunningScripts(script, Player::CONTEXT_ANY, -1);
        }
        break;
    }
    return done;
}

IMPLEMENT_COMMAND(MissionStop, 3982)
IMPLEMENT_CONSTRUCTOR(MissionStop)

void MissionStop::skipInGame()
{
    setup();
}

void MissionStop::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing MissionStop()\n", this);
    StoryManager::getInstance()->missionStop(unknown_08);
    ScriptManager::getInstance()->setSaveOnScriptEnd(script);
    ScriptManager::getInstance()->unlockFrozenScripts();
    ScriptManager::getInstance()->missionScript = 0;
}

IMPLEMENT_COMMAND(MissionReward, 4005)

void MissionReward::setup()
{
    MenuMgr::getInstance()->textLayout->setXtraMissionComplete(cash, reputation, 3000);
    if (!sound.empty())
        SoundManager::getInstance()->playPriorityAudio(sound.c_str(), false);
}

IMPLEMENT_COMMAND(MissionObjective, 4016)
IMPLEMENT_CONSTRUCTOR(MissionObjective)

void MissionObjective::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing MissionObjective(%d)\n", this, objective);
    StoryManager::getInstance()->missionObjective(objective, false);
}

IMPLEMENT_COMMAND(MissionChapterEndAchievement, 4029)
IMPLEMENT_CONSTRUCTOR(MissionChapterEndAchievement)

int MissionChapterEndAchievement::getChapterID()
{
    return chapterID;
}

void MissionChapterEndAchievement::skipInGame()
{
    setup();
}

void MissionChapterEndAchievement::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing MissionChapterEndAchievement()\n", this);
    AchievementManager::getInstance()->recordEndChapter(getChapterID());
}

IMPLEMENT_COMMAND(MissionStoreID, 4051)
IMPLEMENT_CONSTRUCTOR(MissionStoreID)

void MissionStoreID::setup()
{
}

void MissionStoreID::skip()
{
}

int MissionStoreID::getMissionID()
{
    return missionID;
}

IMPLEMENT_COMMAND(ObjectAlias, 4075)
IMPLEMENT_CONSTRUCTOR(ObjectAlias)

void ObjectAlias::revert()
{
    GameObjectManager::sGom.RemoveAlias(script->findObject(objectName));
}

void ObjectAlias::setup()
{
    LevelObject *object = script->findObject(objectName);
    GameObjectManager::sGom.MakeAlias(alias.c_str(), object);
    GameObjectManager::sGom.RequestOwnership(object, script);
}

IMPLEMENT_COMMAND(ObjectCatchUp, 4096)
IMPLEMENT_CONSTRUCTOR(ObjectCatchUp)

void ObjectCatchUp::setup()
{
    LevelObject *object = script->findObject(objectName);
    LevelObject *target = 0;
    if (targetName != "")
        target = script->findObject(targetName);
    if (object->type->vehicle)
        object = static_cast<Vehicle *>(object)->getDriver();
    if (object && object->isCharacter())
        static_cast<Character *>(object)->initCatchUp(target, unknown_10, unknown_0c, unknown_08);
}

void ObjectCatchUp::revert()
{
    LevelObject *object = script->findObject(objectName);
    if (object->type->vehicle)
        object = static_cast<Vehicle *>(object)->getDriver();
    if (object && object->isCharacter())
        static_cast<Character *>(object)->initCatchUp(0, unknown_10, unknown_0c, unknown_08);
}

IMPLEMENT_COMMAND(ObjectDisable, 4133)
IMPLEMENT_CONSTRUCTOR(ObjectDisable)

void ObjectDisable::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (!object)
        return;
    if (object->type->kind == TypeInfo::KIND_DOOR) {
        static_cast<Door *>(object)->unknown_e4 = false;
        return;
    }
    objectID = object->id;
    GameObjectManager::sGom.disable(object, false);
}

void ObjectDisable::revert()
{
    LevelObject *object = script->findObject(objectName);
    if (object) {
        if (object->type->kind == TypeInfo::KIND_DOOR)
            static_cast<Door *>(object)->unknown_e4 = true;
        else
            GameObjectManager::sGom.enable(object);
    } else {
        object = ObjectSpawnFromList::spawn(objectID);
        GameObjectManager::sGom.MakeAlias(objectName.c_str(), object);
    }
}

IMPLEMENT_COMMAND(ObjectEnable, 4179)
IMPLEMENT_CONSTRUCTOR(ObjectEnable)

// Couples a car to the train that an engine car pulls.
static inline void appendCar(LevelObject *car, LevelObject *engine)
{
    if (engine->id == LevelObject::ID_ENGINE_CAR) {
        static_cast<EngineCar *>(engine)->AppendCar(reinterpret_cast<TrainCar *>(car), false);
        car->enable();
        static_cast<EngineCar *>(engine)->resetPosition();
    }
}

void ObjectEnable::setup()
{
    LevelObject *object = script->findObject(unknown_10);
    if (object && object->type->kind == TypeInfo::KIND_DOOR) {
        static_cast<Door *>(object)->unknown_e4 = true;
        return;
    }
    script->target = object;
    LevelObject *place = script->findObject(unknown_0c);
    if (object->isEnabled())
        GameObjectManager::sGom.removeFromGame(object);
    object->flags &= ~LevelObject::FLAG_RELEASED;
    object->setFlag(LevelObject::FLAG_UNKNOWN_100000, unknown_14);
    if (object->id == 505 || (object->id == LevelObject::ID_ENGINE_CAR && place->id != 345) || object->id == 344
        || object->id == 236 || object->id == 77) {
        appendCar(object, place);
    } else if (object->id == LevelObject::ID_ENGINE_CAR) {
        static_cast<EngineCar *>(object)->SetPath(reinterpret_cast<Path *>(place));
        object->enable();
    } else {
        GameObjectManager::sGom.enable(object);
        object->SetRotation(place->GetRotation());
        object->SetPosition(place->GetPosition());
    }
    PhysicAttributes *physics = object->physics;
    if (!physics) {
        glf::Console::Println("");
        physics = object->physics;
    }
    if (physics) {
        vec3 position = object->GetPosition();
        const BoundingBox &box = object->getBoundingBox();
        physics->Init(position, box.maximum.Z - box.minimum.Z);
    }
    if (object->isCharacter())
        static_cast<Character *>(object)->unknown_774 = unknown_15;
    if (*unknown_08.c_str()) {
        GameObjectManager::sGom.MakeAlias(unknown_08.c_str(), object);
        GameObjectManager::sGom.RequestOwnership(object, script);
    }
    if (gScriptAddTabOnEnable)
        object->addToDebugger();
}

IMPLEMENT_COMMAND(ObjectSetTargetable, 4301)
IMPLEMENT_CONSTRUCTOR(ObjectSetTargetable)

void ObjectSetTargetable::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object)
        wasTargetable = object->isTargetableFlag();
    object->setFlag(LevelObject::FLAG_TARGETABLE, targetable);
}

void ObjectSetTargetable::revert()
{
    script->findObject(objectName)->setFlag(LevelObject::FLAG_TARGETABLE, wasTargetable);
}

IMPLEMENT_COMMAND(ObjectSetIndestructible, 4324)
IMPLEMENT_CONSTRUCTOR(ObjectSetIndestructible)

void ObjectSetIndestructible::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object)
        wasIndestructible = object->isIndestructible();
    object->setFlag(LevelObject::FLAG_INDESTRUCTIBLE, indestructible);
}

void ObjectSetIndestructible::revert()
{
    LevelObject *object = script->findObject(objectName);
    object->setFlag(LevelObject::FLAG_INDESTRUCTIBLE, wasIndestructible);
    if (object->id == 284)
        static_cast<Tank *>(object)->unnamedSlot79(true);
}

IMPLEMENT_COMMAND(ObjectFindClosestByName, 4352)
IMPLEMENT_CONSTRUCTOR(ObjectFindClosestByName)

bool ObjectFindClosestByName::testFunc(LevelObject *object)
{
    if (!strstr(object->name.c_str(), s_lookupName.c_str()))
        return false;
    return s_distance > (s_ref->GetPosition() - object->GetPosition()).getLengthSQ();
}

void ObjectFindClosestByName::setClosest(LevelObject *object)
{
    s_closest = object;
    s_distance = (s_ref->GetPosition() - object->GetPosition()).getLengthSQ();
}

void ObjectFindClosestByName::setup()
{
    s_ref = script->findObject(referenceName);
    s_closest = 0;
    s_lookupName = lookupName;
    s_distance = 999999999999.0f;
    GameObjectManager::sGom.testGameObjects(2, testFunc, setClosest);
    GameObjectManager::sGom.MakeAlias(alias.c_str(), s_closest);
}

IMPLEMENT_COMMAND(ObjectFindClosestCheckpoint, 4386)
IMPLEMENT_CONSTRUCTOR(ObjectFindClosestCheckpoint)

bool ObjectFindClosestCheckpoint::testFunc(LevelObject *object)
{
    if (!strstr(object->name.c_str(), s_lookupName.c_str()))
        return false;
    return s_distance > (s_ref->GetPosition() - object->GetPosition()).getLengthSQ();
}

void ObjectFindClosestCheckpoint::setClosest(LevelObject *object)
{
    s_closest = object;
    s_distance = (s_ref->GetPosition() - object->GetPosition()).getLengthSQ();
}

void ObjectFindClosestCheckpoint::setup()
{
    s_ref = script->findObject(referenceName);
    s_closest = 0;
    s_lookupName = lookupName;
    s_distance = 999999999999.0f;
    GameObjectManager::sGom.testGameObjects(0, testFunc, setClosest);
    GameObjectManager::sGom.MakeAlias(alias.c_str(), s_closest);
}

IMPLEMENT_COMMAND(ObjectRemoveAlias, 4420)

void ObjectRemoveAlias::setup()
{
    GameObjectManager::sGom.RemoveAlias(script->findObject(objectName));
}

IMPLEMENT_COMMAND(ObjectFindRandom, 4430)
IMPLEMENT_CONSTRUCTOR(ObjectFindRandom)

void ObjectFindRandom::setup()
{
}

IMPLEMENT_COMMAND(ObjectMoveTo, 4482)
IMPLEMENT_CONSTRUCTOR(ObjectMoveTo)

void ObjectMoveTo::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("ObjectMoveTo::setup() %s\n", objectName.c_str());
    LevelObject *object = script->findObject(objectName);
    script->target = object;
    LevelObject *destination = script->findObject(targetName);
    if (object->isCharacter())
        static_cast<Character *>(object)->resetAnimationToMonitor();
    object->moveTo(destination);
    if (object->isCharacter()) {
        Player *player = static_cast<Player *>(object);
        if (player->isCurrentPlayer() && player->unknown_b8c)
            player->parkVehicle(destination->GetPosition(), false);
    }
}

void ObjectMoveTo::skip()
{
    LevelObject *object = script->findObject(objectName);
    if (object && object->isCharacter()) {
        static_cast<Character *>(object)->resetAnimationToMonitor();
        if (static_cast<Character *>(object)->unknown_97c) {
            static_cast<Character *>(object)->setAnimation(79, 1.0f, 125, Character::onAnimationEnd, false);
            static_cast<Character *>(object)->resetTurning(true);
        }
    }
}

IMPLEMENT_COMMAND(ObjectRelease, 4533)
IMPLEMENT_CONSTRUCTOR(ObjectRelease)

void ObjectRelease::setup()
{
    script->target = script->findObject(objectName);
    if (script->target)
        script->target->flags |= LevelObject::FLAG_RELEASED;
}

IMPLEMENT_COMMAND(ObjectReleaseWhenDead, 4552)
IMPLEMENT_CONSTRUCTOR(ObjectReleaseWhenDead)

void ObjectReleaseWhenDead::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object)
        object->flags |= LevelObject::FLAG_RELEASE_WHEN_DEAD;
}

IMPLEMENT_COMMAND(ObjectSetBehavior, 4568)
IMPLEMENT_CONSTRUCTOR(ObjectSetBehavior)

void ObjectSetBehavior::revert()
{
    LevelObject *object = script->findObject(objectName);
    AIController *controller = 0;
    if (object->isCharacter()) {
        controller = static_cast<Character *>(object)->getAIController();
    } else if (object->type->vehicle) {
        Character *driver = static_cast<Vehicle *>(object)->getDriver();
        if (driver)
            controller = driver->getAIController();
    }
    if (controller)
        controller->setBehavior(previous);
}

void ObjectSetBehavior::setup()
{
    LevelObject *object = script->findObject(objectName);
    object->setProperty(120, 0);
    AIController *controller = 0;
    if (object->isCharacter()) {
        controller = static_cast<Character *>(object)->getAIController();
    } else if (object->type->vehicle) {
        Character *driver = static_cast<Vehicle *>(object)->getDriver();
        if (driver)
            controller = driver->getAIController();
    }
    if (controller) {
        previous = controller->getBehavior();
        controller->setBehavior(BehaviorManager::getInstance()->getBehavior(behavior));
    }
}

IMPLEMENT_COMMAND(ObjectSetInteraction, 4626)
IMPLEMENT_CONSTRUCTOR(ObjectSetInteraction)

void ObjectSetInteraction::revert()
{
    GameObjectManager::sGom.SetInteraction(script->findObject(objectName), -1, -1, -1, -1, -1.0f);
}

void ObjectSetInteraction::setup()
{
    LevelObject *object = script->findObject(objectName);
    GameObjectManager::sGom.SetInteraction(object, unknown_14, unknown_10, unknown_0c, unknown_1c, unknown_08);
}

IMPLEMENT_COMMAND(ObjectSetProperty, 4647)
IMPLEMENT_CONSTRUCTOR(ObjectSetProperty)

void ObjectSetProperty::setup()
{
    script->target->setProperty(property, value);
}

IMPLEMENT_COMMAND(ObjectSpawnFromList, 4659)
ObjectSpawnFromList::ObjectSpawnFromList(Script *owner) : ScriptCommand<Data::ObjectSpawnFromList>(owner), spawned(0) {}

void ObjectSpawnFromList::setup()
{
    int id = metatypes[lrand48() % metatypeCount];
    LevelObject *place = script->findObject(placeName);
    spawned = spawn(id);
    GameObjectManager::sGom.enable(spawned);
    GameObjectManager::sGom.MakeAlias(alias.c_str(), spawned);
    GameObjectManager::sGom.RequestOwnership(spawned, script);
    if (gScriptAddTabOnEnable)
        spawned->addToDebugger();
    spawned->moveTo(place);
}

LevelObject *ObjectSpawnFromList::spawn(int metatype)
{
    LevelObject *object = GameObjectManager::sGom.SpawnGameObject(metatype);
    object->setSpawnType(object->type->kind);
    object->OnSpawn();
    GameString().swap(object->name);
    return object;
}

void ObjectSpawnFromList::revert()
{
    if (spawned && spawned->isEnabled()) {
        GameObjectManager::sGom.RemoveAlias(spawned);
        GameObjectManager::sGom.RequestOwnership(spawned, 0);
        spawned->flags |= LevelObject::FLAG_RELEASED;
        GameObjectManager::sGom.disable(spawned, false);
        spawned = 0;
    }
}

IMPLEMENT_COMMAND(ObjectStop, 4717)
IMPLEMENT_CONSTRUCTOR(ObjectStop)

void ObjectStop::setup()
{
    script->findObject(objectName)->Stop();
}

IMPLEMENT_COMMAND(ObjectSetRandomDestination, 4729)
IMPLEMENT_CONSTRUCTOR(ObjectSetRandomDestination)

void ObjectSetRandomDestination::setup()
{
    Character *actor = script->findCharacter(objectName);
    if (actor->isCharacter() && !actor->hasDestination() && !actor->unknown_914 && !actor->getProperty(120)) {
        actor->setRandomDestination();
        if (actor->hasState(Character::STATE_IN_VEHICLE) && actor->hasState(Character::STATE_DRIVING)) {
            if (actor->hasState(4)) {
                if (actor->target)
                    actor->setDestination(actor->target->GetPosition(), 100, true, false, false);
                else
                    actor->setDriveRecklessly(false);
            } else {
                actor->setDestination(vec3(), 500, true, true, false);
            }
        } else {
            actor->setDestination(vec3(), 100, true, true, false);
        }
    }
}

IMPLEMENT_COMMAND(ObjectSetNearestWaterEdgeDestination, 4779)
IMPLEMENT_CONSTRUCTOR(ObjectSetNearestWaterEdgeDestination)

void ObjectSetNearestWaterEdgeDestination::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object->type->kind != TypeInfo::KIND_NPC)
        return;
    vec3 destination;
    TriangleUID triangle;
    float nearest = -1.0f;
    for (int edge = 0; edge < 6; ++edge) {
        vec3 candidate;
        candidate = PhysicAttributes::GetRandomDestination(edge, triangle, object->GetPosition(), 0.0f, 0.0f, true);
        float distance = (candidate - object->GetPosition()).getLengthSQ();
        if (nearest == -1.0f || distance < nearest) {
            nearest = distance;
            destination = candidate;
        }
    }
    static_cast<Character *>(object)->setDestination(destination, 100, true, false, false);
}

IMPLEMENT_COMMAND(ObjectToEscape, 4824)
IMPLEMENT_CONSTRUCTOR(ObjectToEscape)

void ObjectToEscape::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (highlight && !object->hasHighlight()) {
        object->showHighlight(2);
        CHudManager::displayOnMinimap(object, true, true);
        MenuMgr::getInstance()->AddTrackingSpot(object);
    }
    StoryManager::getInstance()->addEscapeTarget(object, distance);
}

void ObjectToEscape::revert()
{
    LevelObject *object = script->findObject(objectName);
    if (highlight) {
        object->showHighlight(-1);
        CHudManager::displayOnMinimap(object, false, true);
        MenuMgr::getInstance()->ReleaseTrackingSpot(object);
    }
    StoryManager::getInstance()->removeEscapeTarget(object);
}

IMPLEMENT_COMMAND(ObjectToProtect, 4863)
IMPLEMENT_CONSTRUCTOR(ObjectToProtect)

void ObjectToProtect::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (protect)
        StoryManager::getInstance()->addProtectTarget(object, distance);
    else
        StoryManager::getInstance()->removeProtectTarget(object);
}

void ObjectToProtect::revert()
{
    LevelObject *object = script->findObject(objectName);
    if (protect)
        StoryManager::getInstance()->removeProtectTarget(object);
    else
        StoryManager::getInstance()->addProtectTarget(object, distance);
}

IMPLEMENT_COMMAND(ObjectEnableCollisions, 4900)
IMPLEMENT_CONSTRUCTOR(ObjectEnableCollisions)

void ObjectEnableCollisions::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object->isCharacter())
        static_cast<Character *>(object)->resetCollisions();
}

IMPLEMENT_COMMAND(ObjectDisableCollisions, 4919)
IMPLEMENT_CONSTRUCTOR(ObjectDisableCollisions)

void ObjectDisableCollisions::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object->isCharacter())
        static_cast<Character *>(object)->removeCollisions(false);
}

IMPLEMENT_COMMAND(ObjectApplyDamage, 4938)
IMPLEMENT_CONSTRUCTOR(ObjectApplyDamage)

void ObjectApplyDamage::setup()
{
    script->findObject(objectName)->applyDamage(amount, damageType, 0, -1);
}

IMPLEMENT_COMMAND(ObjectUse, 4953)
IMPLEMENT_CONSTRUCTOR(ObjectUse)

void ObjectUse::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object->type->hasFlag(TypeInfo::USABLE))
        static_cast<UsableObject *>(object)->use(0);
}

IMPLEMENT_COMMAND(ObjectGiveHealth, 4971)

void ObjectGiveHealth::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object->isCharacter())
        static_cast<Character *>(object)->addHealth(amount, unknown_08);
    else if (object->type->vehicle)
        static_cast<Vehicle *>(object)->addHealth(amount, unknown_08);
    else if (object->type->hasFlag(TypeInfo::USABLE))
        static_cast<UsableObject *>(object)->addHealth(amount, unknown_08);
}

IMPLEMENT_COMMAND(ObjectHighlight, 4992)

void ObjectHighlight::setup()
{
    LevelObject *object = script->findObject(objectName);
    object->showHighlight(highlight);
    if (highlight != -1) {
        CHudManager::displayOnMinimap(object, true, true);
        MenuMgr::getInstance()->AddTrackingSpot(object);
    } else {
        CHudManager::displayOnMinimap(object, false, true);
        MenuMgr::getInstance()->ReleaseTrackingSpot(object);
    }
}

void ObjectHighlight::revert()
{
    LevelObject *object = script->findObject(objectName);
    object->showHighlight(-1);
    CHudManager::displayOnMinimap(object, false, true);
    MenuMgr::getInstance()->trackingSpots.remove(object);
}

IMPLEMENT_COMMAND(ObjectSetPath, 5023)

void ObjectSetPath::setup()
{
}

IMPLEMENT_COMMAND(ObjectPlaySFX, 5031)
IMPLEMENT_CONSTRUCTOR(ObjectPlaySFX)

void ObjectPlaySFX::setup()
{
    script->findObject(objectName)->playSFX(sound);
}

IMPLEMENT_COMMAND(ObjectPlaySFXWithWeaponCondition, 5046)
IMPLEMENT_CONSTRUCTOR(ObjectPlaySFXWithWeaponCondition)

void ObjectPlaySFXWithWeaponCondition::setup()
{
    Character *object = script->findCharacter(objectName);
    int type;
    if (unknown_08)
        type = static_cast<Character *>(object->getAttacker())->getWeapon()->getWeaponType();
    else
        type = object->getWeapon()->getWeaponType();
    if (weaponType == type)
        object->playSFX(unknown_0c);
    else
        object->playSFX(unknown_10);
}

IMPLEMENT_COMMAND(ObjectPlayVFX, 5074)
IMPLEMENT_CONSTRUCTOR(ObjectPlayVFX)

void ObjectPlayVFX::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object->isCharacter())
        static_cast<Character *>(object)->shout(effect);
    else
        object->playSFX(effect);
}

IMPLEMENT_COMMAND(ObjectPlayParticleFX, 5096)

void ObjectPlayParticleFX::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (!object->isCharacter())
        return;
    Character *actor = static_cast<Character *>(object);
    switch (effect) {
    case 0:
        actor->triggerBloodPuddle();
        break;
    case 1:
        actor->triggerFire();
        break;
    case 2:
        actor->triggerBigWaterSplash();
        break;
    case 3:
        break;
    case 4:
        actor->triggerBloodExplosion();
        break;
    case 5:
        actor->triggerMiniBloodExplosion();
        break;
    }
}

IMPLEMENT_COMMAND(ObjectPlayProjectileExplosionSound, 5131)

void ObjectPlayProjectileExplosionSound::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object->isCharacter()) {
        int metatype = static_cast<Character *>(object)->projectileMetatype;
        if (metatype != -1) {
            LevelObject *projectile = GameObjectManager::sGom.CreateGameObjectFromMetatype(metatype);
            if (projectile)
                static_cast<Projectile *>(projectile)->explode(false, true);
        }
    }
}

IMPLEMENT_COMMAND(ObjectSetVisible, 5155)

void ObjectSetVisible::setup()
{
    LevelObject *object = script->findObject(objectName);
    if (object->isCharacter()) {
        if (visible)
            object->show(false);
        else
            object->hide(false);
    }
}

IMPLEMENT_COMMAND(ObjectAssign, 5176)

void ObjectAssign::setup()
{
    LevelObject *object = script->findObject(unknown_08);
    Character *actor = script->targetCharacter();
    if (!actor)
        return;
    switch (unknown_0c) {
    case 1:
        actor->unknown_834 = object;
        break;
    case 2:
        if (unknown_08 == 11) {
            actor->setDestination(unknown_08);
        } else if (unknown_08 == 15) {
            actor->setDestination(unknown_08);
        } else if (unknown_08 == 7) {
            if (object && !static_cast<Character *>(object)->isInVehicle())
                actor->aiSetDestination(object);
        } else if (!actor->unknown_914) {
            actor->aiSetDestination(object);
        }
        break;
    case 3:
        actor->target = object;
        break;
    case 4:
        actor->aiSetVehicle(object);
        break;
    }
}

IMPLEMENT_COMMAND(ObjectSetImmobilized, 5232)

void ObjectSetImmobilized::setup()
{
    LevelObject *object = script->target;
    if (!object)
        object = script->findObject(objectName);
    if (object->isCharacter()) {
        if (immobilized)
            static_cast<Character *>(object)->setMass(0.01f);
        else
            static_cast<Character *>(object)->resetMass();
    } else if (object->type->vehicle) {
        if (immobilized)
            static_cast<Vehicle *>(object)->immobilize();
        else
            static_cast<Vehicle *>(object)->mobilize();
    }
}

IMPLEMENT_COMMAND(PlayerSetName, 5269)
IMPLEMENT_CONSTRUCTOR(PlayerSetName)

void PlayerSetName::setup()
{
    Player::s_player->setNameStrID(name);
}

IMPLEMENT_COMMAND(PlayerSwitch, 5282)
IMPLEMENT_CONSTRUCTOR(PlayerSwitch)

void PlayerSwitch::setup()
{
    Player::switchPlayer(static_cast<Player *>(script->findObject(playerName)));
}

IMPLEMENT_COMMAND(PlayerGiveCash, 5296)
IMPLEMENT_CONSTRUCTOR(PlayerGiveCash)

void PlayerGiveCash::setup()
{
    if (cash > 0)
        Player::s_player->addCash(cash, 3000);
    else
        Player::s_player->subCash(-cash);
}

IMPLEMENT_COMMAND(PlayerWaitForTargetInSniperSight, 5309)
IMPLEMENT_CONSTRUCTOR(PlayerWaitForTargetInSniperSight)

void PlayerWaitForTargetInSniperSight::setup()
{
    target = script->findObject(targetName);
    if (highlight) {
        target->showHighlight(0);
        CHudManager::displayOnMinimap(target, true, true);
        MenuMgr::getInstance()->AddTrackingSpot(target);
    }
}

void PlayerWaitForTargetInSniperSight::revert()
{
    if (highlight) {
        target->showHighlight(-1);
        CHudManager::displayOnMinimap(target, false, true);
        MenuMgr::getInstance()->ReleaseTrackingSpot(target);
    }
}

bool PlayerWaitForTargetInSniperSight::update(int elapsed)
{
    if (target != Player::s_player->getTargetInSniperScope())
        return false;
    if (highlight) {
        target->showHighlight(-1);
        CHudManager::displayOnMinimap(target, false, true);
        MenuMgr::getInstance()->ReleaseTrackingSpot(target);
    }
    return true;
}

IMPLEMENT_COMMAND(PlayerStorePosition, 5351)
IMPLEMENT_CONSTRUCTOR(PlayerStorePosition)

void PlayerStorePosition::setup()
{
    Player::s_player->storePosition();
}

IMPLEMENT_COMMAND(PlayerRestorePosition, 5363)
IMPLEMENT_CONSTRUCTOR(PlayerRestorePosition)

void PlayerRestorePosition::setup()
{
    Player::s_player->restorePosition();
}

IMPLEMENT_COMMAND(PlayerSetLevel, 5375)
IMPLEMENT_CONSTRUCTOR(PlayerSetLevel)

IMPLEMENT_COMMAND(PlayerEquip, 5488)
IMPLEMENT_CONSTRUCTOR(PlayerEquip)

void PlayerEquip::setup()
{
    PlayerCustoms *customs = Player::s_player->getCustoms();
    ShopItemManager *shop = Application::s_application->shopItems;
    const char *name = Application::s_application->strings->getString(item);
    ShopItemManager::BodyPart part = shop->getBodyPart(name);
    switch (part) {
    case ShopItemManager::BODY_PART_UNKNOWN_0:
        customs->UnEquipCustonList(part);
        break;
    case ShopItemManager::BODY_PART_UNKNOWN_1:
        customs->UnEquipCustonList(part);
        break;
    case ShopItemManager::BODY_PART_UNKNOWN_2:
        customs->UnEquipCustonList(part);
        break;
    }
    GameString itemName(name);
    CustomItem *custom = customs->GetCustomItem(itemName);
    if (custom)
        customs->Equip(custom);
}

IMPLEMENT_COMMAND(PlayerUnequip, 5515)
IMPLEMENT_CONSTRUCTOR(PlayerUnequip)

void PlayerUnequip::setup()
{
    PlayerCustoms *customs = Player::s_player->getCustoms();
    ShopItemManager *shop = Application::s_application->shopItems;
    ShopItemManager::BodyPart part = shop->getBodyPart(Application::s_application->strings->getString(item));
    switch (part) {
    case ShopItemManager::BODY_PART_UNKNOWN_0:
        customs->UnEquipCustonList(part);
        break;
    case ShopItemManager::BODY_PART_UNKNOWN_1:
        customs->UnEquipCustonList(part);
        break;
    case ShopItemManager::BODY_PART_UNKNOWN_2:
        customs->UnEquipCustonList(part);
        break;
    }
}

IMPLEMENT_COMMAND(PlayerBuy, 5541)
IMPLEMENT_CONSTRUCTOR(PlayerBuy)

void PlayerBuy::setup()
{
    PlayerCustoms *customs = Player::s_player->getCustoms();
    CustomItem *custom = customs->GetCustomItem(item);
    if (custom)
        custom->buy(customs->owner, true);
}

IMPLEMENT_COMMAND(PlayerUnbuy, 5553)
IMPLEMENT_CONSTRUCTOR(PlayerUnbuy)

void PlayerUnbuy::setup()
{
    PlayerCustoms *customs = Player::s_player->getCustoms();
    CustomItem *custom = customs->GetCustomItem(item);
    if (custom)
        custom->unbuy(customs->owner);
}

IMPLEMENT_COMMAND(PlayerLock, 5566)
IMPLEMENT_CONSTRUCTOR(PlayerLock)

void PlayerLock::setup()
{
    CustomItem *custom = Player::s_player->getCustoms()->GetCustomItem(item);
    if (custom)
        custom->locked = 1;
}

IMPLEMENT_COMMAND(PlayerUnlock, 5579)
IMPLEMENT_CONSTRUCTOR(PlayerUnlock)

void PlayerUnlock::setup()
{
    CustomItem *custom = Player::s_player->getCustoms()->GetCustomItem(item);
    if (custom)
        custom->locked = 0;
}

IMPLEMENT_COMMAND(PlayerRecordFakePosition, 5591)
IMPLEMENT_CONSTRUCTOR(PlayerRecordFakePosition)

void PlayerRecordFakePosition::setup()
{
    MenuMgr *menu = MenuMgr::getInstance();
    vec3 position = Player::s_player->GetPosition();
    menu->useFakePosition = true;
    menu->fakePosition = position;
}

IMPLEMENT_COMMAND(PlayerSetInInputs, 5603)

void PlayerSetInInputs::setup()
{
    LevelObject *object = script->target;
    if (object && object->isCharacter() && static_cast<Character *>(object)->isCurrentPlayer())
        Player::s_player->isInInputs(enable);
}

IMPLEMENT_COMMAND(PlayerSetUnlimitedAmmo, 5613)

void PlayerSetUnlimitedAmmo::setup()
{
    WeaponManager::getInstance()->unlimitedAmmo(*Player::s_player->weaponInfos, enable);
}

void PlayerSetUnlimitedAmmo::revert()
{
    WeaponManager::getInstance()->unlimitedAmmo(*Player::s_player->weaponInfos, !enable);
}

IMPLEMENT_COMMAND(PropAttach, 5625)
IMPLEMENT_CONSTRUCTOR(PropAttach)

void PropAttach::revert()
{
    script->findCharacter(actorName)->detachProp();
}

void PropAttach::setup()
{
    Character *actor = script->findCharacter(actorName);
    const Prop *attached = ScriptManager::getInstance()->getProp(prop);
    if (prop >= 0)
        actor->attachProp(attached);
    else
        actor->detachProp();
}

IMPLEMENT_COMMAND(PropShoot, 5652)

void PropShoot::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->getWeapon()->shoot(actor);
}

IMPLEMENT_COMMAND(PropThrow, 5662)

void PropThrow::setup()
{
    Character *actor = script->findCharacter(actorName);
    if (actor->isCurrentPlayer()) {
        Weapon *weapon = WeaponManager::getInstance()->getWeaponOfClass(actor, 4);
        if (weapon && weapon->unknown_100)
            weapon->shoot(actor);
    } else {
        actor->getWeapon()->shoot(actor);
    }
}

IMPLEMENT_COMMAND(PropStopShoot, 5683)

void PropStopShoot::setup()
{
    script->findCharacter(actorName)->stopShooting();
}

IMPLEMENT_COMMAND(ScriptAssign, 5693)
IMPLEMENT_CONSTRUCTOR(ScriptAssign)

void ScriptAssign::setup()
{
    LevelObject *object = script->findObject(objectName);
    const char *name = role.c_str();
    if (strcmp(name, "Subject") == 0) {
        script->target = object;
        return;
    }
    Character *subject = script->targetCharacter();
    if (!subject)
        return;
    if (strcmp(name, "Source") == 0) {
        subject->unknown_834 = object;
    } else if (strcmp(name, "Destination") == 0) {
        if (strcmp(objectName.c_str(), "Cover") == 0) {
            if (subject->isCharacter())
                subject->setDestination(subject->getCoverDestination(), 31, true, false, false);
        } else {
            subject->aiSetDestination(object);
        }
    } else if (strcmp(name, "GuardZone") == 0) {
        subject->aiSetDestination(object);
    } else if (strcmp(name, "Cover") == 0) {
        if (subject->isCharacter())
            subject->setDestination(subject->getCoverDestination(), 31, true, false, false);
    } else if (strcmp(name, "Target") == 0) {
        subject->target = object;
    } else if (strcmp(name, "AttackTarget") == 0) {
        if (subject->isCharacter())
            subject->target = object;
    } else if (strcmp(name, "Vehicle") == 0) {
        if (object->isCharacter())
            subject->aiSetVehicle(static_cast<Character *>(object)->getVehicle());
        else
            subject->aiSetVehicle(object);
    }
}

IMPLEMENT_COMMAND(ScriptLock, 5767)
IMPLEMENT_CONSTRUCTOR(ScriptLock)

void ScriptLock::setup()
{
    ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->lock();
}

void ScriptLock::skipInGame()
{
    setup();
}

IMPLEMENT_COMMAND(ScriptPlay, 5793)
IMPLEMENT_CONSTRUCTOR(ScriptPlay)

void ScriptPlay::setup()
{
    script->playScript(scriptID);
}

void ScriptPlay::revert()
{
    ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->rewind(-1, true);
}

void ScriptPlay::skip()
{
    ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->position = 0;
    script->setState(Script::STATE_FINISHED, Player::CONTEXT_ANY);
}

IMPLEMENT_COMMAND(ScriptPlayRandom, 5816)
IMPLEMENT_CONSTRUCTOR(ScriptPlayRandom)

void ScriptPlayRandom::revert()
{
    ScriptManager::getInstance()->getScript(played, Script::TYPE_MISSION)->lock();
}

void ScriptPlayRandom::setup()
{
    int *ids = scriptIDs;
    played = ids[lrand48() % scriptCount];
    script->playScript(played);
}

IMPLEMENT_COMMAND(ScriptRewindStop, 5834)
IMPLEMENT_CONSTRUCTOR(ScriptRewindStop)

void ScriptRewindStop::setup()
{
    if (StoryManager::getInstance()->mission->getState() != 5) {
        SaveGame save;
        if (save.MiniSaveExists())
            save.MiniSaveLoad();
    }
}

IMPLEMENT_COMMAND(ScriptUnlock, 5853)
IMPLEMENT_CONSTRUCTOR(ScriptUnlock)

void ScriptUnlock::setup()
{
    ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->run();
}

void ScriptUnlock::revert()
{
    ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->lock();
}

IMPLEMENT_COMMAND(ScriptUnlockIfVar, 5882)
IMPLEMENT_CONSTRUCTOR(ScriptUnlockIfVar)

void ScriptUnlockIfVar::revert()
{
    ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->lock();
}

void ScriptUnlockIfVar::setup()
{
    int value = ScriptManager::getInstance()->variables[variable];
    bool unlock;
    switch (comparison) {
    case 9:
        unlock = limit > value;
        break;
    case 10:
        unlock = limit >= value;
        break;
    case 11:
        unlock = limit == value;
        break;
    case 12:
        unlock = limit <= value;
        break;
    case 13:
        unlock = limit < value;
        break;
    default:
        return;
    }
    if (unlock)
        ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->run();
}

IMPLEMENT_COMMAND(StoryEnableWantedForActors, 5928)
IMPLEMENT_CONSTRUCTOR(StoryEnableWantedForActors)

void StoryEnableWantedForActors::setup()
{
    WantedLevelManager::instance()->enabledForActors = enable;
}

void StoryEnableWantedForActors::revert()
{
    WantedLevelManager::instance()->enabledForActors = !enable;
}

IMPLEMENT_COMMAND(StorySetWanted, 5945)
IMPLEMENT_CONSTRUCTOR(StorySetWanted)

void StorySetWanted::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing StorySetWanted(%i)\n", this, level);
    WantedLevelManager::instance()->forceWantedLevel(level);
}

IMPLEMENT_COMMAND(StoryRaiseWanted, 5958)
IMPLEMENT_CONSTRUCTOR(StoryRaiseWanted)

void StoryRaiseWanted::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing StoryRaiseWanted(%i)\n", this, level);
    WantedLevelManager *wanted = WantedLevelManager::instance();
    if (level > wanted->level)
        WantedLevelManager::instance()->forceWantedLevel(level);
}

IMPLEMENT_COMMAND(StoryDropWanted, 5975)
IMPLEMENT_CONSTRUCTOR(StoryDropWanted)

void StoryDropWanted::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing StoryDropWanted(%i)\n", this, level);
    WantedLevelManager *wanted = WantedLevelManager::instance();
    if (level < wanted->level)
        WantedLevelManager::instance()->forceWantedLevel(level);
}

IMPLEMENT_COMMAND(StoryWaitWantedLevel, 5992)
IMPLEMENT_CONSTRUCTOR(StoryWaitWantedLevel)

void StoryWaitWantedLevel::setup()
{
}

bool StoryWaitWantedLevel::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing StoryWaitWantedLevel(%i)\n", this, level);
    if (JumpParentMarker::s_isInSlowMotion)
        return false;
    if (atLeast) {
        int current = WantedLevelManager::getInstance()->level;
        return level <= current;
    }
    int current = WantedLevelManager::getInstance()->level;
    return level >= current;
}

IMPLEMENT_COMMAND(StoryLockWantedLevel, 6018)
IMPLEMENT_CONSTRUCTOR(StoryLockWantedLevel)

void StoryLockWantedLevel::setup()
{
    ScriptManager::getInstance()->lockWantedLevel(minimum, maximum, locked);
}

void StoryLockWantedLevel::revert()
{
    ScriptManager::getInstance()->lockWantedLevel(minimum, maximum, false);
}

IMPLEMENT_COMMAND(StorySetWantedLevelRange, 6035)

void StorySetWantedLevelRange::revert()
{
    WantedLevelManager::instance()->resetWantedLevelRange();
}

void StorySetWantedLevelRange::setup()
{
    WantedLevelManager::instance()->setWantedLevelRange(minimum, maximum);
}

IMPLEMENT_COMMAND(StoryRemAllFail, 6047)
IMPLEMENT_CONSTRUCTOR(StoryRemAllFail)

void StoryRemAllFail::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing StoryRemAllFail()\n", this);
    StoryManager::getInstance()->clearFailConditions();
}

IMPLEMENT_COMMAND(StoryTimer, 6060)
IMPLEMENT_CONSTRUCTOR(StoryTimer)

void StoryTimer::setup()
{
    remaining = duration;
    Mission *mission = StoryManager::getInstance()->mission;
    mission->registerCondition(new (SOURCE_FILE, 6070, 1) MissionConditionBeQuick(remaining, text));
}

IMPLEMENT_COMMAND(StoryWaitEscape, 6074)
IMPLEMENT_CONSTRUCTOR(StoryWaitEscape)

void StoryWaitEscape::setup()
{
}

bool StoryWaitEscape::hasEscapedFrom(const LevelObject &object, int distance) const
{
    bool escaped = distance * distance < (Player::s_player->GetPosition() - object.GetPosition()).getLengthSQ();
    if (!escaped) {
        if (object.type->vehicle)
            escaped = static_cast<const Vehicle &>(object).unknown_791;
        else if (object.isCharacter())
            escaped = object.isDead();
    }
    return escaped;
}

bool StoryWaitEscape::update(int elapsed)
{
    if (JumpParentMarker::s_isInSlowMotion)
        return false;
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing StoryWaitEscape()\n", this);
    bool done = true;
    const EscapeTarget *target = StoryManager::getInstance()->getEscapeList().start;
    const EscapeTarget *last = StoryManager::getInstance()->getEscapeList().finish;
    for (; target != last; ++target) {
        LevelObject *object = target->object;
        int distance = target->distance;
        if (object->isCharacter()) {
            Character *character = static_cast<Character *>(object);
            if (character->getVehicle()) {
                character->getVehicle()->showHighlight(object->highlight);
                object->setHighlightVisible(false);
            } else {
                object->setHighlightVisible(true);
            }
        }
        if (!hasEscapedFrom(*object, distance)) {
            done = false;
        } else if (object->isDead() && object->hasHighlight()) {
            if (object->isCharacter() && static_cast<Character *>(object)->getVehicle()) {
                Vehicle *vehicle = static_cast<Character *>(object)->getVehicle();
                if (vehicle->hasHighlight() && vehicle->highlight == object->highlight)
                    vehicle->showHighlight(-1);
            }
            object->showHighlight(-1);
            CHudManager::getInstance()->displayOnMinimap(object, false, true);
            MenuMgr::getInstance()->trackingSpots.remove(object);
        }
    }
    if (done)
        clean();
    return done;
}

IMPLEMENT_COMMAND(StoryWait, 6207)
IMPLEMENT_CONSTRUCTOR(StoryWait)

void StoryWait::setup()
{
    remaining = -1;
}

bool StoryWait::update(int elapsed)
{
    if (remaining == -1)
        remaining = duration;
    else
        remaining -= elapsed;
    if (remaining < 0) {
        remaining = -1;
        return true;
    }
    return false;
}

IMPLEMENT_COMMAND(StoryWaitBeaten, 6237)
IMPLEMENT_CONSTRUCTOR(StoryWaitBeaten)

void StoryWaitBeaten::setup()
{
    targets.clear();
    addTarget(targetName1.c_str());
    addTarget(targetName2.c_str());
    addTarget(targetName3.c_str());
    addTarget(targetName4.c_str());
    addTarget(targetName5.c_str());
}

void StoryWaitBeaten::revert()
{
    removeTarget(targetName1.c_str());
    removeTarget(targetName2.c_str());
    removeTarget(targetName3.c_str());
    removeTarget(targetName4.c_str());
    removeTarget(targetName5.c_str());
}

bool StoryWaitBeaten::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing StoryWaitBeaten()\n", this);
    StoryManager *manager = StoryManager::getInstance();
    manager->updateHitList(targets, false, true);
    return manager->getNumHitTargets(targets) == 0;
}

void StoryWaitBeaten::addTarget(const char *name)
{
    if (*name) {
        LevelObject *object = script->findObject(name);
        StoryManager::getInstance()->addHitTarget(targets, object);
        if (object->type->kind == TypeInfo::KIND_NPC) {
            static_cast<NPC *>(object)->tagForKill(true, true);
            static_cast<NPC *>(object)->unknown_903 = true;
        } else if (object->type->vehicle) {
            static_cast<Vehicle *>(object)->tagForKill(true, true);
        } else if (object->type->hasFlag(TypeInfo::USABLE)) {
            static_cast<UsableObject *>(object)->tagForKill(true, true);
        }
    }
}

void StoryWaitBeaten::removeTarget(const char *name)
{
    if (*name) {
        LevelObject *object = script->findObject(name);
        MenuMgr::getInstance()->trackingSpots.remove(object);
        StoryManager::getInstance()->removeHitTarget(targets, object);
        if (object->type->kind == TypeInfo::KIND_NPC) {
            static_cast<NPC *>(object)->tagForKill(false, true);
            static_cast<NPC *>(object)->unknown_903 = false;
        } else if (object->type->vehicle) {
            static_cast<Vehicle *>(object)->tagForKill(false, true);
        } else if (object->type->hasFlag(TypeInfo::USABLE)) {
            static_cast<UsableObject *>(object)->tagForKill(false, true);
        }
    }
}

IMPLEMENT_COMMAND(StoryWaitCheckpoint, 6322)
IMPLEMENT_CONSTRUCTOR(StoryWaitCheckpoint)

bool StoryWaitCheckpoint::update(int elapsed)
{
    return UpdateCheckpoint(static_cast<Checkpoint *>(script->target), true, unknown_10, unknown_14 && unknown_15);
}

const char *StoryWaitCheckpoint::getCheckpointName() const
{
    return checkpointName.c_str();
}

void StoryWaitCheckpoint::suspend()
{
    if (unknown_14) {
        LevelObject *object = script->findObject(checkpointName);
        CHudManager::displayOnMinimap(object, false, true);
        MenuMgr::getInstance()->ReleaseTrackingSpot(object);
        GameObjectManager::sGom.disable(object, false);
        GPSManager::getInstance()->unsetMissionDestination(object->GetPosition());
    }
}

void StoryWaitCheckpoint::resume()
{
    if (unknown_14 && unknown_15) {
        LevelObject *object = script->findObject(checkpointName);
        CHudManager::displayOnMinimap(object, true, true);
        MenuMgr::getInstance()->AddTrackingSpot(object);
        GameObjectManager::sGom.enable(object);
        GPSManager::getInstance()->setMissionDestination(object->GetPosition());
    }
}

void StoryWaitCheckpoint::setup()
{
    Checkpoint *object = static_cast<Checkpoint *>(script->findObject(checkpointName));
    script->target = object;
    GameObjectManager::sGom.enable(object);
    if (checkpoint >= 0)
        object->unknown_88 = checkpoint;
    if (unknown_14) {
        if (object->unknown_96 && object->id != 128 && object->id != 137 && object->id != 152 && object->id != 138)
            GPSManager::getInstance()->setMissionDestination(object->GetPosition());
    } else {
        object->unknown_96 = false;
        object->unnamedSlot66();
    }
}

void StoryWaitCheckpoint::skip()
{
    LevelObject *object = script->target;
    if (object->isEnabled())
        GameObjectManager::sGom.disable(object, false);
    Player::s_player->moveTo(object);
    ScriptManager::getInstance()->objectiveText = -1;
    CHudManager::displayOnMinimap(object, false, true);
    MenuMgr::getInstance()->trackingSpots.remove(object);
    GPSManager::getInstance()->unsetMissionDestination(object->GetPosition());
}

void StoryWaitCheckpoint::skipInGame()
{
    LevelObject *object = script->findObject(checkpointName);
    if (object->isEnabled())
        GameObjectManager::sGom.disable(object, false);
    ScriptManager::getInstance()->objectiveText = -1;
    CHudManager::displayOnMinimap(object, false, true);
    MenuMgr::getInstance()->trackingSpots.remove(object);
    GPSManager::getInstance()->unsetMissionDestination(object->GetPosition());
}

void StoryWaitCheckpoint::revert()
{
    if (script->findObject(checkpointName)->type->kind == TypeInfo::KIND_UNKNOWN_22)
        return;
    LevelObject *object = script->findObject(checkpointName);
    GameObjectManager::sGom.disable(object, false);
    CHudManager::getInstance()->displayOnMinimap(object, false, true);
    MenuMgr::getInstance()->trackingSpots.remove(object);
    GPSManager::getInstance()->unsetMissionDestination(object->GetPosition());
}

IMPLEMENT_COMMAND(StoryWaitDetected, 6594)

void StoryWaitDetected::setup()
{
    Player::s_player->watchDetection = true;
    Player::s_player->detected = false;
}

void StoryWaitDetected::revert()
{
    Player::s_player->watchDetection = false;
    Player::s_player->detected = false;
}

bool StoryWaitDetected::Update(float elapsed)
{
    if (!Player::s_player->detected)
        return false;
    Player::s_player->watchDetection = false;
    Player::s_player->detected = false;
    return true;
}

IMPLEMENT_COMMAND(StoryWaitCheckpointVehicle, 6619)
IMPLEMENT_CONSTRUCTOR(StoryWaitCheckpointVehicle)

void StoryWaitCheckpointVehicle::setup()
{
    script->target = script->findObject(checkpointName);
    GameObjectManager::sGom.disable(script->target, false);
}

void StoryWaitCheckpointVehicle::revert()
{
    if (script->findObject(checkpointName)->type->kind == TypeInfo::KIND_UNKNOWN_22)
        return;
    LevelObject *object = script->findObject(checkpointName);
    GameObjectManager::sGom.disable(object, false);
    CHudManager::getInstance()->displayOnMinimap(object, false, true);
    MenuMgr::getInstance()->trackingSpots.remove(object);
}

bool StoryWaitCheckpointVehicle::update(int elapsed)
{
    Checkpoint *checkpoint = static_cast<Checkpoint *>(script->target);
    size_t length = strlen(vehicleName.c_str());
    Vehicle *vehicle = Player::s_player->getVehicle();
    bool rightVehicle;
    if (!vehicle)
        rightVehicle = false;
    else if (length <= 1)
        rightVehicle = true;
    else
        rightVehicle = vehicle->name.c_str() && strcmp(vehicle->name.c_str(), vehicleName.c_str()) == 0;
    if (UpdateCheckpoint(checkpoint, false, -1, true)) {
        if (rightVehicle) {
            UpdateCheckpoint(checkpoint, true, -1, true);
            return true;
        }
        if (ScriptManager::getInstance()->objectiveText != wrongVehicleText) {
            StoryManager::getInstance()->missionObjective(wrongVehicleText, false);
            ScriptManager::getInstance()->objectiveText = wrongVehicleText;
        }
    } else if (vehicle) {
        if (ScriptManager::getInstance()->objectiveText != -1) {
            ScriptManager::getInstance()->objectiveText = -1;
            StoryManager::getInstance()->missionObjective(leaveVehicleText, false);
        }
    } else if (ScriptManager::getInstance()->objectiveText == -1) {
        ScriptManager::getInstance()->objectiveText = StoryManager::getInstance()->mission->getLastObjectiveText();
        StoryManager::getInstance()->missionObjective(enterVehicleText, false);
    } else if (ScriptManager::getInstance()->objectiveText == wrongVehicleText) {
        ScriptManager::getInstance()->objectiveText = -1;
    }
    return false;
}

IMPLEMENT_COMMAND(StoryWaitCondition, 6705)
IMPLEMENT_CONSTRUCTOR(StoryWaitCondition)

void StoryWaitCondition::setup()
{
    targetCount = 0;
    for (int i = 0; i < 10; i++)
        targets[i] = 0;
    addTarget(targetName1.c_str());
    addTarget(targetName2.c_str());
    addTarget(targetName3.c_str());
    addTarget(targetName4.c_str());
    addTarget(targetName5.c_str());
    addTarget(targetName6.c_str());
    addTarget(targetName7.c_str());
    addTarget(targetName8.c_str());
    addTarget(targetName9.c_str());
    addTarget(targetName10.c_str());
}

bool StoryWaitCondition::update(int elapsed)
{
    int count;
    const int *properties = ScriptManager::getInstance()->getInterruptConditionList(unknown_08, count);
    for (int i = 0; i < 10 && targets[i]; i++) {
        for (int j = 0; j < count; j++) {
            if (targets[i]->getProperty(properties[j]))
                return true;
        }
    }
    return false;
}

void StoryWaitCondition::addTarget(const char *name)
{
    if (*name) {
        LevelObject *object = script->findObject(name);
        targets[targetCount++] = object;
    }
}

void StoryWaitCondition::removeTarget(const char *name)
{
    if (*name) {
        LevelObject *object = script->findObject(name);
        for (int i = 0; i < targetCount; i++) {
            if (object == targets[i]) {
                targets[i] = targets[targetCount];
                targets[targetCount] = 0;
                targetCount--;
            }
        }
    }
}

void StoryWaitCondition::revert()
{
    removeTarget(targetName1.c_str());
    removeTarget(targetName2.c_str());
    removeTarget(targetName3.c_str());
    removeTarget(targetName4.c_str());
    removeTarget(targetName5.c_str());
    removeTarget(targetName6.c_str());
    removeTarget(targetName7.c_str());
    removeTarget(targetName8.c_str());
    removeTarget(targetName9.c_str());
    removeTarget(targetName10.c_str());
}

IMPLEMENT_COMMAND(StoryWaitKilled, 6798)
IMPLEMENT_CONSTRUCTOR(StoryWaitKilled)

void StoryWaitKilled::setup()
{
    waiting = unknown_08;
    targets.clear();
    addTarget(targetName1.c_str(), unknown_08);
    addTarget(targetName2.c_str(), unknown_08);
    addTarget(targetName3.c_str(), unknown_08);
    addTarget(targetName4.c_str(), unknown_08);
    addTarget(targetName5.c_str(), unknown_08);
    addTarget(targetName6.c_str(), unknown_08);
    addTarget(targetName7.c_str(), unknown_08);
    addTarget(targetName8.c_str(), unknown_08);
    addTarget(targetName9.c_str(), unknown_08);
    addTarget(targetName10.c_str(), unknown_08);
}

bool StoryWaitKilled::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing WaitKilled()\n", this);
    StoryManager *manager = StoryManager::getInstance();
    manager->updateHitList(targets, true, waiting);
    return manager->getNumHitTargets(targets) == 0;
}

void StoryWaitKilled::revert()
{
    removeTarget(targetName1.c_str());
    removeTarget(targetName2.c_str());
    removeTarget(targetName3.c_str());
    removeTarget(targetName4.c_str());
    removeTarget(targetName5.c_str());
    removeTarget(targetName6.c_str());
    removeTarget(targetName7.c_str());
    removeTarget(targetName8.c_str());
    removeTarget(targetName9.c_str());
    removeTarget(targetName10.c_str());
}

void StoryWaitKilled::addTarget(const char *name, bool tracked)
{
    if (*name) {
        LevelObject *object = script->findObject(name);
        StoryManager::getInstance()->addHitTarget(targets, object);
        if (object->type->kind == TypeInfo::KIND_NPC)
            static_cast<NPC *>(object)->tagForKill(true, tracked);
        else if (object->type->vehicle)
            static_cast<Vehicle *>(object)->tagForKill(true, tracked);
        else if (object->type->hasFlag(TypeInfo::USABLE))
            static_cast<UsableObject *>(object)->tagForKill(true, tracked);
        if (tracked)
            MenuMgr::getInstance()->AddTrackingSpot(object);
    }
}

void StoryWaitKilled::removeTarget(const char *name)
{
    if (*name && waiting) {
        LevelObject *object = script->findObject(name);
        MenuMgr::getInstance()->ReleaseTrackingSpot(object);
        StoryManager::getInstance()->removeHitTarget(targets, object);
        tagForKill(object, false, true);
    }
}

IMPLEMENT_COMMAND(StoryWaitLevel, 6912)
IMPLEMENT_CONSTRUCTOR(StoryWaitLevel)

void StoryWaitLevel::setup()
{
}

int StoryWaitLevel::getLevel() const
{
    return level;
}

bool StoryWaitLevel::update(int elapsed)
{
    return level <= Player::s_player->level || Player::s_player->level == -1;
}

IMPLEMENT_COMMAND(StoryWaitObjectRelease, 6934)
IMPLEMENT_CONSTRUCTOR(StoryWaitObjectRelease)

void StoryWaitObjectRelease::setup()
{
    script->target = GameObjectManager::sGom.GetGameObjectByName(objectName.c_str(), false);
}

bool StoryWaitObjectRelease::update(int elapsed)
{
    LevelObject *object = script->target;
    if (!object || !object->isEnabled())
        return true;
    return GameObjectManager::sGom.isBeingPurged(object);
}

IMPLEMENT_COMMAND(WaitForPlayerLanding, 6956)
IMPLEMENT_CONSTRUCTOR(WaitForPlayerLanding)

bool WaitForPlayerLanding::update(int elapsed)
{
    return !Player::s_player->getVehicle()
        || (Player::s_player->getVehicle()
            && (!Player::s_player->getVehicle()->isAirborne() || Player::s_player->getVehicle()->unknown_795));
}

IMPLEMENT_COMMAND(StoryWaitPhoto, 6968)
IMPLEMENT_CONSTRUCTOR(StoryWaitPhoto)

bool StoryWaitPhoto::update(int elapsed)
{
    return false;
}

void StoryWaitPhoto::revert()
{
    end();
}

void StoryWaitPhoto::setup()
{
    LevelObject *object = script->findObject(targetName);
    script->target = object;
    object->showHighlight(0);
    CHudManager::displayOnMinimap(object, true, true);
    MenuMgr::getInstance()->AddTrackingSpot(object);
    unknown_18 = Player::s_player->getWeapon()->clip;
    unknown_1c = false;
    unknown_14 = 2000;
}

void StoryWaitPhoto::end()
{
    LevelObject *object = script->findObject(targetName);
    object->showHighlight(-1);
    CHudManager::displayOnMinimap(object, false, true);
    MenuMgr::getInstance()->trackingSpots.remove(object);
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->setWarning(-1);
    if (Player::s_player->isInSnipingHUD()) {
        Application::s_application->controlManager->exitSniping(true, false);
        CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
    }
}

IMPLEMENT_COMMAND(StoryWaitScript, 7012)
IMPLEMENT_CONSTRUCTOR(StoryWaitScript)

void StoryWaitScript::setup()
{
    playCount = ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->playCount;
}

bool StoryWaitScript::update(int elapsed)
{
    return playCount < ScriptManager::getInstance()->getScript(scriptID, Script::TYPE_MISSION)->playCount;
}

IMPLEMENT_COMMAND(StoryWaitStolen, 7029)
IMPLEMENT_CONSTRUCTOR(StoryWaitStolen)

void StoryWaitStolen::setup()
{
    script->target = script->findObject(vehicleName);
    LevelObject *vehicle = script->target;
    if (highlight) {
        vehicle->showHighlight(1);
        CHudManager::displayOnMinimap(vehicle, true, true);
        MenuMgr::getInstance()->AddTrackingSpot(vehicle);
        GPSManager::getInstance()->setMissionDestination(vehicle->GetPosition());
    }
}

void StoryWaitStolen::skip()
{
    LevelObject *vehicle = script->target;
    if (highlight) {
        vehicle->showHighlight(-1);
        CHudManager::displayOnMinimap(vehicle, false, true);
        MenuMgr::getInstance()->ReleaseTrackingSpot(vehicle);
        GPSManager::getInstance()->clear();
    }
}

void StoryWaitStolen::revert()
{
    LevelObject *vehicle = script->target;
    if (highlight) {
        vehicle->showHighlight(-1);
        CHudManager::displayOnMinimap(vehicle, false, true);
        MenuMgr::getInstance()->ReleaseTrackingSpot(vehicle);
        GPSManager::getInstance()->clear();
    }
}

bool StoryWaitStolen::update(int elapsed)
{
    LevelObject *vehicle = script->target;
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing WaitStolen(%s)\n", this, vehicle->getIdString().c_str());
    if (Player::s_player->getVehicle() == vehicle && Player::s_player->isInVehicle()) {
        if (highlight) {
            vehicle->showHighlight(-1);
            CHudManager::displayOnMinimap(vehicle, false, true);
            MenuMgr::getInstance()->ReleaseTrackingSpot(vehicle);
            GPSManager::getInstance()->clear();
        }
        return true;
    }
    return false;
}

IMPLEMENT_COMMAND(StoryFail, 7104)

bool StoryFail::update(int elapsed)
{
    return false;
}

void StoryFail::setup()
{
    if (!StoryManager::getInstance()->isMissionSkipping()) {
        StoryManager::getInstance()->setFailureStringID(text);
        StoryManager::getInstance()->mission->setFailureCause(text);
        StoryManager::getInstance()->mission->setState(Mission::STATE_FAILED);
    }
}

IMPLEMENT_COMMAND(SystemPlayMusic, 7123)
IMPLEMENT_CONSTRUCTOR(SystemPlayMusic)

void SystemPlayMusic::revert()
{
    SoundManager::getInstance()->stop(music.c_str(), 1.0f);
}

bool SystemPlayMusic::update(int elapsed)
{
    playSound(SoundManager::getInstance(), music.c_str(), loop == 1);
    return true;
}

IMPLEMENT_COMMAND(SystemStopMusic, 7147)
IMPLEMENT_CONSTRUCTOR(SystemStopMusic)

bool SystemStopMusic::update(int elapsed)
{
    SoundManager::getInstance()->stop(music.c_str(), 1.0f);
    return true;
}

void SystemStopMusic::skip()
{
    SoundManager::getInstance()->stop(music.c_str(), 1.0f);
}

IMPLEMENT_COMMAND(SystemPlaySfx, 7171)
IMPLEMENT_CONSTRUCTOR(SystemPlaySfx)

void SystemPlaySfx::revert()
{
    SoundManager::getInstance()->stop(sound.c_str(), 0.5f);
}

void SystemPlaySfx::skip()
{
    if (ScriptManager::getInstance()->isInBdaeCinematic())
        SoundManager::getInstance()->stop(sound.c_str(), 0.5f);
}

bool SystemPlaySfx::update(int elapsed)
{
    playSound(SoundManager::getInstance(), sound.c_str(), false);
    return true;
}

IMPLEMENT_COMMAND(SystemPushMenu, 7204)
IMPLEMENT_CONSTRUCTOR(SystemPushMenu)

void SystemPushMenu::setup()
{
    switch (menu) {
    case 0:
        StateMachine::getInstance()->pushState<GSWeaponShopMenu>();
        break;
    case 1:
        StateMachine::getInstance()->pushState<GSCustomShopMenu>();
        break;
    }
}

IMPLEMENT_COMMAND(SystemOpenShop, 7224)
IMPLEMENT_CONSTRUCTOR(SystemOpenShop)

IMPLEMENT_COMMAND(SystemCloseShop, 7246)
IMPLEMENT_CONSTRUCTOR(SystemCloseShop)

void SystemCloseShop::setup()
{
    MenuMgr::getInstance()->EnterShopMenu(false);
    Player *player = Player::s_player;
    if (!player->isInVehicle() && !player->unknown_623 && !player->unknown_624 && !player->unknown_778)
        player->Stop();
}

IMPLEMENT_COMMAND(SystemStopSfx, 7265)
IMPLEMENT_CONSTRUCTOR(SystemStopSfx)

bool SystemStopSfx::update(int elapsed)
{
    SoundManager::getInstance()->stop(sound.c_str(), 0.5f);
    return true;
}

void SystemStopSfx::skip()
{
    if (ScriptManager::getInstance()->isInBdaeCinematic())
        SoundManager::getInstance()->stop(sound.c_str(), 0.5f);
}

IMPLEMENT_COMMAND(SystemRandom, 7292)
IMPLEMENT_CONSTRUCTOR(SystemRandom)

void SystemRandom::setup()
{
    int value = lrand48();
    script->target->setProperty(property, value % (maximum - minimum) + minimum);
}

IMPLEMENT_COMMAND(SystemRepeatRandom, 7305)
IMPLEMENT_CONSTRUCTOR(SystemRepeatRandom)

void SystemRepeatRandom::setup()
{
}

bool SystemRepeatRandom::update(int elapsed)
{
    timer -= elapsed * 10;
    if (ScriptManager::debugOn)
        glf::Console::Println("DT %i\t timeleft %i\n", elapsed, timer);
    if (timer > 0)
        return true;
    int value = lrand48() % (maximum - minimum) + minimum;
    if (ScriptManager::debugOn)
        glf::Console::Println("RESET with value %i!!!\n", value);
    script->target->setProperty(0, value);
    timer = interval;
    return true;
}

IMPLEMENT_COMMAND(SystemSpawnEnable, 7333)
IMPLEMENT_CONSTRUCTOR(SystemSpawnEnable)

void SystemSpawnEnable::setup()
{
    gSpawnMgr.EnableSpawns(enable);
}

void SystemSpawnEnable::skipInGame()
{
    gSpawnMgr.EnableSpawns(true);
}

void SystemSpawnEnable::revert()
{
    gSpawnMgr.EnableSpawns(true);
}

IMPLEMENT_COMMAND(SystemPreventSpawnInFrontOfVehicle, 7355)
IMPLEMENT_CONSTRUCTOR(SystemPreventSpawnInFrontOfVehicle)

void SystemPreventSpawnInFrontOfVehicle::revert()
{
    gSpawnMgr.SetChasedVehicle(0);
}

void SystemPreventSpawnInFrontOfVehicle::setup()
{
    Vehicle *vehicle = script->findVehicle(vehicleName);
    if (prevent)
        gSpawnMgr.SetChasedVehicle(vehicle);
    else
        gSpawnMgr.SetChasedVehicle(0);
}

IMPLEMENT_COMMAND(SystemSwitchLocation, 7381)
IMPLEMENT_CONSTRUCTOR(SystemSwitchLocation)

void SystemSwitchLocation::setup()
{
    if (GS3DStuff::GetCurrentLocation() == location)
        GS3DStuff::SwitchLocation(2);
    else
        GS3DStuff::SwitchLocation(location);
}

IMPLEMENT_COMMAND(SystemWaitForStreaming, 7400)
IMPLEMENT_CONSTRUCTOR(SystemWaitForStreaming)

void SystemWaitForStreaming::skip()
{
    Player::s_player->unknown_6b0 = true;
}

bool SystemWaitForStreaming::needCleanUp(LevelObject *object)
{
    return object->isCharacter();
}

void SystemWaitForStreaming::setup()
{
    if (waitForStreaming)
        ScriptManager::getInstance()->WaitForStreaming(true);
    unknown_14 = 0;
    unknown_1c = 0;
    unknown_18 = 0;
    unknown_20 = 0;
    unknown_24 = false;
}

void SystemWaitForStreaming::cleanUp(LevelObject *object)
{
    if (object->isCharacter()) {
        Character *actor = static_cast<Character *>(object);
        resetAnimator(&actor->animator);
        actor->unknown_6b0 = false;
    }
}

bool SystemWaitForStreaming::update(int elapsed)
{
    int step = unknown_14;
    if (step == 0) {
        if (unknown_18 > 4) {
            GameObjectManager::sGom.testGameObjects(0, needCleanUp, cleanUp);
            resetAnimator(&Player::s_player->animator);
            Player::s_player->unknown_6b0 = false;
            unknown_14 = 1;
        }
    } else if (step == 1) {
        bool done = GS3DStuff::IsAllStreamingDone();
        g_Loading = true;
        if (unknown_20 > 2000) {
            unknown_24 = true;
            ScriptManager::getInstance()->showLoading();
        }
        if (done) {
            if (unknown_18 > 3)
                unknown_14 = 2;
        } else {
            unknown_18 = 0;
            glf::Thread::Sleep(16);
        }
    } else if (step == 2) {
        g_Loading = false;
        if (unknown_24) {
            ScriptManager::getInstance()->hideLoading();
            unknown_24 = false;
        }
        if (unknown_18 > 10) {
            Player::s_player->unknown_6b0 = true;
            return true;
        }
    }
    if (step != unknown_14) {
        unknown_18 = 0;
        unknown_1c = 0;
    } else {
        unknown_18++;
        unknown_1c += elapsed;
    }
    unknown_20 += elapsed;
    return false;
}

IMPLEMENT_COMMAND(SystemDebug, 7550)
IMPLEMENT_CONSTRUCTOR(SystemDebug)

void SystemDebug::setup()
{
}

IMPLEMENT_COMMAND(SystemSkipCurrentMission, 7563)
IMPLEMENT_CONSTRUCTOR(SystemSkipCurrentMission)

void SystemSkipCurrentMission::setup()
{
    script->lock();
    Mission *mission = StoryManager::getInstance()->mission;
    if (mission && mission->mission(mission->unknown_14)) {
        playSound(SoundManager::getInstance(), "menu_ok", false);
        StoryManager::getInstance()->missionSkip();
    }
    Player::s_player->MoveTo(386);
    ScriptManager::getInstance()->WaitForStreaming(true);
}

IMPLEMENT_COMMAND(SystemActivateStreaming, 7590)
IMPLEMENT_CONSTRUCTOR(SystemActivateStreaming)

void SystemActivateStreaming::setup()
{
    gIsStreamingEnabled = enable;
}

IMPLEMENT_COMMAND(SystemActivateSpawn, 7602)
IMPLEMENT_CONSTRUCTOR(SystemActivateSpawn)

void SystemActivateSpawn::setup()
{
    SpawnMgr::Get()->Pause(!enable);
}

IMPLEMENT_COMMAND(SystemOpenMenu, 7615)
IMPLEMENT_CONSTRUCTOR(SystemOpenMenu)

void SystemOpenMenu::setup()
{
    glf::AndroidSetClearFrames(10);
    if (menuName == "InGameMenu")
        StateMachine::getInstance()->pushState<GSInGameMenu>();
}

IMPLEMENT_COMMAND(SystemCloseMenu, 7638)
IMPLEMENT_CONSTRUCTOR(SystemCloseMenu)

void SystemCloseMenu::setup()
{
    StateMachine *states = StateMachine::getInstance();
    if (menuName == "InGameMenu") {
        if (closeMenu<GSInGameMenu>(states) || closeMenu<GSCashShopMenu>(states)
            || closeMenu<GSCustomShopMenu>(states) || closeMenu<GSWeaponShopMenu>(states))
            return;
        closeMenu<GSCarRentalMenu>(states);
    }
}

IMPLEMENT_COMMAND(SystemSetLightZone, 7686)
IMPLEMENT_CONSTRUCTOR(SystemSetLightZone)

void SystemSetLightZone::setup()
{
    DayTime::Get()->SetCinematicLightZone(zoneName, unknown_08);
}

IMPLEMENT_COMMAND(SystemActivateHud, 7698)
IMPLEMENT_CONSTRUCTOR(SystemActivateHud)

void SystemActivateHud::setup()
{
    if (activate && !MenuMgr::getInstance()->cinematicLayout && MenuMgr::getInstance()->hudHidden) {
        CHudManager::getInstance()->show();
        CHudManager::getInstance()->activateScreen();
        CHudManager::getInstance()->unlock();
        MenuMgr::getInstance()->hudHidden = false;
    } else if (!activate) {
        CHudManager::getInstance()->hide();
        CHudManager::getInstance()->deactivateScreen();
        CHudManager::getInstance()->lock();
    }
}

IMPLEMENT_COMMAND(RaceStart, 7723)
IMPLEMENT_CONSTRUCTOR(RaceStart)

void RaceStart::revert()
{
    StoryManager::getInstance()->race->reset();
}

void RaceStart::setup()
{
    script->target = script->findObject(pathName);
    StoryManager::s_raceTimer = 3000;
    StoryManager::getInstance()->race->setPlayerPath(static_cast<const Path *>(script->target));
    StoryManager::getInstance()->race->ready();
    WantedLevelManager *wanted = WantedLevelManager::instance();
    wanted->storeWantedLevel();
    wanted->resetWantedLevel();
    wanted->lock(0);
    StoryManager::getInstance()->missionObjective(12788, true);
}

bool RaceStart::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing StartRace(%s)\n", this, pathName.c_str());
    SoundManager *sounds = SoundManager::getInstance();
    if (MenuMgr::getInstance()->cinematicLayout)
        return false;
    if (!ScriptManager::getInstance()->areBlockingCommandsSkipped() && StoryManager::s_raceTimer > 0) {
        StoryManager::s_raceTimer -= elapsed;
        if (StoryManager::s_raceTimer < 0)
            StoryManager::s_raceTimer = 0;
        int seconds = (StoryManager::s_raceTimer + 1000) / 1000;
        if (seconds != StoryManager::s_raceTimeSeconds) {
            static char text[12];
            StoryManager::s_raceTimeSeconds = seconds;
            sprintf(text, "%d", seconds);
            if (MenuMgr::getInstance()->textLayout)
                MenuMgr::getInstance()->textLayout->setRaceTimer(text);
            playSound(sounds, "race_321", false);
        }
        CHudManager::getInstance()->deactivateScreen();
        CHudManager::getInstance()->lock();
        return false;
    }
    playSound(sounds, "race_go", false);
    Race *race = StoryManager::getInstance()->race;
    race->setPlayerPath(static_cast<const Path *>(script->target));
    race->go();
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->setRaceTimer(Application::s_application->strings->getString(0x31f3));
    CHudManager::getInstance()->show();
    StoryManager::s_raceTimer = 2000;
    CHudManager::getInstance()->activateScreen();
    CHudManager::getInstance()->unlock();
    return true;
}

IMPLEMENT_COMMAND(RaceAddRival, 7814)
IMPLEMENT_CONSTRUCTOR(RaceAddRival)

void RaceAddRival::setup()
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing RaceAddRival(%s,%s,%d)\n", this, pathName.c_str(), vehicleName.c_str(), speed);
    const Path *path = static_cast<const Path *>(script->findObject(pathName));
    Vehicle *vehicle = script->findVehicle(vehicleName);
    Character *driver = vehicle->getDriver();
    if (!driver)
        driver = GameObjectManager::sGom.spawnNPCInVehicle(vehicle, -1, 0);
    StoryManager::getInstance()->race->addOpponent(driver, path, speed);
    driver->canFight = false;
    driver->canFightPlayer = false;
}

IMPLEMENT_COMMAND(RaceWaitEnded, 7837)
IMPLEMENT_CONSTRUCTOR(RaceWaitEnded)

void RaceWaitEnded::setup()
{
}

void RaceWaitEnded::skip()
{
    WantedLevelManager::instance()->unlock();
    WantedLevelManager::instance()->restoreWantedLevel();
}

bool RaceWaitEnded::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing WaitRaceEnded()\n", this);
    Race *race = StoryManager::getInstance()->race;
    ScriptManager *manager = ScriptManager::getInstance();
    bool won = false;
    if (!StoryManager::getInstance()->isMissionSkipping()) {
        if (race->evaluate() && !manager->areBlockingCommandsSkipped()) {
            if (StoryManager::s_raceTimer < 0) {
                if (MenuMgr::getInstance()->textLayout)
                    MenuMgr::getInstance()->textLayout->setRaceTimer("");
            }
            StoryManager::s_raceTimer -= elapsed;
        } else {
            won = race->isPlayerWinner();
            if (MenuMgr::getInstance()->textLayout)
                MenuMgr::getInstance()->textLayout->setRaceTimer("");
            race->reset();
            if (!won) {
                StoryManager::getInstance()->missionFail();
                StoryManager::getInstance()->missionObjective(-1, true);
            } else {
                WantedLevelManager::getInstance()->unlock();
                WantedLevelManager::getInstance()->restoreWantedLevel();
                StoryManager::getInstance()->missionObjective(-1, true);
            }
        }
    }
    return won;
}

IMPLEMENT_COMMAND(TimeSet, 7904)
IMPLEMENT_CONSTRUCTOR(TimeSet)

void TimeSet::setup()
{
    DayTime::Get()->setTime(hour, minute);
}

void TimeSet::skipInGame()
{
    setup();
}

IMPLEMENT_COMMAND(TimeStop, 7921)
IMPLEMENT_CONSTRUCTOR(TimeStop)

void TimeStop::setup()
{
    DayTime::Get()->stopped = stop;
}

IMPLEMENT_COMMAND(TimeSleep, 7933)

void TimeSleep::setup()
{
    DayTime::Get()->Sleep();
}

IMPLEMENT_COMMAND(TimeWait, 7940)
IMPLEMENT_CONSTRUCTOR(TimeWait)

void TimeWait::setup()
{
    started = !nextDay;
    startHour = DayTime::Get()->getHour();
}

void TimeWait::skipInGame()
{
    DayTime::Get()->setTime(hour, minute);
}

bool TimeWait::update(int elapsed)
{
    int currentHour = DayTime::Get()->getHour();
    int currentMinute = DayTime::Get()->getMinute();
    if (nextDay && !started) {
        int lastHour = startHour;
        startHour = currentHour;
        started = currentHour < lastHour;
    }
    if (!started)
        return false;
    if (currentHour > hour)
        return true;
    return currentHour == hour && currentMinute >= minute;
}

IMPLEMENT_COMMAND(GhettoBlasterLockTune, 7981)
IMPLEMENT_CONSTRUCTOR(GhettoBlasterLockTune)

void GhettoBlasterLockTune::revert()
{
    LevelObject *object = script->findObject(blasterName);
    if (object->id == LevelObject::ID_GHETTO_BLASTER)
        static_cast<GhettoBlaster *>(object)->unlockTune();
}

void GhettoBlasterLockTune::setup()
{
    LevelObject *object = script->findObject(blasterName);
    if (object->id == LevelObject::ID_GHETTO_BLASTER)
        static_cast<GhettoBlaster *>(object)->lockTune(tune.c_str());
}

IMPLEMENT_COMMAND(GhettoBlasterUnlockTune, 8011)
IMPLEMENT_CONSTRUCTOR(GhettoBlasterUnlockTune)

void GhettoBlasterUnlockTune::setup()
{
    LevelObject *object = script->findObject(blasterName);
    if (object->id == LevelObject::ID_GHETTO_BLASTER)
        static_cast<GhettoBlaster *>(object)->unlockTune();
}

IMPLEMENT_COMMAND(TrainDisableAll, 8032)
IMPLEMENT_CONSTRUCTOR(TrainDisableAll)

void TrainDisableAll::setup()
{
    TrainManager::getInstance()->destroyAllTrains();
}

void TrainDisableAll::revert()
{
    TrainManager::getInstance()->createAllTrains();
}

IMPLEMENT_COMMAND(TrainEnableAll, 8051)
IMPLEMENT_CONSTRUCTOR(TrainEnableAll)

void TrainEnableAll::setup()
{
    TrainManager::getInstance()->createAllTrains();
}

IMPLEMENT_COMMAND(TrainSetSpeed, 8064)
IMPLEMENT_CONSTRUCTOR(TrainSetSpeed)

void TrainSetSpeed::setup()
{
    LevelObject *object = script->findObject(trainName);
    const int newSpeed = speed;
    if (object->id == LevelObject::ID_ENGINE_CAR)
        static_cast<EngineCar *>(object)->SetSpeed(static_cast<float>(newSpeed));
}

IMPLEMENT_COMMAND(TrainSetPosition, 8082)
IMPLEMENT_CONSTRUCTOR(TrainSetPosition)

void TrainSetPosition::setup()
{
    LevelObject *object = script->findObject(trainName);
    if (object->id == LevelObject::ID_ENGINE_CAR)
        static_cast<EngineCar *>(object)->SetPositionByIndex(position);
}

IMPLEMENT_COMMAND(TutorialHide, 8104)
IMPLEMENT_CONSTRUCTOR(TutorialHide)

void TutorialHide::setup()
{
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->closeTutorial();
}

IMPLEMENT_COMMAND(TutorialPop, 8118)
IMPLEMENT_CONSTRUCTOR(TutorialPop)

void TutorialPop::setup()
{
    if ((StoryManager::getInstance()->flags & 1) && MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->showTutorial(first, second, 1);
}

IMPLEMENT_COMMAND(TutorialShow, 8136)
IMPLEMENT_CONSTRUCTOR(TutorialShow)

// The tutorial texts exist in three variants: touch screen, Power A
// controller and Xperia keypad.
void TutorialShow::setup()
{
    if (!(StoryManager::getInstance()->flags & 1))
        return;
    if (Application::s_application->getPowerAConnected()) {
        switch (text) {
        case 12575: text = 12926; break;
        case 12549: text = 12913; break;
        case 12551: text = 12914; break;
        case 12553: text = 12915; break;
        case 12555: text = 12916; break;
        case 12557: text = 12917; break;
        case 12559: text = 12918; break;
        case 12561: text = 12919; break;
        case 12563: text = 12920; break;
        case 12565: text = 12921; break;
        case 12567: text = 12922; break;
        case 12569: text = 12923; break;
        case 12571: text = 12924; break;
        case 12573: text = 12925; break;
        case 12577: text = 12927; break;
        case 12579: text = 12928; break;
        case 12581: text = 12929; break;
        case 12583: text = 12930; break;
        case 12585: text = 12931; break;
        case 12587: text = 12932; break;
        case 12589: text = 12933; break;
        case 12591: text = 12934; break;
        case 12593: text = 12935; break;
        case 12595: text = 12936; break;
        case 12597: text = 12937; break;
        case 12599: text = 12938; break;
        case 12603: text = 12939; break;
        case 12605: text = 12940; break;
        }
    } else {
        switch (text) {
        case 12913: text = 12549; break;
        case 12914: text = 12551; break;
        case 12915: text = 12553; break;
        case 12916: text = 12555; break;
        case 12917: text = 12557; break;
        case 12918: text = 12559; break;
        case 12919: text = 12561; break;
        case 12920: text = 12563; break;
        case 12921: text = 12565; break;
        case 12922: text = 12567; break;
        case 12923: text = 12569; break;
        case 12924: text = 12571; break;
        case 12925: text = 12573; break;
        case 12926: text = 12575; break;
        case 12927: text = 12577; break;
        case 12928: text = 12579; break;
        case 12929: text = 12581; break;
        case 12930: text = 12583; break;
        case 12931: text = 12585; break;
        case 12932: text = 12587; break;
        case 12933: text = 12589; break;
        case 12934: text = 12591; break;
        case 12935: text = 12593; break;
        case 12936: text = 12595; break;
        case 12937: text = 12597; break;
        case 12938: text = 12599; break;
        case 12939: text = 12603; break;
        case 12940: text = 12605; break;
        }
    }
    if (glf::App::GetInstance()->isXperia()) {
        switch (text) {
        case 12549: text = 12885; break;
        case 12551: text = 12886; break;
        case 12553: text = 12887; break;
        case 12555: text = 12888; break;
        case 12557: text = 12889; break;
        case 12559: text = 12890; break;
        case 12561: text = 12891; break;
        case 12563: text = 12892; break;
        case 12565: text = 12893; break;
        case 12567: text = 12894; break;
        case 12569: text = 12895; break;
        case 12571: text = 12896; break;
        case 12573: text = 12897; break;
        case 12575: text = 12898; break;
        case 12577: text = 12899; break;
        case 12579: text = 12900; break;
        case 12581: text = 12901; break;
        case 12583: text = 12902; break;
        case 12585: text = 12903; break;
        case 12587: text = 12904; break;
        case 12589: text = 12905; break;
        case 12591: text = 12906; break;
        case 12593: text = 12907; break;
        case 12597: text = 12909; break;
        case 12599: text = 12910; break;
        case 12603: text = 12911; break;
        case 12605: text = 12912; break;
        case 12595: text = 12908; break;
        }
    }
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->showTutorial(unknown_0c, text, 0);
}

IMPLEMENT_COMMAND(VarInc, 8443)
IMPLEMENT_CONSTRUCTOR(VarInc)

void VarInc::setup()
{
    int current = ScriptManager::getInstance()->variables[variable];
    ScriptManager::getInstance()->variables[variable] = current + amount;
}

IMPLEMENT_COMMAND(VarSet, 8456)
IMPLEMENT_CONSTRUCTOR(VarSet)

void VarSet::setup()
{
    ScriptManager::getInstance()->variables[variable] = value;
}

void VarSet::skipInGame()
{
    ScriptManager::getInstance()->variables[variable] = value;
}

IMPLEMENT_COMMAND(VarWait, 8477)
IMPLEMENT_CONSTRUCTOR(VarWait)

void VarWait::setup()
{
}

void VarWait::setVariableId()
{
    ScriptManager::getInstance()->variables[variable] = value;
}

int VarWait::getVariableId() const
{
    return variable;
}

bool VarWait::update(int elapsed)
{
    int current = ScriptManager::getInstance()->variables[variable];
    if (value == current || ScriptManager::getInstance()->haveToSkipVarWait())
        return true;
    ScriptManager *manager = ScriptManager::getInstance();
    if (value < manager->variables[variable])
        return unknown_08;
    return false;
}

IMPLEMENT_COMMAND(BehaviorDebug, 8514)

void BehaviorDebug::setup()
{
    switch (phase) {
    case 0:
        puts("BehaviorDebug ENTER");
        break;
    case 1:
        puts("BehaviorDebug UPDATE");
        break;
    case 2:
        puts("BehaviorDebug EXIT");
        break;
    }
}

IMPLEMENT_COMMAND(BehaviorMonitorAnimationForExit, 8526)

void BehaviorMonitorAnimationForExit::setup()
{
    script->findCharacter(actorName)->setAnimationToMonitor(animation, unknown_10);
}

IMPLEMENT_COMMAND(BehaviorUpdateTriggers, 8536)

void BehaviorUpdateTriggers::setup()
{
}

IMPLEMENT_COMMAND(Ber, 8550)

void Ber::setup()
{
}

}
