// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/vehicles/Helicopter.cpp and from vehicles/Airplane.cpp.
#include "Helicopter.h"

// Retail calls this here and expands it in Helicopter::setTransparent.
namespace boost {
template <>
glitch::video::CMaterialRenderer *intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
}

// The assignment operator that Helicopter::Load expands. Its use also decides the operand order of the comparison
// with the empty string in the destructor.
template String &String::operator=(const String &other);
// The out-of-line copy keeps the original body here, which decides the block order where Helicopter::Load expands it.
template char *String::_Rep::grab(const GameAllocator<char> &allocator);

const Rtti *Helicopter::GetRtti() const { return &sRtti; }

Helicopter::Helicopter(bool unknown)
    : Vehicle(unknown), tiltRate(0.0f), unknown_820(0.0f), rotorNode(0), tailRotorNode(0), rotorPitch(0.0f),
      rotorRoll(0.0f), unknown_834(0.0f), engineState(ENGINE_OFF), rotorSpeed(0.0f), maxRotorSpeed(0.03f), unknown_8cc(0.0f)
{
    unknown_324 = false;
    wheelCount = 4;
    wheels = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Helicopter.cpp", 82, 2)
        VehicleWheel[4];
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].reset();
}

void Helicopter::loadExplosion()
{
    Vehicle::loadExplosion("./anim_heli_explode.bdae");
}

bool Helicopter::hasWheels() const { return false; }

void Helicopter::_processAccel(int) {}

void Helicopter::_processBrake(int) {}

void Helicopter::UpdateCarSounds() {}

Helicopter::~Helicopter() {}

Helicopter *Helicopter::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Helicopter(unknown);
}

Helicopter *Helicopter::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Helicopter data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

Helicopter *Helicopter::NewAndLoad(const Structs::Helicopter &data, bool unknown)
{
    Helicopter *helicopter = New(unknown);
    helicopter->Load(data);
    helicopter->WarmUp();
    return helicopter;
}

void Helicopter::WarmUp()
{
    object()->LevelObject::WarmUp();
    if (object()->hasNodePool())
        SceneNodeManager::getInstance()->manage(object()->getNodePoolID(), object(), 37);
}

// The wreck is turned by 30 degrees.
void Helicopter::postExplosion()
{
    Vehicle::postExplosion();
    unknown_8cc = 1.0f;
    body->SetTransform(body->GetPosition(), body->GetAngle() - 0.5235988f);
}

bool Helicopter::setupSceneNode(int type, glitch::scene::ISceneNode *root, int pool, void **parts)
{
    bool result = Vehicle::setupSceneNode(type, root, pool, parts);
    parts[24] = root->getSceneNodeFromUID("Helis_00-node").get();
    parts[27] = root->getSceneNodeFromUID("Helis_01-node").get();
    parts[31] = root->getSceneNodeFromUID("wheel_front_left-node").get();
    parts[32] = root->getSceneNodeFromUID("wheel_front_right-node").get();
    parts[33] = root->getSceneNodeFromUID("wheel_back_left-node").get();
    parts[34] = root->getSceneNodeFromUID("wheel_back_right-node").get();
    parts[30] = root->getSceneNodeFromUID("interior-node").get();
    parts[17] = root->getSceneNodeFromUID("car_body-node").get();
    parts[35] = root->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
    boost::intrusive_ptr<glitch::scene::ISceneNode> node = root->getSceneNodeFromUID("Helis_00-mesh");
    if (node.get())
        node.get()->setRenderingLayer(-2);
    node = root->getSceneNodeFromUID("Helis_01-mesh");
    if (node.get())
        node.get()->setRenderingLayer(-2);
    node = root->getSceneNodeFromUID("collision-mesh");
    parts[36] = node.get();
    if (node.get())
        node.get()->setVisible(false);
    return result;
}

void Helicopter::init()
{
    Vehicle::init();
    rotorPitch = 0.0f;
    rotorRoll = 0.0f;
    unknown_834 = 0.0f;
    engineState = ENGINE_OFF;
    unknown_820 = 0.0f;
    unknown_8cc = 0.0f;
}

void Helicopter::loadExtraNodeElements()
{
    rotorNode = sceneNode->getSceneNodeFromUID("Helis_00-node").get();
    tailRotorNode = sceneNode->getSceneNodeFromUID("Helis_01-node").get();
    wheels[0].node = sceneNode->getSceneNodeFromUID("wheel_front_left-node").get();
    wheels[1].node = sceneNode->getSceneNodeFromUID("wheel_front_right-node").get();
    wheels[2].node = sceneNode->getSceneNodeFromUID("wheel_back_left-node").get();
    wheels[3].node = sceneNode->getSceneNodeFromUID("wheel_back_right-node").get();
    unknown_154 = sceneNode->getSceneNodeFromUID("interior-node").get();
    bodyNode = sceneNode->getSceneNodeFromUID("car_body-node").get();
    unknown_150 = sceneNode->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
    toggleInterior(false);
}

void Helicopter::CreateWheels(Box2DUserInfo *)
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
        vector3df sum = wheels[0].offset;
        sum += wheels[1].offset;
        sum += wheels[2].offset;
        sum += wheels[3].offset;
        wheelCenter = sum / static_cast<float>(wheelCount);
    }
}

void Helicopter::ResetBodyPosition()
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

void Helicopter::tipRotorBlades(float pitch, float roll)
{
    rotorPitch = pitch;
    rotorRoll = roll;
}

bool Helicopter::isPointInB2Poly(const b2Vec2 *vertices, int count, const b2Vec2 &point)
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

void Helicopter::cleanupRotorCollision() {}

void Helicopter::spinWheels(float elapsed)
{
    SoundManager *sounds = SoundManager::createInstance();
    switch (engineState) {
    case ENGINE_STARTING:
        if (rotorSpeed <= 0.0f && !isTransparent) {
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
        rotorSpeed += elapsed * maxRotorSpeed / 1000.0f * 0.5f;
        if (rotorSpeed >= maxRotorSpeed && getDriver() && !rotorSoundDisabled) {
            if (!SoundManager::getInstance()->isSoundPlaying(loopEmitter))
                loopEmitter = sounds->play("helicopter_loop", 1, 0.0f);
            engineState = ENGINE_RUNNING;
            rotorSpeed = maxRotorSpeed;
        }
        break;
    case ENGINE_STOPPED:
        rotorSpeed += elapsed / 1000.0f * maxRotorSpeed * -0.5f;
        if (rotorSpeed <= 0.0f) {
            sounds->stop(loopEmitter, 0.0f);
            rotorSpeed = 0.0f;
            engineState = ENGINE_OFF;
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
        break;
    }
    // The body fades out and the blurred rotor fades in while the rotor speeds up.
    const float fade = rotorSpeed / 0.03f;
    if (!isTransparent) {
        GS3DStuff::SetAlpha(sceneNode.get(), "car_texture_alpha", 1.0f - fade);
        GS3DStuff::SetAlpha(sceneNode.get(), "shadows_alpha", fade);
    }

    distanceSQ += linearVelocity.getLengthSQ();
    accelerationSQ += linearVelocity.getLengthSQ() - previousVelocity.getLengthSQ();

    if (rotorSpeed > 0.0f) {
        if (tailRotorNode) {
            vector3df euler(0.0f, 0.0f, 0.0f);
            tailRotorNode->getRotation().toEulerDegree(euler);
            euler *= 0.017453292f;
            tailRotorNode->setRotation(
                glitch::core::quaternion(euler + vector3df(rotorSpeed * 1.5f * elapsed, 0.0f, 0.0f)));
        }
        rotorAngle += elapsed * rotorSpeed;
        if (rotorNode) {
            glitch::core::quaternion rotation;
            rotation.fromAngleAxis(-rotorAngle, vector3df(0.0f, 0.0f, 1.0f));
            rotorNode->setRotation(rotation);
        }
    }
}

void Helicopter::stepPhysic()
{
    sceneNode->getAbsoluteTransformation().rotateVect(transformedOffset, wheelCenter);
    vector3df position(body->GetPosition().x * 100.0f, body->GetPosition().y * 100.0f,
                       (wheels[0].position.Z + wheels[1].position.Z + wheels[2].position.Z + wheels[3].position.Z)
                               / static_cast<float>(wheelCount)
                           - transformedOffset.Z);
    float pitch;
    float roll;
    if (unknown_4f4) {
        // On the water: only the roll that the heights of the wheels give.
        vector3df right =
            (wheels[1].position + wheels[3].position) / 2.0f - (wheels[0].position + wheels[2].position) / 2.0f;
        right.normalize();
        vector3df flatRight(right);
        flatRight.Z = 0.0f;
        flatRight.normalize();
        roll = acosf(glitch::core::clamp(flatRight.dotProduct(right), -1.0f, 1.0f));
        if (vector3df(0.0f, 0.0f, 1.0f).dotProduct(right) < 0.0f)
            roll = -roll;
        pitch = 0.0f;
    } else {
        // In the air: tilt towards the stick, relative to the heading.
        const float tilt = rotorRoll * (35.0f * 0.017453292f);
        vector3df front = GetFront();
        front.Z = 0.0f;
        front.normalize();
        float heading = acos(glitch::core::clamp(vector3df(0.0f, 1.0f, 0.0f).dotProduct(front), -1.0f, 1.0f));
        if (vector3df(1.0f, 0.0f, 0.0f).dotProduct(front) < 0.0f)
            heading = -heading;
        const float direction = heading - rotorPitch + 1.5707964f;
        pitch = sinf(direction) * tilt;
        roll = cosf(direction) * tilt;
    }
    const float rollStep = (roll - rotationY) / 0.75f;
    const float pitchStep = (pitch - rotationX) / 0.75f;
    rotationY = tiltRate * rollStep + rotationY;
    rotationX = tiltRate * pitchStep + rotationX;
    glitch::core::quaternion tiltRotation(rotationX, rotationY, 0.0f);
    glitch::core::quaternion yawRotation;
    rotationZ = body->GetAngle() * 57.295776f;
    _setYaw(rotationZ * 0.017453292f);
    yawRotation.setYaw(rotationZ * 0.017453292f);
    if (unknown_8cc == 0.0f) {
        sceneNode->setRotation(tiltRotation * yawRotation);
        sceneNode->setPosition(position);
        sceneNode->updateAbsolutePosition(false);
    }
    if (driverCount > 0 && drivers[0] == Player::s_player)
        Player::s_player->addDistanceTravelled(position.getDistanceFrom(previousPosition), 2);
    previousPosition = position;
    body->SetTransformZ(GetPosition().Z / 100.0f, &sceneNode->getAbsoluteTransformation().getUp().X);
}

// One physics step, after Boat::step of gangstar-mv-decomp. The normal of the wheel plane is computed but not
// used, as in retail.
void Helicopter::step()
{
    if (!object()->isEnabled())
        return;
    soundFlags &= ~15u;
    previousVelocity = linearVelocity;
    linearVelocity = vector3df(body->GetLinearVelocity().x, body->GetLinearVelocity().y, linearVelocity.Z);
    rotationZ = body->GetAngle() * 57.295776f;
    _setYaw(rotationZ * 0.017453292f);

    vector3df side = wheels[1].position;
    side -= wheels[3].position;
    vector3df front = wheels[1].position;
    front -= wheels[0].position;
    side.normalize();
    front.normalize();
    vector3df up = front.crossProduct(side);
    up.normalize();

    const vector3df position = GetPosition();
    vector3df ground = position;
    ground.Z = groundHeight + 3.0f;
    shadowNode->setPosition(ground);
    const vector3df normal = physicAttributes->ground->normal;
    glitch::core::quaternion yaw;
    glitch::core::quaternion tilt;
    if (normal.dotProduct(vector3df(0.0f, 0.0f, 1.0f)) <= -1.0f)
        tilt.fromAngleAxis(-3.1415927f, vector3df(0.0f, 0.0f, 1.0f));
    else
        tilt.rotationFromTo(vector3df(0.0f, 0.0f, 1.0f), physicAttributes->ground->normal);
    yaw.setYaw(rotationZ * 0.017453292f);
    shadowNode->setRotation(tilt * yaw);

    for (int i = 0; i < wheelCount; ++i)
        wheels[i].unknown_24.X = 0.0f;
    if (sceneNode.get() && collisionNode)
        collisionMesh.transform(sceneNode.get()->getAbsoluteTransformation());
    unknown_510 = 0.0f;
    rotorPitch = 0.0f;
    rotorRoll = 0.0f;
    unknown_524 = 0.0f;
    unknown_52c = 0.0f;
}

void Helicopter::_applyStopCondition()
{
    bool moving = hasMovingWheel();
    if (!(unknown_0fc & 1) && speed <= 0.05f && unknown_54e && !moving)
        Stop();
}

void Helicopter::Stop()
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
    unknown_7e0 = false;
}

void Helicopter::playDriveSfx(unsigned int) {}

void Helicopter::respondToCollision(const vector3df &normal, float force)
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

int Helicopter::getProperty(int property) const
{
    return Vehicle::getProperty(property);
}

void Helicopter::stopDriving()
{
    Stop();
    Vehicle::stopDriving();
    SoundManager *sounds = SoundManager::createInstance();
    if (unknown_7e0) {
        if (sounds->isSoundPlaying(loopEmitter))
            sounds->setSourcePos(loopEmitter, GetPosition());
        else
            sounds->playAt("helicopter_loop", GetPosition(), 0, 1, 0.0f);
        return;
    }
    unknown_094 = 0.0f;
    unknown_090 = 0.0f;
    sounds->stop(loopEmitter, 0.0f);
    if (engineState != ENGINE_OFF) {
        if (sounds->isSoundPlaying(startEmitter)) {
            sounds->stop(startEmitter, 0.5f);
            if (!sounds->isSoundPlaying(stopEmitter))
                stopEmitter = sounds->playAt("helicopter_stop", GetPosition(), 0, 0, 0.5f);
        } else if (!sounds->isSoundPlaying(stopEmitter)) {
            const vector3df playerPosition = Player::s_player->GetPosition();
            const vector3df position = GetPosition();
            stopEmitter = sounds->playAt("helicopter_stop", GetPosition(), 0, 1, 0.0f);
        }
    }
    engineState = ENGINE_STOPPED;
}

const char *Helicopter::getImpactSound(float, int material, Vehicle *) const
{
    if (material == 10 || material == 13)
        return waterImpactSound.c_str();
    return impactSound.c_str();
}

bool Helicopter::isAlive() const
{
    return object()->LevelObject::isAlive() && !unknown_791 && !unknown_374
        && (!unknown_4f4 || engineState != ENGINE_OFF);
}

bool Helicopter::grabSceneNode(int parameterCount, void ***, bool unknown)
{
    void **parts;
    bool result = Vehicle::grabSceneNode(parameterCount ? parameterCount : 37, &parts, unknown);
    wheels[0].node = static_cast<glitch::scene::ISceneNode *>(parts[31]);
    wheels[1].node = static_cast<glitch::scene::ISceneNode *>(parts[32]);
    wheels[2].node = static_cast<glitch::scene::ISceneNode *>(parts[33]);
    wheels[3].node = static_cast<glitch::scene::ISceneNode *>(parts[34]);
    rotorNode = static_cast<glitch::scene::ISceneNode *>(parts[24]);
    tailRotorNode = static_cast<glitch::scene::ISceneNode *>(parts[27]);
    const glitch::core::aabbox3d &box = wheels[0].node->getBoundingBox();
    unknown_488 = (box.MaxEdge.Y - box.MinEdge.Y) * 0.5f;
    GS3DStuff::SetAlpha(sceneNode.get(), "shadows_alpha", 0.0f);
    unknown_154 = parts[30];
    unknown_150 = parts[35];
    collisionNode = static_cast<glitch::scene::ISceneNode *>(parts[36]);
    if (collisionNode)
        collisionMesh.setMesh(collisionNode->getMesh());
    enableSkinning(false);
    enableBackfaceCulling(true);
    toggleInterior(false);
    if (flags & 1) {
        CreateBody();
        // The rotor is a sensor.
        b2FixtureDef definition;
        b2CircleShape shape;
        definition.isSensor = true;
        const glitch::core::aabbox3d &rotorBox = rotorNode->getBoundingBox();
        rotorRadius = rotorBox.MaxEdge.X;
        shape.radius = rotorBox.MaxEdge.X / 100.0f;
        shape.position = b2Vec2(0.0f, rotorNode->getPosition().Y / 100.0f);
        definition.shape = &shape;
        body->CreateFixture(&definition);
    }
    return result;
}

void Helicopter::Load(const Structs::Helicopter &data)
{
    Vehicle::Load(data);
    impactSound = data.impactSound;
    waterImpactSound = data.waterImpactSound;
}

GameObjectType::Enum Helicopter::sType = GameObjectType::HELICOPTER;
