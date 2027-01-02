// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/vehicles/Moto.cpp. Rio derives the driver from a
// passenger list, reads the tuned specifications and shows its own controls tutorial.

#include "Moto.h"

const Rtti *Moto::GetRtti() const
{
    return &sRtti;
}

void Moto::loadExplosion()
{
    Vehicle::loadExplosion("./anim_bike_explode.bdae");
}

glitch::scene::ISceneNode *Moto::getSkinMesh()
{
    return bodyMorpher;
}

Moto *Moto::New(bool create)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Moto(create);
}

Moto *Moto::NewAndLoad(DataStream &stream, bool create)
{
    Structs::Moto description;
    description.Read(stream);
    return NewAndLoad(description, create);
}

Moto *Moto::NewAndLoad(const Structs::Moto &description, bool create)
{
    Moto *moto = New(create);
    moto->Load(description);
    moto->WarmUp();
    return moto;
}

Moto::Moto(bool create)
    : Vehicle(create), unknown_81c(0.0f), turnAmount(0.0f), riderAccelerating(false)
{
    wheelCount = 2;
    wheels = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Moto.cpp", 61, 2) WheelInfo[2];
    for (int i = 0; i < wheelCount; i++)
        wheels[i].reset();
    brakingTime = 0.0f;
}

// Copies the specifications of this motorcycle to the tweaker variables.
void Moto::LoadPhysicsTweakParams()
{
    g_overrideMotoSpecs = false;
    g_springStiffness = springStiffness;
    g_springDamping = springDamping;
    g_springLengthOverWheel = springLengthOverWheel;
    g_springLengthUnderWheel = springLengthUnderWheel;
    g_massMoto = mass;
    g_tireGripMoto = tireGrip;
    g_tireGripBrakingFactorMoto = tireGripBrakingFactor;
    g_turningMoto = turning;
    g_frontRearRatioMoto = frontRearRatio;
    g_frontRearRatioBreakingMoto = frontRearRatioBreaking;
    g_brakingMoto = braking / 1.125f;
}

bool Moto::UseTweakerOverrides()
{
    return g_overrideMotoSpecs && getDriver() && getDriver()->isCurrentPlayer();
}

float Moto::GetSpringLengthOverWheel()
{
    return UseTweakerOverrides() ? g_springLengthOverWheel : springLengthOverWheel;
}

float Moto::GetSpringLengthUnderWheel()
{
    return UseTweakerOverrides() ? g_springLengthUnderWheel : springLengthUnderWheel;
}

float Moto::GetTireGrip()
{
    if (getDriver() && getDriver()->isCurrentPlayer()) {
        float grip = g_overrideMotoSpecs ? g_tireGripMoto : tireGrip;
        if (brakingTime > 0.0f)
            grip *= g_overrideMotoSpecs ? g_tireGripBrakingFactorMoto : tireGripBrakingFactor;
        return grip;
    }
    return tireGrip;
}

float Moto::GetBraking()
{
    return UseTweakerOverrides() ? g_brakingMoto * 1.125f : braking;
}

void Moto::WarmUp()
{
    LevelObject::WarmUp();
    if (hasNodePool())
        SceneNodeManager::getInstance()->manage(getNodePoolID(), this, 28);
}

void Moto::init()
{
    Vehicle::init();
}

void Moto::clean()
{
    Vehicle::clean();
}

glitch::scene::ISceneNode *Moto::grabSceneNode(int type, void ***, bool create)
{
    void **info;
    glitch::scene::ISceneNode *const result = Vehicle::grabSceneNode(type ? type : 28, &info, create);
    wheels[0].node = static_cast<glitch::scene::ISceneNode *>(info[24]);
    wheels[1].node = static_cast<glitch::scene::ISceneNode *>(info[25]);
    const glitch::core::aabbox3df &box = wheels[0].node->getBoundingBox();
    wheelSpacing = static_cast<unsigned int>((box.MaxEdge.Y - box.MinEdge.Y) * 0.5f);
    bodyNode = static_cast<glitch::scene::ISceneNode *>(info[26]);
    enableBackfaceCulling(true);
    if (objectFlags & 1)
        CreateBody();
    return result;
}

int Moto::setupSceneNode(int type, glitch::scene::ISceneNode *node, int pool, void **data)
{
    const int result = Vehicle::setupSceneNode(type, node, pool, data);
    data[24] = node->getSceneNodeFromUID("wheel_front-node").px;
    data[25] = node->getSceneNodeFromUID("wheel_back-node").px;
    data[17] = node->getSceneNodeFromUID("car_body-mesh-morpher").px;
    data[26] = node->getSceneNodeFromUID("car_body-node").px;
    data[27] = reinterpret_cast<void *>(SceneNodeManager::getInstance()->findOrCreatePool("./p_smoke_01.bdae", 0, 0));
    return result;
}

void Moto::Load(const Structs::Moto &description)
{
    Vehicle::Load(description);
    unknown_838 = description.unknown_16c;
}

void Moto::loadExtraNodeElements()
{
    wheels[0].node = sceneNode->getSceneNodeFromUID("wheel_front-node").px;
    wheels[1].node = sceneNode->getSceneNodeFromUID("wheel_back-node").px;
    bodyMorpher = sceneNode->getSceneNodeFromUID("car_body-mesh-morpher").px;
    bodyNode = sceneNode->getSceneNodeFromUID("car_body-node").px;
    if (gSmoke01PoolId >= 0) {
        for (int i = 0; i < wheelCount; i++) {
            wheels[i].smokeNode = SceneNodeManager::getInstance()->grab(gSmoke01PoolId, 0, 0, 0, true);
            wheels[i].smokeNode->setVisible(false);
        }
    }
}

void Moto::dropSceneNode()
{
    Vehicle::dropSceneNode();
    bodyNode = 0;
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    manager->drop(gSmoke01PoolId, wheels[0].smokeNode);
    manager->drop(gSmoke01PoolId, wheels[1].smokeNode);
    wheels[0].smokeNode = 0;
    wheels[1].smokeNode = 0;
}

void Moto::CreateWheels(Box2DUserInfo *)
{
    if (!wheels[0].node)
        return;
    wheels[0].setPosition(wheels[0].node->getPosition());
    wheels[0].position.Z = 0.0f;
    wheels[1].setPosition(wheels[1].node->getPosition());
    wheels[1].position.Z = 0.0f;
    const glitch::core::vector3df centre =
        (wheels[0].position + wheels[1].position) / static_cast<float>(wheelCount);
    wheelCentre = centre;
}

void Moto::ResetBodyPosition()
{
    if (!isEnabled())
        return;
    glitch::core::vector3df rotation(0.0f, 0.0f, 0.0f);
    GetRotation().toEulerDegree(rotation);
    const glitch::core::matrix4 *transformation;
    body->SetTransformZ(GetPosition().Z / 100.0f,
                        (transformation = &sceneNode->getRelativeTransformation(),
                         &glitch::core::vector3df(transformation->M[8], transformation->M[9],
                                                  transformation->M[10]).X));
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), rotation.Z * 0.017453292f);
    resetPreviousPos();
    if (wheels[0].node) {
        wheels[0].position = glitch::core::vector3df(wheels[0].node->getPosition());
        wheels[0].position.Z = 0.0f;
        wheels[1].position = glitch::core::vector3df(wheels[1].node->getPosition());
        wheels[1].position.Z = 0.0f;
        wheelCentre = (wheels[0].position + wheels[1].position) / static_cast<float>(wheelCount);
    }
    resetDistance = 1000.0f;
}

void Moto::respondToCollision(const glitch::core::vector3df &normal, float force)
{
    const glitch::core::vector3df forwardVector = GetFront();
    const float forward = (normal / force).dotProduct(forwardVector);
    {
        WheelInfo &wheel = wheels[0];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(-forward * force * 15.0f, 0.0f, 500.0f);
    }
    {
        WheelInfo &wheel = wheels[1];
        const float spin = wheel.spin;
        wheel.spin = spin + glitch::core::clamp(force * forward * 15.0f, 0.0f, 500.0f);
    }
    wheels[0].skidding = false;
    wheels[1].skidding = false;
}

int Moto::getProperty(int property) const
{
    return Vehicle::getProperty(property);
}

void Moto::_processAccel(int value)
{
    Vehicle::_processAccel(value);
    if (!riderAccelerating && getDriver() && !unknown_350) {
        if (!getDriver()->chasedVehicle)
            getDriver()->setAnimation(194, 1.0f, 125, Character::onAnimationEnd, false);
        riderAccelerating = true;
    }
}

void Moto::_processBrake(int)
{
    if (minBrakeSpeed < 80.0f)
        minBrakeSpeed = 80.0f;
    if (controlMode == 1) {
        brakeForce = -GetBraking() * brakeScale;
    } else if (getDriver() && getDriver()->isCurrentPlayer()) {
        if (!(flags & 0x40) && !riderAccelerating) {
            brakeForce = -brakeForwardForce;
            body->WakeUp();
        } else {
            engineOn = true;
        }
    } else {
        if (unknown_fc & 1)
            engineOn = true;
        else
            Stop();
        flags |= 2;
    }
    if (getDriver() && getDriver()->isCurrentPlayer() && brakeForce < 0.0f && driftAmount > 0.0f) {
        glitch::core::vector3df direction = velocity;
        glitch::core::vector3df forward = front;
        direction.normalize();
        forward.normalize();
        if (direction.dotProduct(forward) < 0.9f)
            brakeForce = 0.0f;
    }
}

void Moto::_processReverse(int)
{
    brakeForce = -brakeForwardForce;
}

void Moto::_applyStopCondition()
{
    if ((unknown_fc & 1) || !(speed <= 0.5f) || !engineOn || unknown_350)
        return;
    if (controlMode)
        static_cast<LevelObject *>(this)->Stop();
    riderAccelerating = false;
}

void Moto::Stop()
{
    Vehicle::Stop();
    riderAccelerating = false;
}

void Moto::startDriving()
{
    Vehicle::startDriving();
    if ((StoryManager::getInstance()->flags & 1) && !s_motoTutorial
        && !ScriptManager::getInstance()->isInCinematic() && isDrivenBy(Player::s_player)) {
        s_motoTutorial = true;
        if (MenuMgr::getInstance()->textLayout) {
            if (!Application::s_application->getPowerAConnected()) {
                if (!isFlagPowerAOnMoto) {
                    if (glf::App::GetInstance()->isXperia())
                        MenuMgr::getInstance()->textLayout->showTutorial(12594, 12908, 0);
                    else
                        MenuMgr::getInstance()->textLayout->showTutorial(12594, 12595, 0);
                }
            } else {
                MenuMgr::getInstance()->textLayout->showTutorial(12594, 12936, 0);
            }
            isFlagPowerAOnMoto = false;
        }
    }
}

void Moto::collision(float force)
{
    Vehicle::collision(force);
    riderAccelerating = true;
}

void Moto::spinWheels(float time)
{
    distanceSQ += velocity.getLengthSQ();
    accelerationSQ += velocity.getLengthSQ() - previousVelocity.getLengthSQ();

    glitch::core::vector3df euler(0.0f, 0.0f, 0.0f);
    wheels[1].node->getRotation().toEulerDegree(euler);
    euler *= glitch::core::DEGTORAD;
    if (unknown_350)
        wheels[1].node->setRotation(
            glitch::core::quaternion(euler - glitch::core::vector3df(time * 50.0f, 0.0f, 0.0f)));
    else
        wheels[1].node->setRotation(glitch::core::quaternion(euler + glitch::core::vector3df(
            (controlMode != 3 ? 1.0f : -1.0f)
                * body->GetLinearVelocityFromWorldPoint(
                          b2Vec2(wheels[1].wheelPosition.X / 100.0f, wheels[1].wheelPosition.Y / 100.0f)).Length()
                / 25.0f * time / 16.666666f,
            0.0f, 0.0f)));
    spinAngle += (controlMode != 3 ? -1.0f : 1.0f)
        * body->GetLinearVelocityFromWorldPoint(
                  b2Vec2(wheels[0].wheelPosition.X / 100.0f, wheels[0].wheelPosition.Y / 100.0f)).Length()
        / 25.0f * time / 16.666666f;

    glitch::core::quaternion steering;
    glitch::core::quaternion spin;
    steering.fromAngleAxis(steeringAngle, glitch::core::vector3df(0.0f, 0.0f, 1.0f));
    spin.fromAngleAxis(-spinAngle, glitch::core::vector3df(1.0f, 0.0f, 0.0f));
    if (unknown_350)
        wheels[0].node->setRotation(steering);
    else if (velocity.getLengthSQ() > 0.0f || isDrivenBy(Player::s_player))
        wheels[0].node->setRotation(steering * spin);
    else
        wheels[0].node->setRotation(spin);
}

void Moto::playDriveSfx(unsigned int gear)
{
    if (!((flags & 0x10) && isPlayerInCar()))
        return;

    const bool skids = driftAmount > 0.0f && isCompletelyGrounded();
    const bool skidPlaying = isSfxActive(skidSound, skidSoundStopping);
    if (skids && !skidPlaying)
        skidSound = SoundManager::getInstance()->play("skid_long", true, 0.0f);
    else if ((!skids || wasAirborne) && skidPlaying)
        stopSfx(skidSound, skidSoundStopping);

    const bool brakes = (flags & 2) && (wheels[0].skidding || wheels[1].skidding) && controlMode == 1;
    const bool brakePlaying = isSfxActive(brakeSound, brakeSoundStopping);
    if (brakes && !brakePlaying)
        brakeSound = SoundManager::getInstance()->play("brake_long", true, 0.0f);
    else if ((!brakes || wasAirborne) && brakePlaying)
        stopSfx(brakeSound, brakeSoundStopping);

    if (isAirborne() && !noLandingSound)
        wasAirborne = true;
    if (wasAirborne && hasAWheelDown()) {
        wasAirborne = false;
        SoundManager::getInstance()->play("env_bike_impact_small", GetPosition(), false, true, 0.0f);
    }
    SoundManager *manager = SoundManager::getInstance();
    if (type == 292 && startBurnout && controlMode == 1) {
        burnoutSound = manager->play("env_bike_start_burn", GetPosition(), false, true, 0.0f);
        startBurnout = false;
    }
    if (manager->isSoundPlaying(burnoutSound))
        manager->setSourcePos(burnoutSound, GetPosition());
    else if (!startBurnout)
        manager->resetEmitterHandle(burnoutSound);
    if (gear > 1)
        _adjustEnginePitch(gear);
}

void Moto::step()
{
    if (!isEnabled())
        return;
    if (!shouldOverrideCharacterTurn() && !shouldOverrideCharacterLean()) {
        Character *driver = getDriver();
        if (driver && driver->unknown_884 && driver->hasState(0x100) && !driver->unknown_9c0)
            driver->lean(turnRight ? turnIntensity : -turnIntensity, driver->leanSpeed);
    }
    turnIntensity = 0.0f;
    if (getDriver() && getDriver()->isCurrentPlayer())
        UpdateCarTireTrails(1, 192);
    flags &= ~15u;
    previousVelocity = velocity;
    velocity = glitch::core::vector3df(body->GetLinearVelocity().x, body->GetLinearVelocity().y, velocity.Z);
    rotationZ = body->GetAngle() * glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);

    glitch::core::vector3df change = velocity;
    change -= previousVelocity;
    const float mass = GetMass();
    wheels[0].load = mass * 0.25f;
    wheels[1].load = mass * 0.25f;
    const float damping = mass * change.dotProduct(front) * 50.0f;
    const float weight = mass * 140.0f * 9.8f;
    const float frontLoad = (weight - damping) * 0.5f * (1.0f / 280.0f) / -9.8f + wheels[0].load;
    const float frontRange = GetSpringLengthUnderWheel() + GetSpringLengthOverWheel();
    const float frontShift = frontLoad * frontRange / mass / 3.0f;
    const float rearLoad = (weight + damping) * 0.5f * (1.0f / 280.0f) / -9.8f + wheels[1].load;
    const float rearRange = GetSpringLengthUnderWheel() + GetSpringLengthOverWheel();
    const float rearShift = rearLoad * rearRange / mass / 3.0f;
    wheels[0].suspension += frontShift * 50.0f;
    wheels[1].suspension += rearShift * 50.0f;
    wheels[0].suspension = glitch::core::clamp(static_cast<float>(wheels[0].suspension),
                                               -GetSpringLengthUnderWheel(), GetSpringLengthOverWheel());
    wheels[1].suspension = glitch::core::clamp(static_cast<float>(wheels[1].suspension),
                                               -GetSpringLengthUnderWheel(), GetSpringLengthOverWheel());

    glitch::core::vector3df forward = (wheels[0].wheelPosition + GetUp() * wheels[0].suspension)
        - (wheels[1].wheelPosition + GetUp() * wheels[1].suspension);
    glitch::core::vector3df side = forward;
    side.rotateXYBy(-90.0, glitch::core::vector3df(0.0f, 0.0f, 0.0f));
    forward.normalize();
    side.normalize();
    glitch::core::vector3df flatForward = wheels[0].wheelPosition;
    flatForward -= wheels[1].wheelPosition;
    glitch::core::vector3df flatSide = flatForward;
    flatSide.rotateXYBy(-90.0, glitch::core::vector3df(0.0f, 0.0f, 0.0f));
    flatForward.normalize();
    flatSide.normalize();
    glitch::core::vector3df normal = flatSide.crossProduct(flatForward);
    normal.normalize();
    pitchAngle = glitch::core::clamp(
        acosf(glitch::core::clamp(forward.dotProduct(flatForward), -1.0f, 1.0f)), -0.9f, 0.9f);
    if (forward.dotProduct(normal) < 0.0f)
        pitchAngle = -pitchAngle;

    if (!isDead()) {
        bodyNode->setPosition(
            glitch::core::vector3df(0.0f, 0.0f, (wheels[0].suspension + wheels[1].suspension) * 0.5f));
        bodyNode->setRotation(glitch::core::quaternion(-pitchAngle, 0.0f, 0.0f));
    } else {
        bodyNode->setPosition(glitch::core::vector3df(0.0f, 0.0f, 0.0f));
        bodyNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f));
    }
    wheels[0].node->setPosition(
        wheels[0].position + glitch::core::vector3df(0.0f, 0.0f, wheelSpacing + wheels[0].height));
    wheels[1].node->setPosition(
        wheels[1].position + glitch::core::vector3df(0.0f, 0.0f, wheelSpacing + wheels[1].height));

    // The shadow follows the heights of the ground below both wheels.
    glitch::core::vector3df ground = GetPosition();
    ground.Z = groundHeight + 3.0f;
    shadowNode->setPosition(ground);
    const glitch::core::vector3df frontGround(-wheels[0].wheelPosition.X, -wheels[0].wheelPosition.Y,
                                              -wheels[0].groundHeight);
    glitch::core::vector3df rearGround = wheels[1].wheelPosition;
    rearGround.Z = wheels[1].groundHeight;
    flatForward = frontGround + rearGround;
    flatSide = flatForward;
    flatSide.rotateXYBy(-90.0, glitch::core::vector3df(0.0f, 0.0f, 0.0f));
    flatForward.normalize();
    flatSide.normalize();
    normal = flatSide.crossProduct(flatForward);
    normal.normalize();
    glitch::core::matrix4 orientation;
    orientation[0] = flatSide.X;
    orientation[1] = flatSide.Y;
    orientation[2] = flatSide.Z;
    orientation[4] = flatForward.X;
    orientation[5] = flatForward.Y;
    orientation[6] = flatForward.Z;
    orientation[8] = normal.X;
    orientation[9] = normal.Y;
    orientation[10] = normal.Z;
    shadowNode->setRotation(glitch::core::quaternion(orientation));
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].groundHeight = 0.0f;
    if (sceneNode.px && collisionSource)
        collisionMesh.transform(bodyNode->getRelativeTransformation());
    accelerationAmount = 0.0f;
}

GameObjectType::Enum Moto::sType = GameObjectType::MOTO;
