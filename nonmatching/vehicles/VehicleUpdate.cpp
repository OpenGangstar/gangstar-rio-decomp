// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::Update follows its gangstar-mv-decomp version; the parts that only Rio has are new.
//
// Does not match yet: 5888 bytes as in retail, 244 of 1472 words differ, the first at +0x294 (297 and +0x144 in round 11). All instructions are
// there (+0x144 is the first jump into them); the differences are the order of cold blocks, the jumps and literal offsets that follow from it, and one
// comparison with exchanged operands.
//
// Sections in round 29 (jump targets and literal offsets ignored): all 1,443 instructions are there, 1,395 of them in retail's order.
//   +0x0c80 to +0x0e10  81 of 91 in order    +0x0fa0 to +0x1130  86 of 100    +0x1130 to +0x12c0  76 of 100    all others exact
// By kind: no differing register, operand or missing instruction. 48 instructions stand in another place, in blocks that are equal
// in themselves; every other difference is a jump target or a literal offset that follows from it.
//
// Sections in round 11 (offsets in retail):
//   +0x000 to +0x464   exact apart from jump targets and the comparison at +0x464 (see below)
//   +0x468 to +0xc10   exact apart from jump and literal offsets
//   +0xc14 to +0x1010  the block that clears unknown_6c1 stands at +0xff4 in retail, here it comes at +0xcb4
//   +0x1014 to +0x1190 the same blocks; retail has the speed test and the accelerate block before the collision timer,
//                      the car sounds and the water test, here they come after them
//   +0x1194 to +0x1700 the same code, other jump and literal offsets
//
// What the block order dump (-fdump-rtl-bbro) proves: the clearing block is taken in round 3 as the start of a trace.
// A block whose predecessor ends a trace goes first, the others follow by frequency. Here the block has frequency 741
// and follows the actor test, which ends a trace, so it comes early. Retail takes it after all blocks of the first
// kind and just before the second half of the fade-out (1277 here). So in retail the actor test continues its trace
// (the path into the fade needs a frequency of at least 1022, as in the form with two clearing blocks), and the second
// half of the fade-out has a lower estimate than here. The order of the other blocks (all 522) follows from the state
// of the queue.
//
// Attempts in round 11: five. Two clearing blocks as in the earlier draft (5864 bytes, retail's second accelerate test
// is missing), an inline function for the fade-in (the same bytes as now), a flag (this form), "appearing && !isActor()"
// with an else (other registers from +0x14), a flag that is set by both tests (5892 bytes), and glitch's clamp with
// references (no change against the earlier draft).
// Round 12: three attempts. A named bool for the condition of the fade-out, as in the sibling project, gives the same 297
// words. A fade-in that tests "not an actor and time left" in one condition gives 5892 bytes, alone and together with it.
// Round 13: three attempts, with the block order dumps of each.
// - Two clearing blocks again (5864 bytes): the path into the fade gets 1052 as needed, and the clearing block is taken late, but
//   over an edge of 284, still before blocks with 282 and 151. An edge below 151, 14 percent of the time test instead of 27, would
//   put it behind them. The 24 missing bytes are the copy of the steering test behind accelerate(), which bb-reorder makes
//   only in some orders.
// - The high estimate of the fade-out (1277) comes from the "&&" with a call: GCC makes a bool of it, estimates it at 50 percent
//   of all calls (2555), and the blocks of clamp keep this after the jump threads. Nested ifs correct it to 342, but the
//   blocks before the fade-out then fall from 5110 to 4723, which moves the limit of round 2 from 1022 to 945: 5940 bytes, together
//   with two clearing blocks 5896.
// So retail has both the 5110 at the entry and a fade-out below the clearing block.
//
// Round 21, five attempts for the two fades (48, 24, 48, 8 and 36 variants). The form below has 5,888 bytes and 318 words differ, more
// than the 297 before, but the first now comes at +0x294 in place of +0x144, and the comparison at +0x464 is right. Two clearing
// blocks give retail's size if the fade-out is a helper that is expanded late. What is left is the order of the cold blocks only.
// The replay of the block order (build/shared/blockheap.py) gives retail's order behind +0xe50 if two things change: the edge from
// the test of the remaining time to the clearing block falls from 27 percent to about 13, and one of two blocks with a frequency
// of 707 (the test of the doors, the limit of the fade-out) differs by 1. 13 percent is what GCC gives if only the clearing
// block, and not the other one, begins with a call. A branch hint (10 percent) is too strong: 5,892 bytes.
//
// Round 22, six attempts for the two fades (8, 15, 4, 48, 48 and 42 variants): 244 words differ now, all through the order of cold
// blocks. "else if" in the fade-in repeats the test of the remaining time. GCC removes the second test later, but while it makes
// its estimates the fade does not begin with a call, so the clearing block gets 13 percent (27 percent for the test and 29 for the call)
// and stands where retail has it. What is left depends on one point: the calls of isActor in the fade-in and in the fade-out have the
// same frequency, 1413. With 1412 for the fade-out or 1414 for the fade-in the replay gives retail's order (the block of the weight
// of the crushed mesh before the one of the sound, accelerate before brake). No effect on the tie: the fade-in in a late helper,
// named bools, the order of the two arms, other forms of the clamp, of the end of fadeOut and of the test of the doors. Worse: a switch
// for unknown_374 (5,900 bytes), the actor test within fadeOut, a flag for "vanished", helpers for the crushed state.
// Round 23, five attempts for the tie (7, 48, 40, 48 and 40 variants), nothing adopted, still 244 words. In the replay the order is
// retail's with the actor call of the fade-in anywhere from 1414 to 1738, with the one of the fade-out from 1329 to 1412, or with the
// test of the doors from 974 to 1283. Neither actor block has a second way in: each follows one test of 29 percent from a block of
// 4873. Tried: hidden loops in the vector operators and in getRow (260 words at best, the tie stays), the test of the doors in
// helpers, early returns and partial predicates (244 words at best), the actor test in a helper (448 words in the fade-in, 1,148
// words or another size within fadeOut).
// Round 29, six attempts (40, 8, 30, 8, 18 and 9 variants), nothing adopted. According to the replay one block alone can give
// retail's order: the actor call of the fade-in (1414 to 1737), that of the fade-out (1331 to 1412) or the test of the doors (974 to 1282).
// - Fade-in in a late helper that returns early: its actor call gets 1900, too much, and 5,928 or 5,932 bytes.
// - A plain "else" in the fade-in, in a late helper or with the fading arm first: the crushed mesh stands right, but the clearing
//   block moves forward: 1,398 instructions in order, but 318 words (counted for the inline form).
// - The flag of setTransparent from a predicate on the time: 1,394 to 1,398 in order, or 5,920 bytes.
// - The sound of the skid in a late helper: its block gets 1084 and moves to the hot code, 5,900 bytes. The same for the tag: 5,912.
// - Nested tests for the fade-out: fadeOut stays a call, 5,772 bytes or less.
// - The test of the doors behind one more test that GCC removes, to lower it: GCC removes it before the estimates, no change.
// Round 30, six attempts (7, 1, 12, 1, 1 and 36 variants), nothing adopted. The three windows of round 29 were compared with the cold
// blocks only. With the hot blocks in the replay too, none of them gives retail's order. All three calls have 1413 = 4873 * 0.29.
// One reachable window is left: the body of the fade-out, 707 = 1413 * 0.50 now, needs 246 to 498 or 911 to 967 (0.17 to 0.35 or
// 0.65 to 0.68). The other values that the replay accepts belong to edges, or move a cold block to the hot code.
// 1. Fade-in in a late helper that returns one of three states: its actor call gets 1900 or 2209, 5,896 or 5,900 bytes.
// 2. The test of the doors behind a test of an argument, without -fipa-cp (diagnosis): still 1413. When GCC has expanded a helper and
//    folded a test, only the probabilities of the other branches count. This corrects the last point of round 29.
// 3. A fade-in that returns whether the vehicle has vanished, always false: GCC removes the test of the result after the estimates.
//    All blocks in front of the fade-out then weigh more (1457 or 1498 against 1413), and accelerate, the mesh and the sound stand as in
//    retail, but the fade-in comes before the fade-out. At best 1,402 instructions in order with 5,888 bytes.
// 4. The same with the time and the clamp in Update: 1,420 in order, the most so far, but 5,896 bytes. Only the two fades are exchanged
//    there, and the test of unknown_6c0 has a second copy.
// 5. Nested tests in front of a fadeOut without "used" (one build): GCC expands it early, the body stays at 685, 5,908 bytes. The entry falls
//    to 4723, and below 4845 the block behind the fire (969) moves to the hot code.
// 6. The actor test within a fadeOut that returns a state: the body gets 862 = 1413 * 0.61, 5,888 bytes, 1,357 in order at best.

#define VEHICLE_CALLS_SOUND_MANAGER
#define VEHICLE_CALLS_SCRIPT_MANAGER
#include "../../src/game/vehicles/Vehicle.h"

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
// code that retail has in Vehicle::Update. "used" delays its expansion, which gives its branches estimates of their own.
__attribute__((used)) static inline bool fadeOut(Vehicle *vehicle, int elapsed)
{
    vehicle->unknown_6b8 += elapsed;
    const float alpha = clamp(static_cast<float>(vehicle->unknown_6b8) / -3000.0f + 1.0f, 0.0f, 1.0f);
    vehicle->setTransparent(true, alpha);
    if (alpha == 0.0f)
        return true;
    return false;
}

static inline bool hasType(const Vehicle *vehicle, int type) { return vehicle->metaType == type; }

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
            } else if (unknown_6bc > 0) {
                setTransparent(true, alpha);
            }
        } else {
            unknown_6c1 = false;
            setTransparent(false, 1.0f);
        }
    }
    if (unknown_6c0 && !isActor()) {
        if (fadeOut(this, elapsed)) {
            _cleanupSounds(true);
            objectFlags8 |= 0x1000;
            return;
        }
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
                    else if (character->slot_144())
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
