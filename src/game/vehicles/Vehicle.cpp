// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=5160 --param inline-unit-growth=0
//
// Vehicle, the shared base of cars, motorbikes, boats and helicopters.

#define VEHICLE_INLINE __attribute__((used)) inline
#include "Vehicle.h"



void Vehicle::loadExtraNodeElements() {}
void Vehicle::step() {}
void Vehicle::stepPhysic() {}
void Vehicle::CreateWheels(Box2DUserInfo *) {}
void Vehicle::ResetBodyPosition() {}

void Vehicle::resetMaxSpeeds()
{
    maxSpeed = baseMaxSpeed;
    npcMaxSpeed = baseNpcMaxSpeed;
    setTargetSpeed(baseMaxSpeed, true);
}

void Vehicle::GetNumPooledNodes(int &nodes, int &meshes)
{
    meshes = 20;
    nodes = 80;
}

Vehicle::DoorsAndSeats *Vehicle::DoorsAndSeats::getInstance()
{
    if (!s_instance)
        s_instance = VEHICLE_NEW(317) DoorsAndSeats();
    return s_instance;
}

void Vehicle::DoorsAndSeats::deleteInstance()
{
    delete s_instance;
    s_instance = 0;
}

const Vehicle::DoorsAndSeats::Configuration *Vehicle::DoorsAndSeats::getDoorsAndSeats(int index) const
{
    return configurations[index];
}

const char *Vehicle::DoorsAndSeats::getSeatDummy(int index, int seat) const
{
    return configurations[index]->seatDummies[seat].c_str();
}

const char *Vehicle::DoorsAndSeats::getDoorDummy(int index, int door) const
{
    return configurations[index]->doorDummies[door].c_str();
}

const char *Vehicle::DoorsAndSeats::getAnimationFile(int index, int animation) const
{
    return configurations[index]->animationFiles[animation].c_str();
}

const char *Vehicle::DoorsAndSeats::getOpenSoundName(int index) const
{
    return configurations[index]->openSoundName.c_str();
}

const char *Vehicle::DoorsAndSeats::getCloseSoundName(int index) const
{
    return configurations[index]->closeSoundName.c_str();
}

bool Vehicle::LightNodeInfo::HasDummies() { return lights[0].dummy || lights[1].dummy; }

void Vehicle::LightNodeInfo::SetVisible(bool visible)
{
    Enable(visible);
    if (lights[1].node)
        lights[1].node->setVisible(visible);
    if (lights[0].node)
        lights[0].node->setVisible(visible);
}

void Vehicle::LightNodeInfo::SetVisible(bool first, bool second)
{
    Enable(first || second);
    if (lights[1].node)
        lights[1].node->setVisible(first);
    if (lights[0].node)
        lights[0].node->setVisible(second);
}

bool Vehicle::LightNodeInfo::IsVisible() const
{
    if (lights[1].node)
        return (lights[1].node->flags & 24) == 24;
    if (lights[0].node)
        return (lights[0].node->flags & 24) == 24;
    return false;
}

void Vehicle::DestroyWheels() {}

ISceneNode *Vehicle::getMesh() { return sceneNode.get(); }

const glitch::core::aabbox3d<float> &Vehicle::GetMeshBoundingBox(const ISceneNode *node) const
{
    // The two types are the four-character codes "daem" and "daes".
    if (node->getType() == 0x6d656164 || node->getType() == 0x73656164)
        return node->getBoundingBox();
    return GetMeshBoundingBox(static_cast<const ISceneNode *>(node->parent));
}

float Vehicle::getMass() { return mass; }

void Vehicle::WarmUp()
{
    LevelObject::WarmUp();
    if (hasNodePool())
        SceneNodeManager::getInstance()->manage(getNodePoolID(), this, 24);
}

bool Vehicle::isPlayerInCar() const
{
    for (int i = 0; i < seatCount; ++i)
        if (seats[i].occupant == Player::s_player)
            return true;
    return false;
}

bool Vehicle::hasAccessibleSeat() const { return getAccessibleSeat() != -1; }

int Vehicle::getAccessibleSeat() const
{
    for (int i = 0; i < seatCount; ++i)
        if (isSeatAccessible(i))
            return i;
    return -1;
}

int Vehicle::getFreePassengerSeat() const
{
    for (int i = 1; i < seatCount; ++i)
        if (!seats[i].occupant)
            return i;
    return -1;
}

int Vehicle::getFreeSeat(int wanted) const
{
    for (int i = 0; i < seatCount; ++i)
        if ((wanted == -1 || i != wanted) && !seats[i].occupant)
            return i;
    return -1;
}

bool Vehicle::hasOccupants() const
{
    if (seatCount > 0 && seats[0].occupant)
        return true;
    return hasPassengers();
}

bool Vehicle::hasPassengers() const
{
    for (int i = 1; i < seatCount; ++i)
        if (seats[i].occupant)
            return true;
    return false;
}

Character *Vehicle::getSeatOccupant(int seat) const
{
    if (seat < 0 || seat >= seatCount)
        return 0;
    return seats[seat].occupant;
}

bool Vehicle::addPassenger(Character *passenger)
{
    for (int i = 1; i < seatCount; ++i) {
        if (!seats[i].occupant) {
            seats[i].occupant = passenger;
            return true;
        }
    }
    return false;
}

bool Vehicle::removePassenger(Character *passenger)
{
    for (int i = 1; i < seatCount; ++i) {
        if (seats[i].occupant == passenger) {
            seats[i].occupant = 0;
            return true;
        }
    }
    return false;
}

bool Vehicle::removeOccupant(Character *occupant)
{
    for (int i = 0; i < seatCount; ++i) {
        if (seats[i].occupant == occupant) {
            seats[i].occupant = 0;
            return true;
        }
    }
    return false;
}

void Vehicle::notifyOccupantsOfHijacking(Character *hijacker)
{
    if (!hasOccupants())
        return;
    for (int i = 0; i < getSeatCount(); ++i) {
        if (seats[i].occupant && seats[i].occupant != hijacker) {
            seats[i].occupant->stateFlags |= 0x800000000ULL;
            seats[i].occupant->hijacker = hijacker;
        }
    }
}

void Vehicle::brake(float amount)
{
    vehicleFlags |= VEHICLE_BRAKING;
    vehicleFlags &= ~(VEHICLE_ACCELERATING | VEHICLE_REVERSING);
    throttle = amount;
}

void Vehicle::reverse(float amount)
{
    vehicleFlags |= VEHICLE_REVERSING;
    vehicleFlags &= ~(VEHICLE_ACCELERATING | VEHICLE_BRAKING);
    throttle = amount;
}

void Vehicle::turn(bool right, float amount)
{
    vehicleFlags |= VEHICLE_TURNING;
    turnIntensity = amount;
    turnRight = right;
}

int Vehicle::getBurnoutAnimation() const { return 24; }

void Vehicle::_shiftWeight(vector3df &, float) {}

Trail **Vehicle::getTrails() const
{
    Trail **trails = VEHICLE_NEW(3366) Trail *[wheelCount];
    for (int i = 0; i < wheelCount; ++i)
        trails[i] = wheels[i].trail;
    return trails;
}

TireSmoke **Vehicle::getTireSmoke() const
{
    TireSmoke **smoke = VEHICLE_NEW(3378) TireSmoke *[wheelCount];
    for (int i = 0; i < wheelCount; ++i)
        smoke[i] = wheels[i].smoke;
    return smoke;
}

void Vehicle::_processReverse(int) { engineForce = -(reverseForce * throttle); }

void Vehicle::_applyStopCondition()
{
    if (objectFlags & 1)
        return;
    if (speed <= 0.5f && stopWhenSlow)
        Stop();
}

void Vehicle::Stop()
{
    if (!isEnabled())
        return;
    LevelObject::Stop();
    velocity = vector3df(0.0f, 0.0f, 0.0f);
    vehicleFlags &= ~(VEHICLE_ACCELERATING | VEHICLE_BRAKING | VEHICLE_TURNING);
    acceleration = vector3df(0.0f, 0.0f, 0.0f);
    body->ClearLinearVelocity();
    body->SetAngularVelocity(0.0f);
    _adjustEnginePitch(0);
    unknown_088 = 0.0f;
    unknown_08c = 0.0f;
}

bool Vehicle::isStopped() const
{
    if (velocity.equals(vector3df()))
        return true;
    return isInWater();
}

void Vehicle::setFireSwitch(bool enabled)
{
    fireSwitch = enabled;
    fireStartTime = fireUpdateTime = Application::s_application->device->timer->getTime();
}

void Vehicle::toggleInterior(bool) {}
void Vehicle::removeWheelCollisions() {}

void Vehicle::removeCollisions()
{
    if (body)
        body->SetActive(false);
}

void Vehicle::resetCollisions()
{
    if (body)
        body->SetActive(true);
}

void Vehicle::showOccupants()
{
    for (int i = 0; i < seatCount; ++i)
        if (seats[i].occupant && !seats[i].occupant->IsVisible())
            seats[i].occupant->show(false);
}

void Vehicle::hideOccupants()
{
    for (int i = 0; i < seatCount; ++i)
        if (seats[i].occupant && seats[i].occupant->IsVisible())
            seats[i].occupant->hide(false);
}

void Vehicle::hide(bool)
{
    sceneNode->setVisible(false);
    if (secondaryNode)
        secondaryNode->setVisible(false);
}

bool Vehicle::swapSeats(int from)
{
    int to = getFreeSeat(from);
    if (to == -1)
        return false;
    swapSeats(getSeatOccupant(from), from, to);
    return true;
}

void Vehicle::cleanSeats()
{
    for (int i = 0; i < seatCount; ++i)
        seats[i].occupant = 0;
}

void Vehicle::closeAllDoors()
{
    for (int i = 0; i < doorCount; ++i)
        closeDoor(i);
}

bool Vehicle::isDoorClosed(int door) const
{
    if (!hasDoors || door < 0 || door >= doorCount)
        return false;
    return doors[door].state == DOOR_CLOSED || doors[door].state == DOOR_CLOSING;
}

bool Vehicle::isDoorOpened(int door) const
{
    if (!hasDoors || door < 0 || door >= doorCount)
        return false;
    return doors[door].state == DOOR_OPENED;
}

bool Vehicle::isAnyDoorOpened() const { return !areDoorsClosed(); }

bool Vehicle::isDoorOpening(int door) const
{
    if (!hasDoors || door < 0 || door >= doorCount)
        return false;
    return doors[door].state == DOOR_OPENING;
}

bool Vehicle::isDoorClosing(int door) const
{
    if (!hasDoors || door < 0 || door >= doorCount)
        return false;
    return doors[door].state == DOOR_CLOSING;
}

bool Vehicle::areDoorsClosed() const
{
    for (int i = 0; i < doorCount; ++i)
        if (doors[i].state != DOOR_CLOSED)
            return false;
    return true;
}

void Vehicle::onDoorClosed()
{
    if (areDoorsClosed()) {
        toggleInterior(false);
        enableSkinning(false);
    }
}

void Vehicle::enableSkinning(bool enabled)
{
    if (skinMesh)
        skinMesh->setIsSkinningEnabled(enabled);
}

void Vehicle::enableBackfaceCulling(bool) {}

bool Vehicle::isAnyDoorClear(const Character *character)
{
    for (int i = 0; i < doorCount; ++i) {
        b2Fixture *fixture = 0;
        if (isDoorClear(i, character, &fixture, character->isCurrentPlayer()))
            return true;
    }
    return false;
}

void Vehicle::SetRotation(const glitch::core::quaternion &rotation)
{
    LevelObject::SetRotation(rotation);
    vector3df euler(0.0f, 0.0f, 0.0f);
    rotation.toEulerDegree(euler);
    rotationX = euler.X;
    rotationY = euler.Y;
    rotationZ = euler.Z;
}

void Vehicle::loadSceneNode(bool forced)
{
    if (!hasNodePool() || sceneNode.get())
        return;
    sceneNode = grabSceneNode(0, 0, forced);
    initSunOcclusion();
}

float Vehicle::getCrushOffset() const { return crushOffset; }

void Vehicle::cleanupCrush()
{
    for (int i = 0; i < getWheelCount(); ++i)
        wheels[i].crushed = false;
}

void Vehicle::setCrashed() { crashed = true; }

const char *Vehicle::getImpactSound(float force, int material, Vehicle *) const
{
    if (material == 10 || material == 13)
        return smallImpactSound;
    if (force > 60.0f)
        return hardImpactSound;
    if (force > 30.0f)
        return mediumImpactSound;
    return smallImpactSound;
}

void Vehicle::hideWheels()
{
    for (int i = 0; i < wheelCount; ++i)
        GS3DStuff::SetVisibility(wheels[i].node, false);
}

void Vehicle::showWheels()
{
    for (int i = 0; i < wheelCount; ++i)
        GS3DStuff::SetVisibility(wheels[i].node, true);
}

void Vehicle::mobilize()
{
    if (!immobilized)
        return;
    body->SetType(b2_dynamicBody);
    body->SetMassData(&massData);
    immobilized = false;
    Stop();
}

void Vehicle::immobilize()
{
    if (immobilized)
        return;
    if (!ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
        body->SetType(b2_kinematicBody);
        immobilized = true;
        Stop();
    } else {
        Stop();
    }
}

void Vehicle::postExplosion()
{
    exploding = false;
    exploded = true;
    immobilize();
    hideWheels();
}

float Vehicle::getSpawnInitialSpeed(int level, int type, int percent)
{
    float speed;
    switch (type) {
    case 1:
        speed = 20.0f;
        break;
    case 2:
        speed = 25.0f;
        break;
    case 3:
        speed = 40.0f;
        break;
    default:
        speed = 20.0f;
        break;
    }
    return (1.0f + (level - 1) * 0.1f) * speed * 1000.0f / 3600.0f + percent * 3 / 100.0f;
}

// Animation numbers for the front-left, front-right, rear-left and rear-right seats.
int Vehicle::getEnterAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 185;
    case 1:
        return 186;
    case 2:
        return 185;
    case 3:
        return 186;
    default:
        return -1;
    }
}

int Vehicle::getExitAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 188;
    case 1:
        return 189;
    case 2:
        return 188;
    case 3:
        return 189;
    default:
        return -1;
    }
}

int Vehicle::getEjectAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 182;
    case 1:
        return 183;
    case 2:
        return 182;
    case 3:
        return 183;
    default:
        return -1;
    }
}

int Vehicle::getOpenDoorFromInsideAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 195;
    case 1:
        return 196;
    case 2:
        return 195;
    case 3:
        return 196;
    default:
        return -1;
    }
}

int Vehicle::getCloseDoorFromInsideAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 173;
    case 1:
        return 174;
    case 2:
        return 173;
    case 3:
        return 174;
    default:
        return -1;
    }
}

int Vehicle::getOpenDoorFromOutsideAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 197;
    case 1:
        return 198;
    case 2:
        return 197;
    case 3:
        return 198;
    default:
        return -1;
    }
}

int Vehicle::getCloseDoorFromOutsideAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 175;
    case 1:
        return 176;
    case 2:
        return 175;
    case 3:
        return 176;
    default:
        return -1;
    }
}

int Vehicle::getThrownOutAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 179;
    case 1:
        return 180;
    case 2:
        return 179;
    case 3:
        return 180;
    default:
        return -1;
    }
}

int Vehicle::getThrowOutAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 207;
    case 1:
        return 208;
    case 2:
        return 207;
    case 3:
        return 208;
    default:
        return -1;
    }
}

int Vehicle::getPushedOutAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 202;
    case 1:
        return 203;
    case 2:
        return 202;
    case 3:
        return 203;
    default:
        return -1;
    }
}

int Vehicle::getPushOutAnimation(int seat) const
{
    switch (seat) {
    case 0:
        return 201;
    case 1:
        return 200;
    case 2:
        return 201;
    case 3:
        return 200;
    default:
        return -1;
    }
}

bool Vehicle::isAirborne() const
{
    for (int i = 0; i < wheelCount; ++i)
        if (wheels[i].grounded)
            return false;
    return true;
}

bool Vehicle::isCompletelyGrounded() const
{
    for (int i = 0; i < wheelCount; ++i)
        if (!wheels[i].grounded)
            return false;
    return true;
}

bool Vehicle::hasAWheelDown() const
{
    for (int i = 0; i < wheelCount; ++i)
        if (wheels[i].grounded)
            return true;
    return false;
}

Vehicle::Wheel *Vehicle::getWheel(int index)
{
    if (index < wheelCount)
        return &wheels[index];
    return 0;
}

bool Vehicle::isInWater() const
{
    vector3df position = GetPosition();
    return position.Z < physics->GetWaterHeight(position);
}

bool Vehicle::isOnWater() const { return physics->info->IsCurrentMaterialID(6); }

void Vehicle::addHealth(int amount, bool raiseMaximum)
{
    health += amount;
    if (health > maxHealth) {
        if (raiseMaximum)
            maxHealth = health;
        else
            health = maxHealth;
    }
}

int Vehicle::getHighlightOffset() const { return highlightOffset; }
void Vehicle::RegisterCarSoundsCallbacks() {}
void Vehicle::UnRegisterCarSoundsCallbacks() {}
void Vehicle::setHasBeenStolen() { stolen = true; }
bool Vehicle::getHasBeenStolen() { return stolen; }

void Vehicle::playHorn()
{
    getDriver()->playSFX(0);
    hornPlaying = true;
}

int Vehicle::getUniqueId() { return uniqueId - 12330; }
int Vehicle::getcarAchievementID() { return achievementId; }

float Vehicle::_accelerateVelocity(float velocity, float target, float acceleration, float elapsed) const
{
    if (velocity > target) {
        velocity -= acceleration * elapsed;
        if (velocity < target)
            velocity = target;
    } else if (velocity < target) {
        velocity += acceleration * elapsed;
        if (velocity > target)
            velocity = target;
    }
    return velocity;
}

void Vehicle::setProperty(int property, int value)
{
    switch (property) {
    case 63:
        if (value)
            vehicleFlags |= VEHICLE_UNKNOWN_27;
        else
            vehicleFlags &= ~VEHICLE_UNKNOWN_27;
        break;
    case 163:
        if (hasDoors)
            unknown_7d9 = value != 0;
        break;
    }
}

vector3df Vehicle::getDoorPosition(int door) const
{
    if (getDoorDummy(door))
        return getDoorDummy(door)->getAbsolutePosition();
    return vector3df(-1.0f, -1.0f, -1.0f);
}

ISceneNode *Vehicle::getDoorDummy(int door) const
{
    if (door < 0 || door >= doorCount)
        return 0;
    return doors[door].dummy;
}

void Vehicle::addToDebugger() { debuggerTab = VEHICLE_NEW(7955) VehicleTab(this, "", ""); }

void Vehicle::removeFromDebugger()
{
    delete debuggerTab;
    debuggerTab = 0;
}

void Vehicle::setAttacked(bool value) { attacked = value; }

void Vehicle::notifyTargeted(bool targeted, Character *character)
{
    if (targeted)
        targetingCharacter = character;
    else
        targetingCharacter = 0;
}

void Vehicle::setTargetSpeed(float speed, bool force)
{
    if ((vehicleFlags & VEHICLE_TARGET_SPEED_LOCKED) && !force)
        return;
    targetSpeed = speed;
}

float Vehicle::getTargetSpeed() const { return targetSpeed; }

void Vehicle::setDoorUser(Character *character, int door)
{
    if (door < 0 || door >= doorCount)
        return;
    if (logDoorUsers && character != getDoorUser(door)) {
        glf::Console::Println("SET DOOR %i TO ", door);
        if (!character)
            glf::Console::Println("NULL\n");
    }
    doors[door].user = character;
}

Character *Vehicle::getDoorUser(int door) const
{
    if (door < 0 || door >= doorCount)
        return 0;
    return doors[door].user;
}

bool Vehicle::isDoorLocked(int door) const
{
    if (door < 0 || door >= doorCount)
        return false;
    return doors[door].locked;
}

bool Vehicle::isAlive() const
{
    if (LevelObject::isAlive() && !exploded && !unknown_374)
        return !unknown_4f4 || speed > 0.1f;
    return false;
}

void Vehicle::useNitros()
{
    if (usingNitro)
        return;
    maxSpeed = baseMaxSpeed * 1.4000001f;
    npcMaxSpeed = baseNpcMaxSpeed * 1.4000001f;
    setTargetSpeed(maxSpeed, true);
    accelerationForce *= 1.4000001f;
    usingNitro = true;
    resetNitroTimer();
    triggerNitroParticles();
}

void Vehicle::resetNitroTimer() { nitroTimer = 0; }
void Vehicle::stopNitroParticles() { nitroParticles.drop(); }

bool Vehicle::shouldLeaveWheelTrail() const
{
    if (!hasWheels())
        return false;
    if ((vehicleFlags & VEHICLE_BRAKING) && driveDirection == 1)
        return true;
    return unknown_100 > 0.0f || unknown_4f8 > 0.01f;
}

void Vehicle::damageOccupants(int amount, int type, LevelObject *attacker)
{
    for (int i = 0; i < getSeatCount(); ++i) {
        if (seats[i].occupant) {
            seats[i].occupant->applyDamage(amount, type, attacker, -1);
            if (seats[i].occupant->isCurrentPlayer()) {
                pokeHudLifeBar();
                AchievementManager::getInstance()->recordDamage(amount);
            }
        }
    }
}

void Vehicle::accelerate(float amount)
{
    if (usingNitro && isDriver(Player::s_player))
        unknown_4f8 = amount;
    if (vehicleFlags & VEHICLE_BRAKING)
        return;
    if (getDriver()) {
        const float scale = getDriver()->accelerationScale;
        acceleratorAmount = amount * scale;
    }
    vehicleFlags |= VEHICLE_ACCELERATING;
    vehicleFlags &= ~(VEHICLE_BRAKING | VEHICLE_REVERSING);
}

float Vehicle::_calculatePercentSkid(float amount)
{
    const float threshold = GetTireGrip();
    if (threshold * 15.0f < amount) {
        const float upper = threshold * 35.0f;
        if (upper <= amount)
            return turnIntensity * 0.6f;
        const float offset = threshold * -15.0f;
        return (amount + offset) / (upper + offset) * turnIntensity * 0.6f;
    }
    return 0.0f;
}

void Vehicle::_setPitch(float radians)
{
    basisY.Y = 1.0f;
    basisZ.Z = 1.0f;
    basisY.X = 0.0f;
    basisY.Z = 0.0f;
    basisZ.X = 0.0f;
    basisZ.Y = 0.0f;
    const double degrees = radians * 57.2957763671875f;
    basisY.rotateYZBy(degrees, vector3df());
    basisZ.rotateYZBy(degrees, vector3df());
}

void Vehicle::_pitch(float radians)
{
    const double degrees = radians * 57.2957763671875f;
    basisY.rotateYZBy(degrees, vector3df());
    basisZ.rotateYZBy(degrees, vector3df());
}

void Vehicle::_setRoll(float radians)
{
    basisX.X = 1.0f;
    basisZ.Z = 1.0f;
    basisX.Y = 0.0f;
    basisX.Z = 0.0f;
    basisZ.X = 0.0f;
    basisZ.Y = 0.0f;
    const double degrees = radians * 57.2957763671875f;
    basisX.rotateXZBy(degrees, vector3df());
    basisZ.rotateXZBy(degrees, vector3df());
}

void Vehicle::_roll(float radians)
{
    const double degrees = radians * 57.2957763671875f;
    basisX.rotateXZBy(degrees, vector3df());
    basisZ.rotateXZBy(degrees, vector3df());
}

void Vehicle::_setYaw(float radians)
{
    basisY.Y = -1.0f;
    basisX.X = 1.0f;
    basisY.X = 0.0f;
    basisY.Z = 0.0f;
    basisX.Y = 0.0f;
    basisX.Z = 0.0f;
    const double degrees = radians * 57.2957763671875f;
    basisY.rotateXYBy(degrees, vector3df());
    basisX.rotateXYBy(degrees, vector3df());
}

void Vehicle::_yaw(float radians)
{
    const double degrees = radians * 57.2957763671875f;
    basisY.rotateXYBy(degrees, vector3df());
    basisX.rotateXYBy(degrees, vector3df());
}

int Vehicle::getVelDirec()
{
    if (isEnabled()) {
        const b2Vec2 bodyVelocity = body->GetLinearVelocity();
        const vector3df velocity(bodyVelocity.x, bodyVelocity.y, 0.0f);
        const vector3df direction = GetFront();
        const vector3df front = direction;
        if (velocity.getLength() > 0.00001f) {
            const float alignment = front.dotProduct(velocity);
            if (alignment == 0.0f)
                return 2;
            if (alignment > 0.0f)
                return 1;
            return 3;
        }
    }
    return 0;
}

void Vehicle::swapSeats(int from, int to, bool remember)
{
    if (from > seatCount || to > seatCount)
        return;
    Character *first = getSeatOccupant(from);
    Character *second = getSeatOccupant(to);
    if (from >= 0 && from < seatCount)
        seats[from].occupant = 0;
    if (to >= 0 && to < seatCount)
        seats[to].occupant = 0;
    swapSeats(first, from, to);
    swapSeats(second, to, from);
    if (remember && first && second) {
        swappedFrom = from;
        swappedTo = to;
    }
}

void Vehicle::cleanDoors()
{
    for (int i = 0; i < doorCount; ++i) {
        Door &door = doors[i];
        door.state = DOOR_CLOSED;
        door.user = 0;
        door.locked = false;
        if (doors[i].node) {
            glitch::scene::ITimelineController *timeline = doors[i].node->getTimelineController().get();
            if (timeline)
                timeline->setAnimationEndCallback(0, 0);
        }
    }
}

void Vehicle::setDoorAnimation(int door, int animation, void (*callback)(glitch::scene::ITimelineController *, void *))
{
    if (door < 0 || door >= doorCount)
        return;
    if (!doors[door].node)
        return;
    doors[door].node->setCurrentAnimation(animation);
    glitch::scene::ITimelineController *timeline = doors[door].node->getTimelineController().get();
    if (timeline) {
        timeline->setCurrentTime(timeline->startTime);
        Door *data = &doors[door];
        data->vehicle = this;
        data->index = door;
        timeline->setAnimationEndCallback(callback, data);
    }
}

void Vehicle::resetDoorsAnimations()
{
    for (int i = 0; i < doorCount; ++i) {
        if (doors[i].node) {
            doors[i].node->setCurrentAnimation(doors[i].closeAnimation);
            glitch::scene::ITimelineController *timeline = doors[i].node->getTimelineController().get();
            if (timeline) {
                timeline->setCurrentTime(timeline->endTime);
                timeline->setAnimationEndCallback(0, 0);
            }
        }
        doors[i].state = DOOR_CLOSED;
        onDoorClosed();
    }
}

void Vehicle::stopSiren()
{
    if (SoundManager::getInstance()->isSoundPlaying(sirenHandle))
        SoundManager::getInstance()->stop(sirenHandle, 1.0f);
    vehicleFlags &= ~VEHICLE_UNKNOWN_27;
}

void Vehicle::stopTurret()
{
    if (SoundManager::getInstance()->isSoundPlaying(turretHandle)) {
        SoundManager::getInstance()->stop(turretHandle, 0.5f);
        SoundManager::getInstance()->resetEmitterHandle(turretHandle);
    }
    vehicleFlags &= ~VEHICLE_TURRET_SOUND;
}

void Vehicle::updateCrashed()
{
    if (!crashed)
        return;
    if (vehicleFlags & VEHICLE_CRASH_DIRECTION_SET) {
        if (GetFront().dotProduct(collisionNormal) < 0.0f)
            vehicleFlags &= ~VEHICLE_CRASH_DIRECTION_SET;
    } else {
        crashDirection = GetFront();
        vehicleFlags |= VEHICLE_CRASH_DIRECTION_SET;
    }
    crashed = false;
}

void Vehicle::adjustPosForSquishedPedestrian(const glitch::core::aabbox3d<float> &box)
{
    for (int i = 0; i < getWheelCount(); ++i) {
        if (box.isPointInside(wheels[i].position))
            wheels[i].squishHeight = box.MaxEdge.Z;
    }
}

void Vehicle::notifyDespawned(LevelObject *object)
{
    if (collisionVehicle == object)
        collisionVehicle = 0;
    if (targetingCharacter == object)
        targetingCharacter = 0;
    if (object->attributes->flags & 2)
        removeOccupant(static_cast<Character *>(object));
    if (unknown_10c == object)
        unknown_10c = 0;
    for (int i = 0; i < doorCount; ++i)
        if (getDoorUser(i) == object)
            setDoorUser(0, i);
}

void Vehicle::debugDoors()
{
    glf::Console::Println("Doors:\n");
    for (int i = 0; i < doorCount; ++i) {
        glf::Console::Println("%i - ", i);
        if (getDoorUser(i))
            getDoorUser(i);
        else
            glf::Console::Println("\n");
    }
}

void Vehicle::PostLoad(bool)
{
    if (secondaryNode)
        World::sWorld.GetObjectRoot()->addChild(secondaryNode);
}


void Vehicle::LightNodeInfo::SetScene(ISceneNode *newScene)
{
    scene = newScene;
    if (newScene) {
        {
            boost::intrusive_ptr<ISceneNode> node = newScene->getSceneNodeFromUID(lights[0].dummyName);
            lights[0].dummy = node.get();
        }
        {
            boost::intrusive_ptr<ISceneNode> node = newScene->getSceneNodeFromUID(lights[1].dummyName);
            lights[1].dummy = node.get();
        }
    } else {
        Enable(false);
    }
}

void Vehicle::LightNodeInfo::ResetAnim()
{
    const ISceneNode *nodes[2] = { lights[1].node, lights[0].node };
    for (int i = 0; i < 2; ++i) {
        const ISceneNode *node = nodes[i];
        if (node && node->getAnimators().size() > 0) {
            glitch::scene::ITimelineController *timeline = node->getAnimators().front()->getTimelineController().get();
            if (timeline) {
                timeline->setLoop(false);
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
        }
    }
}

void Vehicle::menuCleanup()
{
    SoundManager::getInstance()->stop(engineHandle, 0.0f);
    SoundManager::getInstance()->stop(secondEngineHandle, 0.0f);
    enginePitchSpeed = 0.0f;
    unknown_100 = 0.0f;
    vehicleFlags &= ~(VEHICLE_ACCELERATING | VEHICLE_BRAKING);
    UpdateCarSounds();
}

void Vehicle::enableLights(bool enabled)
{
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    if (enabled) {
        frontLights.lights[0].dummyName = gCarLightBdae[0].firstDummy;
        frontLights.lights[1].dummyName = gCarLightBdae[0].secondDummy;
        frontLights.pool = manager->findOrCreatePool(gCarLightBdae[0].file, 0, 0);
        frontLights.SetScene(sceneNode.get());
        rearLights.lights[0].dummyName = gCarLightBdae[1].firstDummy;
        rearLights.lights[1].dummyName = gCarLightBdae[1].secondDummy;
        rearLights.pool = manager->findOrCreatePool(gCarLightBdae[1].file, 0, 0);
        rearLights.SetScene(sceneNode.get());
        sirenLights.lights[0].dummyName = gCarLightBdae[2].firstDummy;
        sirenLights.lights[1].dummyName = gCarLightBdae[2].secondDummy;
        sirenLights.pool = manager->findOrCreatePool(gCarLightBdae[2].file, 0, 0);
        sirenLights.SetScene(sceneNode.get());
    } else {
        frontLights.SetScene(0);
        rearLights.SetScene(0);
        sirenLights.SetScene(0);
    }
}

void Vehicle::cleanupSounds()
{
    if (Player::s_player->getVehicle() == this && Player::s_player->hasState(0x100)
        && Player::s_player->hasState(0x800000))
        return;
    if (carSounds) {
        if (metaType != 285)
            delete carSounds;
        carSounds = 0;
    }
    if (soundParameters) {
        delete soundParameters;
        soundParameters = 0;
    }
}

void Vehicle::_getTurboDataHandles(TurboSoundSettings &settings, Structs::VehicleSoundPack *pack)
{
    SoundManager *manager = SoundManager::getInstance();
    settings.unknown_08 = manager->getDataHandle(pack->unknown_100);
    settings.unknown_48 = manager->getDataHandle(pack->unknown_ec);
    for (int i = 0; i < pack->turboSoundCount; ++i)
        settings.unknown_80[i] = manager->getDataHandle(pack->turboSounds[i]);
}

void Vehicle::killOccupants()
{
    for (int i = 0; i < seatCount; ++i) {
        if (!seats[i].occupant)
            continue;
        if (seats[i].occupant == Player::s_player) {
            Player::s_player->hide(true);
            Player::s_player->setHealth(0);
            Player *player = Player::s_player;
            player->stateFlags |= 0x2000;
            player->stateFlags &= ~0x1000ull;
        } else {
            seats[i].occupant->hide(true);
            seats[i].occupant->setHealth(0);
        }
    }
}

void Vehicle::_processBrake(int)
{
    if (unknown_554 < 80.0f)
        unknown_554 = 80.0f;
    if (driveDirection == 1) {
        engineForce = -GetBraking() * throttle;
        return;
    }
    Character *driver = getDriver();
    if (driver && driver->isCurrentPlayer()) {
        if (!(vehicleFlags & 0x40)) {
            engineForce = -reverseForce * throttle;
            body->WakeUp();
        }
        return;
    }
    if (!(objectFlags & 1))
        Stop();
    vehicleFlags |= VEHICLE_BRAKING;
}

void Vehicle::_shiftGears(unsigned int speed)
{
    if (getVelDirec() == 3) {
        gear = -1;
        return;
    }
    if (gear == -1)
        gear = 1;
    if (gear < gearProfiles[gearProfile].gearCount
        && speed >= gearProfiles[gearProfile].shiftSpeeds[gear - 1] * npcMaxSpeed)
        ++gear;
    else if (gear > 1 && speed < gearProfiles[gearProfile].shiftSpeeds[gear - 2] * npcMaxSpeed)
        --gear;
}

void Vehicle::enable()
{
    if (!gEnableVehicles)
        return;
    const bool wasEnabled = isEnabled();
    LevelObject::enable();
    vehicleFlags &= ~(1u << 28);
    if (!wasEnabled) {
        init();
        if (secondaryNode) {
            World::sWorld.GetObjectRoot()->addChild(secondaryNode);
            secondaryNode->setVisible(true);
        }
        objectFlags8 |= 4;
    }
    repair(false);
    stolen = false;
}

void Vehicle::loadExplosion(const char *animation)
{
    explosionAnimator = glitch::collada::CColladaDatabase::constructAnimator(animation, 0);
    if (explosionAnimator.get())
        explosionTimeline = explosionAnimator.get()->getTimelineController().get();
}

void Vehicle::destroy()
{
    if (destroyed)
        return;
    killOccupants();
    stopDriving();
    Stop();
    stopSiren();
    destroyed = true;
    showHighlight(-1);
    CHudManager::displayOnMinimap(this, false, true);
    MenuMgr::getInstance()->objects.remove(this);
    AchievementManager::getInstance()->recordDestroyedVehicle(*this);
    unknown_6c0 = true;
    if (!isActor())
        setTransparent(true, 1.0f);
    destroyed = true;
    if (objectFlags8 & 0x80000)
        objectFlags8 |= 0x800;
}

ISceneNode *Vehicle::getNearestDoorDummy(vector3df point)
{
    float distance = 0.0f;
    ISceneNode *nearest = 0;
    point.Z = 0.0f;
    for (int i = 0; i < doorCount; ++i) {
        if (!doors[i].dummy)
            continue;
        vector3df position = doors[i].dummy->getAbsolutePosition();
        const float candidate = (point - vector3df(position.X, position.Y, 0.0f)).getLengthSQ();
        if (!nearest || candidate < distance) {
            nearest = doors[i].dummy;
            distance = candidate;
        }
    }
    return nearest;
}

void Vehicle::resetPreviousPos()
{
    const glitch::core::CMatrix4<float> &transformation = sceneNode->getAbsoluteTransformation();
    transformation.rotateVect(worldOffset, localOffset);
    const vector3df position(body->position.x * 100.0f, body->position.y * 100.0f, body->height * 100.0f);
    previousX = position.X;
    previousY = position.Y;
    previousZ = position.Z;
}

void Vehicle::pokeHudLifeBar()
{
    if (unknown_70c)
        CHudManager::getInstance().pokeHealthBar(false);
    else
        CHudManager::getInstance().pokeCarBar(false);
}

void Vehicle::LightNodeInfo::StartAnim(bool loop)
{
    Enable(true);
    const ISceneNode *nodes[2] = { lights[1].node, lights[0].node };
    for (int i = 0; i < 2; ++i) {
        const ISceneNode *node = nodes[i];
        if (node && node->getAnimators().size() > 0) {
            glitch::scene::ITimelineController *timeline = node->getAnimators().front()->getTimelineController().get();
            if (timeline) {
                timeline->setLoop(loop);
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(1.0f);
            }
        }
    }
}

void Vehicle::LightNodeInfo::UpdateVisible(int elapsed, float health)
{
    const int index = (int)((1.0f - health) * 10.0f);
    if (!gFlickerIntervals[index][0].enabled) {
        SetVisible(false, false);
        return;
    }
    if (!gFlickerIntervals[index][1].enabled) {
        SetVisible(true, true);
        side = -1;
        return;
    }
    timer -= elapsed;
    if (timer < 0) {
        if (on) {
            timer = gFlickerIntervals[index][1].duration;
            flickerOff = !flickerOff;
        } else {
            timer = gFlickerIntervals[index][0].duration;
        }
        if (timer > 0)
            on = !on;
    }
    bool visible;
    if (on) {
        visible = true;
    } else if (flickerOff && ((timer >> shift) & 1)) {
        visible = true;
        shift = lrand48() % 5 + 4;
    } else {
        visible = false;
    }
    if (side == -1)
        side = lrand48() % 2;
    if (side)
        SetVisible(visible, true);
    else
        SetVisible(true, visible);
}

ISceneNode *Vehicle::getSmokeNode(bool create)
{
    if (create && !smokeNode && effectsParent) {
        smokeNode = SceneNodeManager::getInstance()->grab(gSmoke00PoolId, 0, 0, 0, true);
        if (smokeNode) {
            smokeNode->setVisible(false);
            const glitch::scene::AnimatorList &animators = smokeNode->getAnimators();
            if (animators.begin() != animators.end()) {
                smokeTimeline = animators.front()->getTimelineController().get();
                if (smokeTimeline)
                    smokeTimeline->setLoop(false);
            }
            effectsParent->addChild(smokeNode);
        }
    }
    return smokeNode;
}

ISceneNode *Vehicle::getFireNode(bool create)
{
    if (create && !fireNode && effectsParent) {
        fireNode = SceneNodeManager::getInstance()->grab(gFirePoolId, 0, 0, 0, true);
        if (fireNode) {
            fireNode->setVisible(false);
            const glitch::scene::AnimatorList &animators = fireNode->getAnimators();
            if (animators.begin() != animators.end()) {
                fireTimeline = animators.front()->getTimelineController().get();
                if (fireTimeline)
                    fireTimeline->setLoop(false);
            }
            effectsParent->addChild(fireNode);
        }
    }
    return fireNode;
}

void Vehicle::_getDataHandles(CSInitParameters &parameters, Structs::VehicleSoundPack *pack)
{
    SoundManager *manager = SoundManager::getInstance();
    for (int i = 0; i < pack->loadSoundCount; ++i)
        parameters.loadSounds[i] = manager->getDataHandle(pack->loadSounds[i]);
    for (int i = 0; i < pack->coastSoundCount; ++i)
        parameters.coastSounds[i] = manager->getDataHandle(pack->coastSounds[i]);
    parameters.unknown_3b8 = manager->getDataHandle(pack->unknown_bc);
    parameters.unknown_400 = manager->getDataHandle(pack->unknown_c4);
    parameters.unknown_430 = manager->getDataHandle(pack->unknown_04);
}

void Vehicle::startDriving()
{
    if (isPlayerInCar()) {
        soundTrigger = true;
        unknown_7e0 = true;
        soundMode = 2;
        currentRpm = idleRpm;
    }
    if (seatCount > 0 && seats[0].occupant == Player::s_player && s_radioOn && !ScriptManager::getInstance()->isInCinematic()) {
        SoundManager::getInstance();
        SoundManager::resetRadioListeningTime();
    }
    if (vehicleFlags & 0x10000) {
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
        MenuMgr::getInstance()->objects.remove(this);
    }
    vehicleFlags |= 0x10;
    objectFlags = 0;
    unknown_100 = 0.0f;
    if (isPlayerInCar() && GS3DStuff::GetTrailMgr())
        GS3DStuff::GetTrailMgr()->SetSegmentWidth((float)trailWidth);
}

void Vehicle::stopDriving()
{
    _cleanupSounds(false);
    if (isStopped() && isPlayerInCar())
        unknown_7e0 = false;
    else
        _updateNPCEngine(GetPosition(), 1);
    for (int i = 0; i < wheelCount; ++i)
        if (wheels[i].smoke)
            wheels[i].smoke->setVisible(false);
    if (isPlayerInCar()) {
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].trail) {
                GS3DStuff::GetTrailMgr()->FreeTrail(wheels[i].trail);
                wheels[i].trail = 0;
            }
        }
    }
    vehicleFlags &= ~0x10;
    unknown_08c = 0.0f;
    unknown_088 = 0.0f;
    unknown_094 = 0.0f;
}

void Vehicle::_handleBurnoutTrigger(bool triggered, const b2Vec2 &anchor)
{
    if (!burnoutEnabled)
        return;
    if (burnoutActive && triggered) {
        body->WakeUp();
        if (!burnoutJoint) {
            b2RevoluteJointDef definition;
            definition.Initialize(body, PhysicAttributes::s_groundBody, anchor);
            burnoutJoint = PhysicAttributes::s_world->CreateJoint(&definition);
        }
    } else {
        burnoutActive = false;
        if (burnoutJoint) {
            PhysicAttributes::s_world->DestroyJoint(burnoutJoint);
            burnoutJoint = 0;
        }
    }
}

void Vehicle::swapSeats(Character *character, int from, int to)
{
    if (!character)
        return;
    if (from == 0) {
        character->stateFlags &= ~0x800000ull;
        if (character->isCurrentPlayer()) {
            stopDriving();
            g_lockFreelook = true;
            CameraManager::getInstance()->camera->setTarget(character);
        }
    }
    character->seat = to;
    character->setInSeat();
    if (to == 0 && character->isCurrentPlayer()) {
        vehicleFlags &= ~VEHICLE_TARGET_SPEED_LOCKED;
        setTargetSpeed(getMaxSpeed(), false);
        startDriving();
        g_lockFreelook = false;
        CameraManager::getInstance()->camera->setTarget(this);
    }
    if (character->isCurrentPlayer())
        static_cast<Player *>(character)->setNextWeapon(character->getWeapon()->getWeaponType());
    else
        character->equipWeapon(character->getWeapon(), true, true);
}

void Vehicle::openDoor(int door)
{
    if (door < 0 || door >= doorCount || !hasDoors)
        return;
    if (isDoorOpened(door) || isDoorOpening(door))
        return;
    if (areDoorsClosed()) {
        toggleInterior(true);
        enableSkinning(true);
    }
    doors[door].state = DOOR_OPENING;
    setDoorAnimation(door, doors[door].openAnimation, openDoorCallback);
    if (DoorsAndSeats::getInstance()->getOpenSoundName(doorsAndSeatsIndex))
        SoundManager::getInstance()->playSound(DoorsAndSeats::getInstance()->getOpenSoundName(doorsAndSeatsIndex),
                                               getDoorPosition(door), false, 0.0f);
}

void Vehicle::SetPosition(const vector3df &position)
{
    LevelObject::SetPosition(position);
    if (sceneNode.get())
        collisionMesh.transform(sceneNode.get()->getAbsoluteTransformation());
    if (body) {
        if (physics) {
            for (int i = 0; static_cast<unsigned int>(i) < physics->getInfoCount(); ++i) {
                PhysicInfo &info = physics->info[i];
                info.unknown_38 = 0.0f;
                info.unknown_3c = 0.0f;
                info.unknown_40 = 999999.0f;
            }
        }
        body->SetTransformZ(position.Z / 100.0f, &sceneNode->getAbsoluteTransformation().getRow(2).X);
        body->SetTransform(b2Vec2(position.X / 100.0f, position.Y / 100.0f), body->angle);
        ResetBodyPosition();
    }
}

void Vehicle::OnSpawn()
{
    loadSceneNode(true);
    stolen = false;
    objectFlags8 |= 2;
    LevelObject::OnSpawn();
    init();
    sceneNode->setVisible(true);
    ResetBodyPosition();
    if (secondaryNode)
        secondaryNode->setVisible(true);
    objectFlags8 |= 4;
    SetUv(true);
    unknown_374 = 0;
    unknown_1f0 = false;
    unknown_6c0 = false;
    unknown_6bc = 1000;
    unknown_370 = 1000;
    unknown_6c1 = true;
    if (crushedNode)
        crushedNode->setVisible(false);
    if (!isActor())
        setTransparent(true, 0.0f);
    vehicleFlags &= ~VEHICLE_BRAKING;
}

void Vehicle::debug(glitch::video::IVideoDriver *)
{
    vector3df corners[4];
    getCollisionRect(corners, 50.0f);
    corners[0].Z = GetPosition().Z + 50.0f;
    corners[1].Z = GetPosition().Z + 50.0f;
    corners[2].Z = GetPosition().Z + 50.0f;
    corners[3].Z = GetPosition().Z + 50.0f;
    GS3DStuff::draw3DLineBuffered(corners[0], corners[1], glitch::video::SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[1], corners[2], glitch::video::SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[2], corners[3], glitch::video::SColor(255, 255, 255, 255));
    GS3DStuff::draw3DLineBuffered(corners[3], corners[0], glitch::video::SColor(255, 255, 255, 255));
}

void Vehicle::tagForKill(bool tagged, bool showOnMap)
{
    if (tagged) {
        vehicleFlags |= VEHICLE_TAGGED_FOR_KILL;
        objectFlags8 |= 4;
        if (showOnMap) {
            showHighlight(0);
            CHudManager::displayOnMinimap(this, true, true);
            MenuMgr::getInstance()->addObject(this);
        }
    } else {
        vehicleFlags &= ~VEHICLE_TAGGED_FOR_KILL;
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, tagged, true);
        MenuMgr::getInstance()->objects.remove(this);
    }
}

void Vehicle::triggerNitroParticles()
{
    if (nitroParticles.node)
        return;
    AttachedParticleSystem &system = nitroParticles;
    if (wheelCount <= 2)
        system.grab(m_singleNitroParticlePoolId);
    else
        system.grab(m_doubleNitroParticlePoolId);
    sceneNode->addChild(nitroParticles.node);
    nitroParticles.node->setPosition(vector3df(0.0f, 0.0f, 0.0f));
    nitroActive = true;
    startParticlesFX(system, true, false);
}

void Vehicle::disable()
{
    if (!isEnabled())
        return;
    Character *driver = getDriver();
    if (driver) {
        driver->moveOutOfVehicle();
        if (!driver->isPlayer() && !driver->isActor())
            manager->disable(driver, false);
    }
    if (vehicleFlags & VEHICLE_TAGGED_FOR_KILL)
        tagForKill(false, true);
    if (secondaryNode) {
        sceneNode->addChild(secondaryNode);
        secondaryNode = 0;
    }
    stopSiren();
    _cleanupSounds(true);
    repair(false);
    Stop();
    clean();
    LevelObject::disable();
}

void Vehicle::OnDespawn()
{
    LevelObject::OnDespawn();
    unknown_6b8 = -5000;
    objectFlags8 &= ~0x1000;
    stopSiren();
    repair(false);
    Stop();
    clean();
    _cleanupSounds(true);
    if (getDriver()) {
        getDriver()->objectFlags8 |= 0x80;
        getDriver()->reparentToWorld(false);
        GS3DStuff::forceDespawn(getDriver());
    }
    for (int i = 0; i < seatCount; ++i) {
        if (seats[i].occupant) {
            seats[i].occupant->onVehicleDespawn();
            seats[i].occupant = 0;
        }
    }
    setTransparent(false, 1.0f);
    if (hasNodePool())
        dropSceneNode();
    else
        sceneNode->setVisible(false);
}

void Vehicle::clean()
{
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].smoke) {
            SceneNodeManager::getInstance()->drop(gSmoke01PoolId, wheels[i].smoke);
            wheels[i].smoke = 0;
        }
    }
    if (body) {
        DestroyWheels();
        DestroyBody(PhysicAttributes::s_world, body, true);
        if (secondaryNode)
            secondaryNode->setVisible(false);
        if (physics) {
            delete physics;
            physics = 0;
        }
    }
    if (ScriptManager::getInstance()->lockedVehicle == this)
        ScriptManager::getInstance()->setLockedVehicle(0);
    targetingCharacter = 0;
    unknown_7d9 = false;
    vehicleFlags &= ~VEHICLE_TARGET_SPEED_LOCKED;
    rearLights.SetVisible(false);
    cleanSeats();
    cleanDoors();
    removeFromDebugger();
    setAttacked(false);
}

void Vehicle::rent(bool rented)
{
    vehicleFlags |= 0x10000;
    setMapIcon(32);
    showHighlight(rented ? 3 : -1);
    CHudManager::displayOnMinimap(this, rented, true);
    MenuMgr::getInstance()->objects.remove(this);
    if (rented)
        MenuMgr::getInstance()->addObject(this);
}

void Vehicle::dropSceneNode()
{
    ISceneNode *node = sceneNode.get();
    if (secondaryNode) {
        secondaryNode->setVisible(false);
        node->addChild(secondaryNode);
        secondaryNode = 0;
    }
    LevelObject::dropSceneNode();
    if (crushedNode)
        crushedNode->remove();
    morphingMesh = 0;
    skinMesh = 0;
    interior = 0;
    unknown_560 = 0;
    unknown_564 = 0;
    unknown_568 = 0;
    if (wheels) {
        for (int i = 0; i < wheelCount; ++i)
            wheels[i].node = 0;
    }
    unknown_0dc = 0;
    effectsParent = 0;
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    if (smokeNode) {
        manager->drop(gSmoke00PoolId, smokeNode);
        smokeNode = 0;
    }
    if (fireNode) {
        manager->drop(gFirePoolId, fireNode);
        fireNode = 0;
    }
    frontLights.SetScene(0);
    rearLights.SetScene(0);
    sirenLights.SetScene(0);
    unknown_6c8 = true;
}

// Sets the progress within the current gear and the engine pitch from it.
float Vehicle::_adjustEnginePitch(unsigned int speed)
{
    const GearProfile &profile = gearProfiles[gearProfile];
    const float speedValue = static_cast<float>(speed);
    const float maximum = npcMaxSpeed;
    float range = profile.maxPitches[0] - profile.minPitches[0];
    float pitch;
    float weight;
    if (profile.gearCount <= 1) {
        gearProgress = (velocity.X * velocity.X + velocity.Y * velocity.Y + velocity.Z * velocity.Z) / (maxSpeed * maxSpeed);
        pitch = range * gearProgress + profile.minPitches[0];
        weight = 0.0f;
    } else {
        const float normalised = speedValue / maximum;
        if (gear == 1 || gear == -1) {
            weight = gearProgress = normalised / profile.shiftSpeeds[0];
            pitch = range * weight + profile.minPitches[0];
            if (gear == -1 && profile.shiftSpeeds[0] < normalised)
                pitch = profile.maxPitches[0];
        } else {
            const float lower = profile.shiftSpeeds[gear - 2];
            gearProgress = (normalised - lower) / (profile.shiftSpeeds[gear - 1] - lower);
            range = profile.maxPitches[gear - 1] - profile.minPitches[gear - 1];
            pitch = range * gearProgress + profile.minPitches[gear - 1];
            weight = 1.0f;
        }
    }

    gearProgress = clamp(gearProgress, 0.0f, 1.0f);

    enginePitchSpeed = speedValue * 0.2f + pitch * maximum * 0.75 * 0.8f;
    if (enginePitchSpeed < 0.0f)
        enginePitchSpeed = 0.0f;
    return 1.0f - weight;
}

// Selects the reflection picture of all vehicles for day or night.
void Vehicle::changeEnvMapTex(bool day)
{
    const char *const file = day ? "car_body_reflection.tga" : "car_body_reflection_night.tga";
    boost::intrusive_ptr<glitch::video::ITexture> texture = GetVideoDriver()->getTextureManager()->getTexture(file, 0);
    glitch::video::CGlobalMaterialParameterManager *const parameters = GetVideoDriver()->getGlobalParameters();
    parameters->setParameter(GetVideoDriver()->getGlobalParameters()->getId("ReflectionSampler"), 0, texture);
}

GameObjectType::Enum Vehicle::sType = GameObjectType::COUNT;

int Vehicle::accelerometerLeanCenter = 40;
int Vehicle::m_singleNitroParticlePoolId = -1;
int Vehicle::m_doubleNitroParticlePoolId = -1;
int Vehicle::m_heavyHitParticlePoolId = -1;
bool Vehicle::s_radioOn = true;
const int Vehicle::FIRST_CAR_STRID = 12330;
