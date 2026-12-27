// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include "CharacterTab.h"

#define CHARACTER_FILE "../../project_vs2008/../sources_spec/Game/Gangstar/Character.cpp"

void CharacterTab::onSetValue(const std::string &name)
{
    if (character->isCurrentPlayer()) {
        glitch::collada::CModularSkinnedMeshSceneNode *mesh = character->GetModularSkinMesh();
        if (mesh) {
            for (unsigned int i = 0; i < skinModules.size(); ++i) {
                const ModuleInfo &selected = skinModules[i];
                if (name == selected.category.c_str()) {
                    const int category = mesh->getCategoryId(name.c_str());
                    character->setSkinModule(name.c_str(), mesh->getModuleName(category, selected.module));
                }
            }
        }
        if (EnvZoneMgr::Get()->zone && EnvZoneMgr::Get()->zone->lighting)
            character->updateShaderTechnique(EnvZoneMgr::Get()->zone->lighting->unknown_08);
    }

    if (name == "Set animation") {
        const int first = AnimationManager::getInstance()->getAnimationID(character->animationSet, animation1);
        int second = -1;
        if (animation2 != -1)
            second = AnimationManager::getInstance()->getAnimationID(character->animationSet, animation2);
        character->animator.setMainAnimationClips(first, second);
        character->animator.setMainAnimationScale(0.0f, 0.0f);
    } else if (name == "Lean1" || name == "Lean2") {
        const float first = 1.0f - lean1;
        const float second = 1.0f - lean2;
        const float firstFrame = 1.0f - first;
        const float secondFrame = second * 0.5f;
        character->animator.setMainAnimationScale(0.0f, 0.0f);
        character->animator.setMainAnimationFrame(firstFrame, secondFrame);
    } else if (name == "Frame1" || name == "Frame2") {
        character->animator.setMainAnimationScale(0.0f, 0.0f);
        character->animator.setMainAnimationFrame(frame1, frame2);
    } else if (name == "Balance") {
        character->animator.setMainAnimationWeights(1.0f - balance, balance);
    } else if (name == "Invulnerable") {
        if (character->isCurrentPlayer()) {
            character->isFallingDown = !character->invulnerable;
            character->canFlinch = !character->invulnerable;
        }
    } else if (name == "Can despawn") {
        character->setCanDespawn(canDespawn);
    } else if (name == "Lambert power") {
        Character::updateShader();
    } else if (name == "Print") {
        character->debugAI = true;
        character->debugProperties = true;
        character->debugState();
        character->debugProperties = false;
        character->debugAI = false;
        character->printBehaviorState = true;
    } else if (name == "Teleport to road") {
        character->teleportToNearestTriangle(0);
    } else if (name == "Teleport to sidewalk") {
        character->teleportToNearestTriangle(1);
    } else if (name == "Teleport to park") {
        character->teleportToNearestTriangle(2);
    } else if (name == "Teleport to building") {
        character->teleportToNearestTriangle(3);
    } else if (name == "Teleport to intersection") {
        character->teleportToNearestTriangle(4);
    } else if (name == "Teleport to intersection center") {
        character->teleportToNearestTriangle(5);
    } else if (name == "Teleport to water") {
        character->teleportToNearestTriangle(6);
    } else if (name == "Teleport to death water") {
        character->teleportToNearestTriangle(7);
    } else if (name == "To teleporter") {
        character->SetPosition(Teleport::s_teleports[teleporter]->GetPosition());
    } else if (name == "Set position") {
        character->SetPosition(Vector3(x, y, z));
    } else if (name == "Get position") {
        const Vector3 position = character->GetPosition();
        x = position.X;
        y = position.Y;
        z = position.Z;
    } else if (name == "Go to marker") {
        LevelObject *object = ScriptManager::getInstance()->findObject(marker.c_str());
        if (object)
            character->SetPosition(object->GetPosition());
    } else if (name == "Add Marker_test_00") {
        LevelObject *object = new (CHARACTER_FILE, 13436, 1) Transformation(true);
        object->setMetatype(316);
        object->SetPosition(character->GetPosition());
        GameObjectManager::sGom.Add(object, 2);
        GameObjectManager::sGom.MakeAlias("Marker_test_00", object);
    } else if (name == "Add Marker_test_01") {
        LevelObject *object = new (CHARACTER_FILE, 13445, 1) Transformation(true);
        object->setMetatype(316);
        object->SetPosition(character->GetPosition());
        GameObjectManager::sGom.Add(object, 2);
        GameObjectManager::sGom.MakeAlias("Marker_test_01", object);
    } else if (name == "Sandbox") {
        character->SetPosition(Vector3(-120000.0f, 30000.0f, 511.0f));
    } else if (name == "Swap seat") {
        if (character->vehicle && character->hasState(Character::IN_VEHICLE)) {
            const int seat = character->seat;
            int next = seat + 1;
            if (next >= character->getVehicle()->getSeatCount())
                next = 0;
            character->getVehicle()->swapSeats(seat, next, false);
        }
    } else if (name == "Destination player") {
        character->aiSetDestination(Player::s_player);
    } else if (name == "Target player") {
        character->target = Player::s_player;
    } else if (name == "Target player target") {
        character->target = Player::s_player->target;
    } else if (name == "Move to Player targeted vehicle") {
        if (Player::s_player->target
            && static_cast<Character *>(Player::s_player->target)->definition->isVehicle)
            character->moveTo(Player::s_player->target);
    } else if (name == "Move player out of vehicle") {
        if (character->getVehicle())
            character->moveOutOfVehicle();
    } else if (name == "Targets") {
        character->printTargets = true;
    } else if (name == "Respawn") {
        Player::s_player->Respawn(386, true);
    } else if (name == "Disable") {
        GameObjectManager::sGom.disable(character, false);
        character->removeFromDebugger();
    } else if (name == "Despawn") {
        GameObjectManager::sGom.disable(character, false);
        character->removeFromDebugger();
    } else if (name == "Make actor") {
        char alias[16];
        sprintf(alias, "actor_%d", 0);
        GameObjectManager::sGom.MakeAlias(alias, character);
    } else if (name == "Release") {
        character->flags |= Character::RELEASED;
    } else if (name == "Set on fire") {
        character->setOnFire();
    } else if (name == "Reset animation scale") {
        animationScale = 1.0f;
        character->animationScale = 1.0f;
    } else if (name == "Reset animation transition") {
        animationTransition = 125;
        character->animationTransition = 125;
    } else if (name == "Current behavior state") {
        character->printBehaviorState = true;
    } else if (name == "Flee") {
        character->flee(true);
    } else if (name == "Unlock Weapon") {
        Player::s_player->addWeapon(weapon, true);
    } else if (name == "Set Weapon") {
        if (!character->isPlayer() && character->getPreviousWeapon() == -1)
            character->setPreviousWeapon(character->weapon);
        character->weapon = weapon;
        character->setWeapon(weapon);
    } else if (name == "Lock Weapon") {
        Player::s_player->removeWeapon(weapon);
    } else if (name == "Add Ammo") {
        Weapon *object = WeaponManager::getInstance()->getWeaponInList(weapon, *Player::s_player->weapons);
        WeaponManager::getInstance()->addAmmo(object->getAmmoType(), object->getClipSize(),
                                              *Player::s_player->weapons);
    } else if (name == "Set Dammage") {
        WeaponManager::getInstance()->getWeaponInList(weapon, *Player::s_player->weapons)->damage = damage;
    } else if (name == "Unlock All Weapons") {
        WeaponManager::getInstance()->unlockAllWeapons(*Player::s_player->weapons);
        WeaponManager::getInstance()->toggleFullList(*Player::s_player->weapons);
    } else if (name == "Lock All Weapons") {
        WeaponManager::getInstance()->lockAllWeapons(*Player::s_player->weapons);
        WeaponManager::getInstance()->toggleFullList(*Player::s_player->weapons);
    } else if (name == "Guard zone radius") {
        character->setGuard(guardZoneRadius, false);
    } else if (name == "Guard proximity radius") {
        character->guardProximityRadius = guardProximityRadius;
    } else if (name == "Guard detection radius") {
        character->guardDetectionRadius = guardDetectionRadius;
    } else if (name == "Guard detection angle") {
        character->guardDetectionAngle = guardDetectionAngle;
    } else if (name == "Go back to post") {
        character->setProperty(WANT_TO_ATTACK, false);
    } else if (name == "Set player path") {
        character->setFollowPath(Player::s_player->path, loopPath, reversePath, combatPath, 0, waitTimer);
    } else if (name == "Remove path") {
        character->clearFollowPath();
    } else if (name == "Add waypoint") {
        if (!path) {
            path = new (CHARACTER_FILE, 13649, 1) Path(true);
            path->setMetatype(345);
            GameObjectManager::sGom.Add(path, 2);
            GameObjectManager::sGom.MakeAlias("TestPath", path);
            character->setFollowPath(path, false, false, false, 0, 0);
        }
        path->addWaypoint(Player::s_player->GetPosition());
    } else if (name == "Delete path") {
        GameObjectManager::sGom.RemoveAlias(path);
        GameObjectManager::sGom.Remove(path);
        path->Release();
        path = 0;
        character->setFollowPath(0, false, false, false, 0, 0);
    } else if (name == "Print path") {
        if (character->path)
            character->path->getWaypoints().size();
        else if (character->previousPath)
            character->previousPath->getWaypoints().size();
    } else if (name == "Loop path") {
        character->loopPath = loopPath;
    } else if (name == "Reverse path") {
        character->reversePath = reversePath;
    } else if (name == "Combat path") {
        character->combatPath = combatPath;
    } else if (name == "WantToRun") {
        character->setProperty(WANT_TO_RUN, properties[WANT_TO_RUN]);
    } else if (name == "WantToFollowTarget") {
        character->setProperty(WANT_TO_FOLLOW_TARGET, properties[WANT_TO_FOLLOW_TARGET]);
        if (character->hasState(Character::FOLLOWING))
            character->setFollowTarget(character->target);
        else
            character->setFollowTarget(0);
    } else if (name == "WantToAttack") {
        character->setProperty(WANT_TO_ATTACK, properties[WANT_TO_ATTACK]);
    } else if (name == "WantToFlee") {
        character->setProperty(WANT_TO_FLEE, properties[WANT_TO_FLEE]);
    } else if (name == "WantToUseDeadlyForce") {
        character->setProperty(WANT_TO_USE_DEADLY_FORCE, properties[WANT_TO_USE_DEADLY_FORCE]);
    } else if (name == "WantToEnterVehicle") {
        character->setProperty(WANT_TO_ENTER_VEHICLE, properties[WANT_TO_ENTER_VEHICLE]);
    } else if (name == "WantToHijackVehicle") {
        character->setProperty(WANT_TO_HIJACK_VEHICLE, properties[WANT_TO_HIJACK_VEHICLE]);
    } else if (name == "WantToExitVehicle") {
        character->triggerExitVehicle(character->getProperty(WANT_TO_CLOSE_VEHICLE_DOOR) != 0, false);
    } else if (name == "WantToEjectFromVehicle") {
        character->triggerExitVehicle(true, true);
    } else if (name == "WantToDrive") {
        character->setProperty(WANT_TO_DRIVE, properties[WANT_TO_DRIVE]);
    } else if (name == "WantToCloseVehicleDoor") {
        character->setProperty(WANT_TO_CLOSE_VEHICLE_DOOR, properties[WANT_TO_CLOSE_VEHICLE_DOOR]);
    } else if (name == "WantToTakeCover") {
        character->setProperty(WANT_TO_TAKE_COVER, properties[WANT_TO_TAKE_COVER]);
    } else if (name == "WantToCover") {
        character->setProperty(WANT_TO_COVER, properties[WANT_TO_COVER]);
    } else if (name == "WantToMoveInCover") {
        if (moveInCover == 0.0f)
            character->moveInCover = 1;
        else if (moveInCover == 2.0f)
            character->moveInCover = 2;
        else
            character->moveInCover = 0;
    } else if (name == "DriveReckless") {
        character->setProperty(DRIVE_RECKLESS, properties[DRIVE_RECKLESS]);
    } else if (name == "PerformingOvertakeManeuver") {
        character->setProperty(PERFORMING_OVERTAKE_MANEUVER, properties[PERFORMING_OVERTAKE_MANEUVER]);
    } else if (name == "PerformingBumpManeuver") {
        character->setProperty(PERFORMING_BUMP_MANEUVER, properties[PERFORMING_BUMP_MANEUVER]);
    } else if (name == "PerformingPitManeuver") {
        character->setProperty(PERFORMING_PIT_MANEUVER, properties[PERFORMING_PIT_MANEUVER]);
    } else if (name == "PerformingCutoffManeuver") {
        character->setProperty(PERFORMING_CUTOFF_MANEUVER, properties[PERFORMING_CUTOFF_MANEUVER]);
    } else if (name == "PerformingLayBackManeuver") {
        character->setProperty(PERFORMING_LAY_BACK_MANEUVER, properties[PERFORMING_LAY_BACK_MANEUVER]);
    } else if (name == "PerformingCopStop") {
        character->setProperty(PERFORMING_COP_STOP, properties[PERFORMING_COP_STOP]);
    } else if (name == "IsScripted") {
        character->setProperty(IS_SCRIPTED, properties[IS_SCRIPTED]);
    } else if (name == "AI") {
        switch (ai) {
        case 0:
            if (character->getAIController()->getBehavior() != BehaviorManager::PLAYER)
                character->getAIController()->setBehavior(BehaviorManager::PLAYER);
            break;
        case 1:
            if (character->getAIController()->getBehavior() != BehaviorManager::DIE)
                character->getAIController()->setBehavior(BehaviorManager::DIE);
            break;
        case 2:
            if (character->getAIController()->getBehavior() != BehaviorManager::SHUTDOWN)
                character->getAIController()->setBehavior(BehaviorManager::SHUTDOWN);
            break;
        case 3:
            if (character->getAIController()->getBehavior() != BehaviorManager::CHARACTER)
                character->getAIController()->setBehavior(BehaviorManager::CHARACTER);
            break;
        }
    } else if (name == "Action") {
        if (AnimationManager::getInstance()->getAnimation(character->animationSet, action) >= 0)
            character->setAnimation(action, 1.0f, 125, Character::onAnimationEnd, false);
        if (nextAction > 0
            && AnimationManager::getInstance()->getAnimation(character->animationSet, nextAction) >= 0)
            character->setNextAnimation(nextAction, 1.0f, 125, Character::onAnimationEnd);
    } else if (name == "Add animation") {
        character->animationPlayerAdd(animation);
    } else if (name == "Clear animations") {
        character->animationPlayerClear();
    } else if (name == "Play animations") {
        character->animationPlayerStart();
    } else if (name == "Animation scale") {
        character->animationScale = animationScale;
    } else if (name == "Print animators") {
        character->printAnimators = true;
    } else if (name == "Animation transition") {
        character->animationTransition = animationTransition;
    } else if (name == "Health percent") {
        character->setHealth(character->getMaxHealth() * (healthPercent / 100.0f));
        if (character->isCurrentPlayer())
            CHudManager::getInstance()->pokeHealthBar(true);
    } else if (name == "Armor percent") {
        Player::s_player->setArmor(Player::s_player->maxArmor * (armorPercent / 100.0f));
        CHudManager::getInstance()->pokeArmorBar(true);
    } else if (name == "Movement scale") {
        character->movementScale = movementScale;
    } else if (name == "Vertical") {
        character->hasGravity = false;
        if (verticalGravity > 0.0f)
            character->elevate(character->movementScale * 10.0f);
        else if (verticalGravity < 0.0f)
            character->elevate(character->movementScale * -10.0f);
    } else if (name == "Reset") {
        verticalGravity = 0.0f;
        character->hasGravity = true;
    } else if (name == "Unlimited ammo") {
        WeaponManager::getInstance()->unlimitedAmmo(*character->weapons, unlimitedAmmo);
    } else if (name == "Weapon accuracy") {
        character->weaponSpread = 1.0 - weaponAccuracy * 0.01;
    } else if (name == "Wanted level") {
        WantedLevelManager::getInstance()->forceWantedLevel(wantedLevel);
    } else if (name == "Debug weapon") {
        character->debugWeaponClear();
    } else if (name == "Health Level") {
        Player::s_player->skills.GetSkill("health")->level = healthLevel;
        static_cast<HealthSkill *>(Player::s_player->skills.GetSkill("health"))
            ->SetSprintDurationBonus(healthLevel, sprintDuration);
        static_cast<HealthSkill *>(Player::s_player->skills.GetSkill("health"))
            ->SetHealthBonus(healthLevel, healthCapacity);
    } else if (name == "Strength Level") {
        Player::s_player->skills.GetSkill("strength")->level = strengthLevel;
        static_cast<StrengthSkill *>(Player::s_player->skills.GetSkill("strength"))
            ->SetBonusMeleeDamage(strengthLevel, strikingDamage);
        static_cast<StrengthSkill *>(Player::s_player->skills.GetSkill("strength"))
            ->SetNaturalArmorAbsorption(strengthLevel, damageAbsorption);
    } else if (name == "Driving Level") {
        Player::s_player->skills.GetSkill("driving")->level = drivingLevel;
        static_cast<DrivingSkill *>(Player::s_player->skills.GetSkill("driving"))
            ->SetAccelerationBonus(drivingLevel, vehicleAcceleration);
    } else if (name == "Shooting Level") {
        Player::s_player->skills.GetSkill("shooting")->level = shootingLevel;
        static_cast<ShootingSkill *>(Player::s_player->skills.GetSkill("shooting"))
            ->SetBonusDamage(shootingLevel, firingDamage);
        static_cast<ShootingSkill *>(Player::s_player->skills.GetSkill("shooting"))
            ->SetAccuracyBonus(shootingLevel, firingDamage);
    } else if (name == "Improve sprint duration") {
        static_cast<HealthSkill *>(Player::s_player->skills.GetSkill("health"))
            ->SetSprintDurationBonus(healthLevel, sprintDuration);
    } else if (name == "Improve HP capacity") {
        static_cast<HealthSkill *>(Player::s_player->skills.GetSkill("health"))
            ->SetHealthBonus(healthLevel, healthCapacity);
    } else if (name == "Improve striking damage") {
        static_cast<StrengthSkill *>(Player::s_player->skills.GetSkill("strength"))
            ->SetBonusMeleeDamage(strengthLevel, strikingDamage);
    } else if (name == "Improve damage absorption") {
        static_cast<StrengthSkill *>(Player::s_player->skills.GetSkill("strength"))
            ->SetNaturalArmorAbsorption(strengthLevel, damageAbsorption);
    } else if (name == "Improve vehicule acceleration") {
        static_cast<DrivingSkill *>(Player::s_player->skills.GetSkill("driving"))
            ->SetAccelerationBonus(drivingLevel, vehicleAcceleration);
    } else if (name == "Improve firing weapons accuracy and damage") {
        static_cast<ShootingSkill *>(Player::s_player->skills.GetSkill("shooting"))
            ->SetBonusDamage(shootingLevel, firingDamage);
        static_cast<ShootingSkill *>(Player::s_player->skills.GetSkill("shooting"))
            ->SetAccuracyBonus(shootingLevel, firingDamage);
    } else if (name == "Rotate") {
        character->rotate(3.14159274f, !character->isInTurret());
    } else if (name == "Rep level") {
        Player::s_player->setLevel(0, true);
        Player::s_player->setReputation(StoryManager::getInstance()->getReputation(reputationLevel));
    } else if (name == "Followers") {
        Player::s_player->printFollowers();
    } else if (name == "Mass") {
        character->setMass(mass);
    } else if (name == "Add medkit") {
        Player::s_player->medkits->addOne();
        CHudManager::getInstance()->pokeHealthBar(false);
    } else if (name == "Sub medkit") {
        Player::s_player->medkits->subOne();
    } else if (name == "Add cash") {
        Player::s_player->addCash(cash, 3000);
    } else if (name == "Sub cash") {
        Player::s_player->subCash(cash);
    } else if (name == "Toggle collisions") {
        if (toggleCollisions)
            character->resetCollisions();
        else
            character->removeCollisions(false);
    } else if (name == "Debug camera") {
        if (CameraManager::getInstance()->isActiveCamera(5))
            CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
        else
            CameraManager::getInstance()->enterMode(5, character, 0.0f, 0);
    } else if (name == "Inflate") {
        const glitch::core::quaternion rotation(1.0f, 1.0f, 1.0f, 1.0f);
        character->sceneNode->setRotation(rotation);
    } else if (name == "Deflate") {
        const glitch::core::quaternion rotation(0.1f, 0.1f, 0.1f, 0.1f);
        character->sceneNode->setRotation(rotation);
    } else if (name == "Reflate") {
        character->sceneNode->setScale(Vector3(1.0f, 1.0f, 1.0f));
        character->sceneNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f, 1.0f));
    }
}
