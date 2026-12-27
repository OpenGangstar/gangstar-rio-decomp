// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define AIRPLANE_DEFINE_DESTRUCTOR
#include "Airplane.h"

// Retail calls these here and expands them in Airplane::setTransparent.
namespace boost {
template <> glitch::video::CMaterial *intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template <> glitch::video::CMaterialRenderer *intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
}

const Rtti *Airplane::GetRtti() const { return &sRtti; }

void Airplane::loadExplosion()
{
    Vehicle::loadExplosion("./anim_heli_explode.bdae");
}

bool Airplane::hasWheels() const { return false; }

Airplane::Airplane(bool unknown)
    : Vehicle(unknown), unknown_81c(0.0f), unknown_820(0.0f), unknown_824(0.0f), unknown_828(0.0f), engineState(0),
      propellerSpeed(0.0f), unknown_958(true), propellerNode(0), unknown_960(false), unknown_962(false)
{
}

Airplane *Airplane::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Airplane(unknown);
}

Airplane *Airplane::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Airplane data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

Airplane *Airplane::NewAndLoad(const Structs::Airplane &data, bool unknown)
{
    Airplane *airplane = New(unknown);
    airplane->Load(data);
    airplane->WarmUp();
    return airplane;
}

void Airplane::WarmUp()
{
    object()->LevelObject::WarmUp();
    if (object()->hasNodePool())
        SceneNodeManager::getInstance()->manage(object()->getNodePoolID(), object(), 32);
}

void Airplane::init()
{
    Vehicle::init();
    unknown_820 = 0.0f;
    unknown_960 = false;
}

void Airplane::Load(const Structs::Airplane &data)
{
    Vehicle::Load(data);
    unknown_962 = data.unknown_114;
    wheelCount = 4;
    wheels = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Airplane.cpp", 210, 2)
        VehicleWheel[4];
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].reset();
    unknown_82c = data.unknown_17c * 0.27777779f;
    unknown_834 = data.unknown_16c * 0.017453292f;
    unknown_830 = data.unknown_170 * 0.017453292f;
    hasWaterSound = data.unknown_168;
    impactSound = data.impactSound;
    waterImpactSound = data.waterImpactSound;
}

bool Airplane::setupSceneNode(int pool, glitch::scene::ISceneNode *node, int index, void **parts)
{
    bool result = Vehicle::setupSceneNode(pool, node, index, parts);
    if (!unknown_962) {
        parts[25] = node->getSceneNodeFromUID("wheel_front_left-node").get();
        parts[26] = node->getSceneNodeFromUID("wheel_front_right-node").get();
        parts[27] = node->getSceneNodeFromUID("wheel_back_left-node").get();
        parts[28] = node->getSceneNodeFromUID("wheel_back_right-node").get();
    } else {
        parts[25] = node->getSceneNodeFromUID("wheel_front_left-node").get();
        parts[26] = node->getSceneNodeFromUID("wheel_front_left-node").get();
        parts[27] = node->getSceneNodeFromUID("wheel_back_left-node").get();
        parts[28] = node->getSceneNodeFromUID("wheel_back_right-node").get();
    }
    parts[24] = node->getSceneNodeFromUID("interior-node").get();
    parts[17] = node->getSceneNodeFromUID("car_body-node").get();
    parts[29] = node->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
    parts[31] = node->getSceneNodeFromUID("Helis_00-node").get();
    boost::intrusive_ptr<glitch::scene::ISceneNode> collision = node->getSceneNodeFromUID("collision-mesh");
    parts[30] = collision.get();
    if (collision.get())
        collision.get()->setVisible(false);
    return result;
}

void Airplane::loadExtraNodeElements()
{
    if (!unknown_962) {
        wheels[0].node = sceneNode->getSceneNodeFromUID("wheel_front_left-node").get();
        wheels[1].node = sceneNode->getSceneNodeFromUID("wheel_front_right-node").get();
        wheels[2].node = sceneNode->getSceneNodeFromUID("wheel_back_left-node").get();
        wheels[3].node = sceneNode->getSceneNodeFromUID("wheel_back_right-node").get();
    } else {
        wheels[0].node = sceneNode->getSceneNodeFromUID("wheel_front_left-node").get();
        wheels[1].node = sceneNode->getSceneNodeFromUID("wheel_front_left-node").get();
        wheels[2].node = sceneNode->getSceneNodeFromUID("wheel_back_left-node").get();
        wheels[3].node = sceneNode->getSceneNodeFromUID("wheel_back_right-node").get();
    }
    unknown_154 = sceneNode->getSceneNodeFromUID("interior-node").get();
    bodyNode = sceneNode->getSceneNodeFromUID("car_body-node").get();
    unknown_150 = sceneNode->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
    toggleInterior(false);
}

void Airplane::CreateWheels(Box2DUserInfo *)
{
    if (wheels[1].node) {
        wheels[0].offset = vector3df(wheels[0].node->getPosition());
        wheels[0].offset.Z = 0.0f;
        wheels[1].offset = vector3df(wheels[1].node->getPosition());
        wheels[1].offset.Z = 0.0f;
        wheels[2].offset = vector3df(wheels[2].node->getPosition());
        wheels[2].offset.Z = 0.0f;
        wheels[3].offset = vector3df(wheels[3].node->getPosition());
        wheels[3].offset.Z = 0.0f;
        wheelCenter = (wheels[0].offset + wheels[1].offset + wheels[2].offset + wheels[3].offset)
            / static_cast<float>(wheelCount);
    }
}

void Airplane::ResetBodyPosition()
{
    if (!object()->isEnabled())
        return;
    vector3df rotation(0.0f, 0.0f, 0.0f);
    GetRotation().toEulerDegree(rotation);
    body->SetTransformZ(GetPosition().Z / 100.0f, &sceneNode->getAbsoluteTransformation().getUp().X);
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), rotation.Z * 0.017453292f);
    resetPreviousPos();
    const float height = GetPosition().Z;
    vector3df sum(0.0f, 0.0f, 0.0f);
    for (int i = 0; i < wheelCount; ++i) {
        VehicleWheel &wheel = wheels[i];
        wheel.offset = vector3df(wheel.node->getPosition());
        wheel.offset.Z = 0.0f;
        wheel.position.Z = height;
        sum += wheel.offset;
    }
    wheelCenter = sum / static_cast<float>(wheelCount);
    unknown_6d4 = 1000.0f;
}

void Airplane::respondToCollision(const vector3df &normal, float force)
{
    const vector3df front = GetFront();
    const float forward = (normal / force).dotProduct(front);
    wheels[0].speed += glitch::core::clamp(-forward * force * 15.0f, 0.0f, 700.0f);
    wheels[1].speed += glitch::core::clamp(-forward * force * 15.0f, 0.0f, 700.0f);
    wheels[2].speed += glitch::core::clamp(force * forward * 15.0f, 0.0f, 700.0f);
    wheels[3].speed += glitch::core::clamp(force * forward * 15.0f, 0.0f, 700.0f);
    wheels[0].onGround = false;
    wheels[1].onGround = false;
    wheels[2].onGround = false;
    wheels[3].onGround = false;
}

void Airplane::tilt(float, float) {}

void Airplane::_applyStopCondition()
{
    bool moving = hasMovingWheel();
    if (!(unknown_0fc & 1) && speed <= 0.05f && unknown_54e && !moving)
        Stop();
}

void Airplane::Stop()
{
    if (!object()->isEnabled())
        return;
    object()->LevelObject::Stop();
    linearVelocity = vector3df(0.0f, 0.0f, 0.0f);
    soundFlags &= ~7;
    body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
    _adjustEnginePitch(0);
    wheels[0].speed = 0.0f;
    wheels[1].speed = 0.0f;
    wheels[2].speed = 0.0f;
    wheels[3].speed = 0.0f;
}

void Airplane::playDriveSfx(unsigned int gear)
{
    if (!(soundFlags & 16))
        return;
    if (gear > 1)
        _adjustEnginePitch(gear);
}

void Airplane::step()
{
    if (!object()->isEnabled())
        return;
    soundFlags &= ~15;
    previousVelocity = linearVelocity;
    _updateWaterSound();
    linearVelocity = vector3df(body->GetLinearVelocity().x, body->GetLinearVelocity().y, linearVelocity.Z);
    yawDegrees = body->GetAngle() * 57.295776f;
    _setYaw(yawDegrees * 0.017453292f);
    vector3df side(wheels[1].position);
    side -= wheels[3].position;
    vector3df front(wheels[1].position);
    front -= wheels[0].position;
    side.normalize();
    front.normalize();
    front.crossProduct(side).normalize();
    const vector3df position = GetPosition();
    vector3df shadowPosition(position);
    shadowPosition.Z = groundHeight + 3.0f;
    shadowNode->setPosition(shadowPosition);
    const vector3df up(0.0f, 0.0f, 1.0f);
    const float upward = vector3df(physicAttributes->ground->normal).dotProduct(up);
    glitch::core::quaternion yaw;
    glitch::core::quaternion slope;
    if (upward <= -1.0f)
        slope.fromAngleAxis(-3.1415927f, vector3df(0.0f, 0.0f, 1.0f));
    else
        slope.rotationFromTo(vector3df(0.0f, 0.0f, 1.0f), physicAttributes->ground->normal);
    yaw.fromAngleAxis(yawDegrees * 0.017453292f, vector3df(0.0f, 0.0f, 1.0f));
    shadowNode->setRotation(slope * yaw);
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].unknown_24.X = 0.0f;
    if (sceneNode.get() && collisionNode)
        collisionMesh.transform(sceneNode.get()->getAbsoluteTransformation());
    unknown_510 = 0.0f;
    unknown_524 = 0.0f;
    unknown_52c = 0.0f;
}

// Plays the water loop while the player taxies on water.
void Airplane::_updateWaterSound()
{
    SoundManager *sounds = SoundManager::createInstance();
    const bool onWater = physicAttributes->ground->IsCurrentMaterialID(6);
    const float height = GetPosition().Z;
    if (hasWaterSound && speed > 2.0f && isDrivenByPlayer() && onWater && height < 0.0f) {
        const float excess = speed - 2.0f;
        float volume = excess * 0.0625f;
        if (volume > 1.0f)
            volume = 1.0f;
        else if (volume < 0.0f)
            volume = 0.0f;
        float pitch;
        if (volume == 1.0f)
            pitch = 1.1f;
        else if (volume < 0.5f)
            pitch = 0.7f + excess * 0.3f * 0.125f;
        else
            pitch = 1.0f + (excess - 8.0f) * (1.1f - 1.0f) * 0.125f;
        if (!sounds->isSoundPlaying(waterEmitter) && !sounds->IsSoundPaused(waterEmitter))
            waterEmitter = sounds->play("boat_water_loop", 1, 0.0f);
        sounds->setVolume(waterEmitter, sounds->getSfxVolume() * volume);
        sounds->setPitch(waterEmitter, pitch);
    } else {
        sounds->stop(waterEmitter, 0.0f);
    }
}

// The propeller fades in while the engine starts and out while it stops.
void Airplane::spinWheels(float time)
{
    // The scope of these variables ends before the wheels, which reuse their stack slots.
    {
        SoundManager *sounds = SoundManager::createInstance();
        switch (engineState) {
        case 1:
            if (propellerSpeed <= 0.0f && !isTransparent) {
                boost::intrusive_ptr<glitch::video::CMaterial> material =
                    reinterpret_cast<glitch::collada::CRootSceneNode *>(sceneNode.get())
                        ->getMaterial("car_texture_alpha", GetVideoDriver());
                if (material.get()) {
                    unsigned char id = material->renderer->getTechniqueID("BodyFade");
                    if (id != 255) {
                        if (!gPhonePerf->unknown_109)
                            id += 6;
                        material->technique = id;
                    }
                }
            }
            propellerSpeed += time * 0.03f / 1000.0f * 0.5f;
            if (propellerSpeed >= 0.03f && getDriver() && !unknown_6d0) {
                propellerSpeed = 0.03f;
                engineState = 2;
            }
            break;
        case 3:
            propellerSpeed += time / 1000.0f * 0.03f * -0.5f;
            if (propellerSpeed <= 0.0f) {
                sounds->stop(emitter_868, 4.0f);
                sounds->stop(emitter_890, 4.0f);
                propellerSpeed = 0.0f;
                engineState = 0;
                if (!isTransparent) {
                    boost::intrusive_ptr<glitch::video::CMaterial> material =
                        reinterpret_cast<glitch::collada::CRootSceneNode *>(sceneNode.get())
                            ->getMaterial("car_texture_alpha", GetVideoDriver());
                    if (material.get()) {
                        unsigned char id = material->renderer->getTechniqueID("Body");
                        if (id != 255) {
                            if (!gPhonePerf->unknown_109)
                                id += 6;
                            material->technique = id;
                        }
                    }
                }
            }
        }
        const float alpha = propellerSpeed / 0.03f;
        if (!isTransparent) {
            GS3DStuff::SetAlpha(sceneNode.get(), "car_texture_alpha", 1.0f - alpha);
            GS3DStuff::SetAlpha(sceneNode.get(), "shadows_alpha", alpha);
        }
        vector3df euler(0.0f, 0.0f, 0.0f);
        if (vehicleType != 286) {
            propellerNode->getRotation().toEulerDegree(euler);
            euler *= 0.017453292f;
            propellerNode->setRotation(glitch::core::quaternion(euler + vector3df(0.0f, time * propellerSpeed, 0.0f)));
        }
    }
    distanceSQ += linearVelocity.getLengthSQ();
    accelerationSQ += linearVelocity.getLengthSQ() - previousVelocity.getLengthSQ();
    const float rate = time * 0.001f / (unknown_488 * 0.01f);
    if (wheels[2].onGround || wheels[3].onGround) {
        vector3df left(0.0f, 0.0f, 0.0f);
        vector3df right(0.0f, 0.0f, 0.0f);
        wheels[2].node->getRotation().toEulerDegree(left);
        left *= 0.017453292f;
        wheels[3].node->getRotation().toEulerDegree(right);
        right *= 0.017453292f;
        wheels[2].node->setRotation(glitch::core::quaternion(left
            + vector3df((driveState != 3 ? 1.0f : -1.0f)
                    * body->GetLinearVelocityFromWorldPoint(
                              b2Vec2(wheels[2].position.X / 100.0f, wheels[2].position.Y / 100.0f)).Length()
                    * rate,
                0.0f, 0.0f)));
        wheels[3].node->setRotation(glitch::core::quaternion(right
            + vector3df((driveState != 3 ? 1.0f : -1.0f)
                    * body->GetLinearVelocityFromWorldPoint(
                              b2Vec2(wheels[3].position.X / 100.0f, wheels[3].position.Y / 100.0f)).Length()
                    * rate,
                0.0f, 0.0f)));
    }
    if (wheels[0].onGround || wheels[1].onGround) {
        spinAngle += (driveState != 3 ? -1.0f : 1.0f)
            * body->GetLinearVelocityFromWorldPoint(
                      b2Vec2((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
                          (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f)).Length()
            * rate;
        glitch::core::quaternion steering;
        glitch::core::quaternion spin;
        steering.setAngleAxis(steeringAngle, vector3df(0.0f, 0.0f, 1.0f));
        spin.setAngleAxis(-spinAngle, vector3df(1.0f, 0.0f, 0.0f));
        if (linearVelocity.getLengthSQ() > 0.0f || Player::s_player == getDriver()) {
            wheels[0].node->setRotation(steering * spin);
            wheels[1].node->setRotation(steering * spin);
        } else {
            wheels[0].node->setRotation(spin);
            wheels[1].node->setRotation(spin);
        }
    }
}

int Airplane::getProperty(int property) const
{
    return Vehicle::getProperty(property);
}

const char *Airplane::getImpactSound(float, int material, Vehicle *) const
{
    if (material == 10 || material == 13)
        return waterImpactSound.c_str();
    return impactSound.c_str();
}

bool Airplane::isAlive() const
{
    return object()->LevelObject::isAlive() && !unknown_791 && !unknown_374 && (!unknown_4f4 || speed > 0.5f);
}

bool Airplane::isPointInB2Poly(const b2Vec2 *vertices, int count, const b2Vec2 &point)
{
    b2Vec2 first = vertices[0];
    b2Vec2 second = vertices[1];
    b2Vec2 third = vertices[2];
    for (int i = 0; i < count; ++i) {
        float pointSide =
            point.y - first.y - (point.x - first.x) * (second.y - first.y) / (second.x - first.x);
        if (pointSide == 0.0f)
            continue;
        float vertexSide =
            third.y - first.y - (third.x - first.x) * (second.y - first.y) / (second.x - first.x);
        if (vertexSide < 0.0f && pointSide > 0.0f)
            return false;
        if (vertexSide > 0.0f && pointSide < 0.0f)
            return false;
    }
    return true;
}

void Airplane::startDriving()
{
    engineState = 1;
    if ((StoryManager::getInstance()->flags & 1) && !s_airplaneTutorial
        && !ScriptManager::getInstance()->isInCinematic() && Player::s_player == getDriver()) {
        s_airplaneTutorial = true;
        if (MenuMgr::getInstance()->inGameText) {
            if (Application::s_application->getPowerAConnected())
                MenuMgr::getInstance()->inGameText->showTutorial(12558, 12918, 0);
            else if (isFlagPowerAOnAirplane)
                ;
            else if (glf::App::GetInstance()->isXperia())
                MenuMgr::getInstance()->inGameText->showTutorial(12558, 12890, 0);
            else
                MenuMgr::getInstance()->inGameText->showTutorial(12558, 12559, 0);
            isFlagPowerAOnAirplane = false;
        }
    }
    Vehicle::startDriving();
}

void Airplane::stopDriving()
{
    unknown_094 = 0.0f;
    unknown_090 = 0.0f;
    SoundManager *sounds = SoundManager::createInstance();
    sounds->stop(emitter_868, 4.0f);
    sounds->stop(emitter_890, 4.0f);
    sounds->stop(emitter_840, 4.0f);
    sounds->stop(emitter_8b8, 4.0f);
    sounds->stop(emitter_8e0, 4.0f);
    sounds->stop(emitter_908, 4.0f);
    sounds->stop(waterEmitter, 4.0f);
    engineState = 3;
    Vehicle::stopDriving();
}

void Airplane::_cleanupSounds(bool unknown)
{
    Vehicle::_cleanupSounds(unknown);
    SoundManager *sounds = SoundManager::createInstance();
    sounds->stop(emitter_840, 4.0f);
    sounds->stop(emitter_868, 4.0f);
    sounds->stop(emitter_890, 4.0f);
    sounds->stop(emitter_8b8, 4.0f);
    sounds->stop(emitter_8e0, 4.0f);
    sounds->stop(emitter_908, 4.0f);
    sounds->stop(waterEmitter, 4.0f);
    sounds->resetEmitterHandle(emitter_840);
    sounds->resetEmitterHandle(emitter_868);
    sounds->resetEmitterHandle(emitter_890);
    sounds->resetEmitterHandle(emitter_8b8);
    sounds->resetEmitterHandle(emitter_8e0);
    sounds->resetEmitterHandle(emitter_908);
    sounds->resetEmitterHandle(waterEmitter);
}

bool Airplane::grabSceneNode(int parameterCount, void ***, bool unknown)
{
    if (!parameterCount)
        parameterCount = 32;
    void **parts;
    bool result = Vehicle::grabSceneNode(parameterCount, &parts, unknown);
    wheels[0].node = static_cast<glitch::scene::ISceneNode *>(parts[25]);
    wheels[1].node = static_cast<glitch::scene::ISceneNode *>(parts[26]);
    wheels[2].node = static_cast<glitch::scene::ISceneNode *>(parts[27]);
    wheels[3].node = static_cast<glitch::scene::ISceneNode *>(parts[28]);
    unknown_154 = parts[24];
    unknown_150 = parts[29];
    const glitch::core::aabbox3d &box = wheels[0].node->getBoundingBox();
    unknown_488 = (box.MaxEdge.Y - box.MinEdge.Y) * 0.5f;
    collisionNode = static_cast<glitch::scene::ISceneNode *>(parts[30]);
    if (collisionNode)
        collisionMesh.setMesh(collisionNode->getMesh());
    propellerNode = static_cast<glitch::scene::ISceneNode *>(parts[31]);
    GS3DStuff::SetAlpha(sceneNode.get(), "shadows_alpha", 0.0f);
    enableSkinning(false);
    enableBackfaceCulling(true);
    toggleInterior(false);
    if (flags & 1)
        CreateBody();
    return result;
}
