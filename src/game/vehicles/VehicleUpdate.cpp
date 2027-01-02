// FLAGS: -O3 -fno-strict-aliasing
//
// Vehicle::Update follows its gangstar-mv-decomp version; the parts that only Rio has are new.
//
// -fno-strict-aliasing is a fitted flag, a stand-in: without it the function has the same size but another order of instructions.
//
// The order of the cold blocks depends on GCC's estimates for the two fades. Three forms set them; the first two hold only code that retail has:
// - fadeOut() ends the sounds and sets the flag itself, so Update only returns. That gives the return 39 percent instead of 21.
// - The actor test of the fade-out stands in isVisible(), which returns early for an actor. That gives the fade 61 percent instead of 50.
// - The fade-in tests the remaining time a second time, a fitted test that GCC removes (see there).

#define VEHICLE_CALLS_SOUND_MANAGER
#define VEHICLE_CALLS_SCRIPT_MANAGER
#include "Vehicle.h"

static inline vector3df sum(const vector3df &left, const vector3df &right)
{
    vector3df result(left);
    result.X += right.X;
    result.Y += right.Y;
    result.Z += right.Z;
    return result;
}

static inline vector3df difference(const vector3df &left, const vector3df &right)
{
    vector3df result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

// Fades the vehicle out after its destruction and tells whether it has vanished. The helper and its name are inferred; it holds only
// code that retail has in Vehicle::Update. "used" is a stand-in: it delays the expansion, which gives the branches estimates of their own.
__attribute__((used)) static inline bool fadeOut(Vehicle *vehicle, int elapsed)
{
    vehicle->unknown_6b8 += elapsed;
    const float alpha = clamp(static_cast<float>(vehicle->unknown_6b8) / -3000.0f + 1.0f, 0.0f, 1.0f);
    vehicle->setTransparent(true, alpha);
    if (alpha == 0.0f) {
        vehicle->_cleanupSounds(true);
        vehicle->objectFlags8 |= 0x1000;
        return true;
    }
    return false;
}

static inline bool hasType(const Vehicle *vehicle, int type) { return vehicle->metaType == type; }

// Tells whether the vehicle is shown itself and not by an actor. The helper, its name and that meaning are inferred; it holds only the actor
// test that retail has in Vehicle::Update. "used" is a stand-in for the late expansion, as above.
__attribute__((used)) static inline bool isVisible(const Vehicle *vehicle)
{
    if (vehicle->isActor())
        return false;
    return true;
}

void Vehicle::Update(int elapsed)
{
    updateNitro(elapsed);
    updateCrashed();
    if (g_updateVehicleMaterialsNow)
        setShaderTechniques(gPhonePerf->unknown_109);
    LevelObject::Update(elapsed);

    if (swappedFrom != -1 && seats[swappedFrom].occupant && swappedTo != -1 && !seats[swappedTo].occupant) {
        swapSeats(swappedFrom, swappedTo, false);
        swappedFrom = -1;
        swappedTo = -1;
    }
    if (unknown_1a8 || isAnyDoorOpened() || unknown_1a9)
        showOccupants();
    else
        hideOccupants();

    // The vehicle fades in after it appears and fades out after its destruction.
    if (unknown_6c1) {
        if (!isActor()) {
            unknown_6bc -= elapsed;
            const float alpha = clamp(static_cast<float>(unknown_6bc) / -1000.0f + 1.0f, 0.0f, 1.0f);
            if (unknown_6bc <= 0) {
                unknown_6c1 = false;
                setTransparent(false, 1.0f);
            } else if (unknown_6bc > 0) { // Fitted test: GCC removes it, but it lowers the estimate for the end of the fade-in.
                setTransparent(true, alpha);
            }
        } else {
            unknown_6c1 = false;
            setTransparent(false, 1.0f);
        }
    }
    if (unknown_6c0 && isVisible(this)) {
        if (fadeOut(this, elapsed))
            return;
    }


    if (unknown_374 == 2) {
        if (unknown_370 == 0) {
            destroy();
            immobilize();
            SoundManager::getInstance()->playSound("env_tank_crush_car", GetPosition(), false, 0.0f);
        }
        if (unknown_370 > 1000) {
            unknown_374 = 3;
            unknown_6b8 = -5000;
        } else {
            unknown_370 += elapsed;
            morphingMesh->addTopWeight(static_cast<float>(unknown_370) / 1000.0f);
        }
    }

    const bool shadowVisible = secondaryNode && (secondaryNode->flags & 0x18) == 0x18;
    if (shadowVisible)
        secondaryNode->setVisible(gTweakEnableShadow);

    if ((seatCount <= 0 || !seats[0].occupant) && unknown_7e0) {
        if (isStopped()) {
            unknown_7e0 = false;
            stopDriving();
        }
    } else if (soundMode == 0 && seatCount > 0 && seats[0].occupant == Player::s_player && seats[0].occupant->isDriving()) {
        startDriving();
    }

    if (fireSwitch) {
        _setFire(elapsed);
        if (Application::s_application->device->timer->getTime() - fireUpdateTime > 1000) {
            applyDamage(10, 4, 0, -1);
            fireUpdateTime = Application::s_application->device->timer->getTime();
        }
        if (Application::s_application->device->timer->getTime() - fireStartTime > 3000)
            fireSwitch = false;
        if (health <= 0)
            fireSwitch = false;
    } else if (!exploded && !unknown_374) {
        _handleDestruction(elapsed);

        if (turretWeapon) {
            switch (turretWeapon->getWeaponType()) {
            case 40:
            case 41:
            case 42:
                if (turretWeapon->reloadProjectile(0)) {
                    if (getDriver() && getDriver() == Player::s_player)
                        turretWeapon->playReloadSound(Player::s_player);
                }
                break;
            }
            Character *const driver = getDriver();
            if (driver && driver->unknown_960) {
                LevelObject *const target = driver->unknown_960;
                sceneNode.get()->updateAbsolutePosition(true);
                vector3df direction;
                vector3df position;
                if (target->attributes->flags & 2) {
                    Character *const character = static_cast<Character *>(target);
                    if (character->isInVehicle())
                        position = character->getVehicle()->GetPosition();
                    else if (character->isCovered())
                        position = character->unknown_43c->getAbsolutePosition();
                    else
                        position = character->unknown_430->getAbsolutePosition();
                } else {
                    position = target->GetPosition();
                }
                if (turretBarrel)
                    direction = difference(turretBarrel->getAbsolutePosition(), position);
                else
                    direction = difference(turretWeapon->sceneNode.get()->getAbsolutePosition(), position);
                direction.normalize();
                setWeaponDestinationVector(direction, static_cast<float>(elapsed) * 0.001f, true);
            }
        }

        SoundManager *const sounds = SoundManager::getInstance();
        if (metaType == 161) {
            if (seatCount > 0 && seats[0].occupant && seats[0].occupant->hasState(4))
                setProperty(63, 1);
            else
                setProperty(63, 0);
        }
        if (sounds->isSoundPlaying(sirenHandle)) {
            if (!(vehicleFlags & VEHICLE_UNKNOWN_27)) {
                stopSiren();
            } else if (sounds->isSoundPlaying(sirenHandle)) {
                sounds->setSourcePos(sirenHandle, GetPosition());
                if (sirenPlaying) {
                    if (unknown_793)
                        sounds->setInteractiveMusicState(sirenHandle, "damaged");
                    else
                        sounds->setInteractiveMusicState(sirenHandle, "good");
                    sirenPlaying = false;
                }
            }
        } else if ((vehicleFlags & VEHICLE_UNKNOWN_27) && !sounds->IsSoundPaused(sirenHandle)) {
            playSiren();
        }

        if (seatCount > 0 && seats[0].occupant == Player::s_player && s_radioOn
            && !ScriptManager::getInstance()->isInCinematic()) {
            unknown_3ac -= elapsed;
            if (unknown_3ac <= 0) {
                unknown_3ac += 60000;
                sounds->recordRadioListeningTime();
            }
        }
    } else {
        if (vehicleFlags & VEHICLE_TAGGED_FOR_KILL) {
            tagForKill(false, true);
            ScriptManager::getInstance()->taggedKilled();
        }
        smokeNode = getSmokeNode(true);
        if (smokeTimeline) {
            smokeTimeline->setCurrentTime(smokeTimeline->startTime);
            smokeTimeline->setSpeed(0.0f);
        }
        fireNode = getFireNode(true);
        if (fireTimeline) {
            fireTimeline->setCurrentTime(fireTimeline->startTime);
            fireTimeline->setSpeed(0.0f);
        }
        if (skidPlaying) {
            SoundManager::getInstance()->stop(skidHandle, 0.0f);
            skidPlaying = false;
        }
        return;
    }

    if (hasType(this, 491) || hasType(this, 492)) {
        if (!hasOccupants())
            vehicleFlags &= ~VEHICLE_TURRET_SOUND;
        SoundManager *const sounds = SoundManager::getInstance();
        if (sounds->isSoundPlaying(turretHandle)) {
            if (!(vehicleFlags & VEHICLE_TURRET_SOUND))
                stopTurret();
            else
                sounds->setSourcePos(turretHandle, GetPosition());
        } else if (vehicleFlags & VEHICLE_TURRET_SOUND) {
            playTurret();
        }
    }

    const bool wasInWater = unknown_795;
    if (physics->info->IsCurrentMaterialID(6)) {
        if (GetPosition().Z - unknown_704 < 0.0f)
            unknown_795 = true;
        else
            unknown_795 = false;
    } else {
        unknown_795 = false;
    }
    if (unknown_795 != wasInWater && unknown_795) {
        if (metaType == 285)
            SoundManager::getInstance()->playSound("env_splash_vehicle", GetPosition(), false, 0.0f);
        else
            SoundManager::getInstance()->playSound("env_splash_body", GetPosition(), false, 0.0f);
    }
    physics->Update(elapsed, getBoundingBox());

    const vector3df position = GetPosition();
    driveDirection = getVelDirec();
    const unsigned int time = Application::s_application->device->timer->getRealTime();
    if (vehicleFlags & 0x20000) {
        if (impactSpeed < velocity.getLength() / 1000.0f * 3600.0f)
            vehicleFlags &= ~0x20000;
    }
    if (getDriver() && getDriver()->isCurrentPlayer() && unknown_100 <= 0.0f) {
        if (driveDirection != 1 && driveDirection != 2 && previousDriveDirection == 1 && isCompletelyGrounded()
            && !(vehicleFlags & 0x20000)) {
            Stop();
            stopTime = time;
            vehicleFlags |= 0x60;
        }
        if ((vehicleFlags & 0x20) && time - stopTime > 199)
            vehicleFlags &= ~0x60;
    }

    unknown_558 += elapsed;
    if (unknown_088 > 0.0f)
        accelerate(unknown_088);
    else if (unknown_088 < 0.0f)
        brake(-unknown_088);
    if (unknown_08c > 0.0f)
        turn(true, unknown_08c);
    else if (unknown_08c < 0.0f)
        turn(false, -unknown_08c);
    if (unknown_324) {
        if (unknown_090 > 0.0f)
            turn(true, unknown_090);
        else if (unknown_090 < 0.0f)
            turn(false, -unknown_090);
    }
    if (unknown_094 != 0.0f)
        motionPitch(unknown_094);

    stopWhenSlow = false;
    engineForce = 0.0f;
    if (vehicleFlags & VEHICLE_ACCELERATING)
        _processAccel(elapsed);
    else if (vehicleFlags & VEHICLE_BRAKING)
        _processBrake(elapsed);
    else if (vehicleFlags & VEHICLE_REVERSING)
        _processReverse(elapsed);
    else
        stopWhenSlow = true;

    const float magnitude = velocity.getLength();
    if (!(vehicleFlags & VEHICLE_TURNING)) {
        const vector3df force = -basisY * (magnitude * 100.0f / 200.0f) * static_cast<float>(elapsed);
        unknown_290 += force;
        unknown_290.normalize();
    }
    speed = magnitude;
    const float kph = magnitude / 1000.0f * 3600.0f;
    if (Player::s_player->getVehicle() == this)
        AchievementManager::getInstance()->recordVehicleSpeed(static_cast<int>(kph));
    const unsigned int displayedSpeed = static_cast<unsigned int>(kph);
    _applyStopCondition();
    spinWheels(static_cast<float>(elapsed));
    previousDriveDirection = driveDirection;
    _shiftGears(displayedSpeed);
    if (kph > 3.0f && unknown_548 == 0) {
        unknown_548 = 1;
        unknown_54c = true;
    } else if (kph < 1.0f && unknown_548 == 1) {
        unknown_54d = true;
        unknown_548 = 0;
    }
    playDriveSfx(displayedSpeed);
    _updateNPCEngine(position, elapsed);

    if (kph > 10.0f) {
        for (int i = 0; i < doorCount; ++i) {
            if (isDoorOpened(i))
                closeDoor(i);
        }
    }
    if (soundMode)
        UpdateCarSounds();
    if (collisionFlags && Application::s_application->device->timer->getTime() > collisionTime + 500)
        collisionFlags = 0;

    if (drawDoorsAndSeats) {
        for (int i = 0; i < doorCount; ++i) {
            const vector3df start = getDoorDummy(i)->getAbsolutePosition();
            GS3DStuff::drawPoint(start, 0.0f, 10.0f, glitch::video::SColor(255, 255, 255, 255));
            const vector3df axis = getDoorDummy(i)->getAbsoluteTransformation().getRow(1);
            GS3DStuff::drawLine(start, start + axis * 20.0f, 0.0f, glitch::video::SColor(255, 255, 255, 255));
        }
        for (int i = 0; i < seatCount; ++i) {
            const vector3df start = seats[i].dummy->getAbsolutePosition();
            GS3DStuff::drawPoint(start, 0.0f, 10.0f, glitch::video::SColor(255, 255, 255, 255));
            const vector3df axis = getDummyOfSeat(i)->getAbsoluteTransformation().getRow(1);
            GS3DStuff::drawLine(start, start + axis * 20.0f, 0.0f, glitch::video::SColor(255, 255, 255, 255));
        }
    }
    if (drawVelocity) {
        {
            const vector3df end = sum(vector3df(body->linearVelocity.x * 100.0f, body->linearVelocity.y * 100.0f, wheels[0].unknown_30), GetPosition());
            GS3DStuff::draw3DLineBuffered(GetPosition(), end, glitch::video::SColor(255, 255, 255, 255));
        }
        {
            const vector3df end = sum(vector3df(body->linearVelocity.x * 100.0f, 0.0f, 0.0f), GetPosition());
            GS3DStuff::draw3DLineBuffered(GetPosition(), end, glitch::video::SColor(255, 0, 0, 255));
        }
        {
            const vector3df end = sum(vector3df(0.0f, body->linearVelocity.y * 100.0f, 0.0f), GetPosition());
            GS3DStuff::draw3DLineBuffered(GetPosition(), end, glitch::video::SColor(0, 255, 0, 255));
        }
        {
            const vector3df end = sum(vector3df(0.0f, 0.0f, wheels[0].unknown_30), GetPosition());
            GS3DStuff::draw3DLineBuffered(GetPosition(), end, glitch::video::SColor(0, 0, 255, 255));
        }
    }
}
