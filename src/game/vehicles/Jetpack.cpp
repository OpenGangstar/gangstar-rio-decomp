// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define JETPACK_DEFINE_DESTRUCTOR
#include "Jetpack.h"

const Rtti *Jetpack::GetRtti() const { return &sRtti; }

void Jetpack::loadExplosion()
{
    Vehicle::loadExplosion("./anim_heli_explode.bdae");
}

vector3df Jetpack::Get2DFront() const { return front; }
bool Jetpack::hasWheels() const { return false; }
void Jetpack::_processAccel(int) {}
void Jetpack::_processBrake(int) {}
void Jetpack::UpdateCarSounds() {}
void Jetpack::removeGlow() { setGlowAnim(false); }
float Jetpack::getSpeed() const { return speed; }
float Jetpack::getMaxSpeed() const { return maxSpeed; }

Jetpack *Jetpack::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Jetpack(unknown);
}

Jetpack::Jetpack(bool unknown)
    : Vehicle(unknown), unknown_81c(0.0f), flightMode(0), masterVolume(1.0f), unknown_870(false), unknown_874(-1),
      unknown_878(-1), unknown_87c(-1), moveAngle(0.0f), moveStrength(0.0f), boostAmount(0.0f), tiltDegrees(0.0f),
      unknown_890(0.0f), rotation(0.0f, 0.0f, 0.0f, 1.0f), unknown_8a4(0.0f), front(0.0f, 0.0f, 0.0f),
      unknown_8e4(false), unknown_8e5(false)
{
    unknown_324 = false;
    wheelCount = 1;
    wheels = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/Vehicle/Jetpack.cpp", 132, 2)
        VehicleWheel[wheelCount];
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].reset();
    resizeToFour(emitters);
    resizeToFour(volumes);
    resizeToTwo(unknown_8d8);
    resizeToTwo(boostNodes);
    resizeToTwo(idleNodes);
    resizeToTwo(smokeNodes);
}

Jetpack *Jetpack::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Jetpack data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

Jetpack *Jetpack::NewAndLoad(const Structs::Jetpack &data, bool unknown)
{
    Jetpack *jetpack = New(unknown);
    jetpack->Load(data);
    jetpack->WarmUp();
    return jetpack;
}

void Jetpack::WarmUp()
{
    object()->LevelObject::WarmUp();
    if (object()->hasNodePool())
        SceneNodeManager::getInstance()->manage(object()->getNodePoolID(), object(), 27);
}

bool Jetpack::setupSceneNode(int pool, glitch::scene::ISceneNode *node, int index, void **parts)
{
    bool result = Vehicle::setupSceneNode(pool, node, index, parts);
    parts[24] = node->getSceneNodeFromUID("wheel-node").get();
    parts[25] = node->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
    parts[17] = node;
    boost::intrusive_ptr<glitch::scene::ISceneNode> collision = node->getSceneNodeFromUID("collision-mesh");
    parts[26] = collision.get();
    if (collision.get())
        collision.get()->setVisible(false);
    return result;
}

void Jetpack::dropSceneNode()
{
    Vehicle::dropSceneNode();
    unknown_8d8[0] = 0;
    unknown_8d8[1] = 0;
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    manager->drop(gFireJetpackBoostPoolId, boostNodes[0]);
    manager->drop(gFireJetpackIdlePoolId, idleNodes[0]);
    manager->drop(gFireJetpackSmokePoolId, smokeNodes[0]);
    boostNodes[0] = 0;
    idleNodes[0] = 0;
    smokeNodes[0] = 0;
    manager->drop(gFireJetpackBoostPoolId, boostNodes[1]);
    manager->drop(gFireJetpackIdlePoolId, idleNodes[1]);
    manager->drop(gFireJetpackSmokePoolId, smokeNodes[1]);
    boostNodes[1] = 0;
    idleNodes[1] = 0;
    smokeNodes[1] = 0;
    reactorLights.SetScene(0);
}

void Jetpack::clean()
{
    Vehicle::clean();
    SoundManager *sounds = SoundManager::createInstance();
    for (std::vector<vox::EmitterHandle>::iterator it = emitters.begin(); it != emitters.end(); ++it)
        sounds->resetEmitterHandle(*it);
}

void Jetpack::Load(const Structs::Jetpack &data)
{
    Vehicle::Load(data);
    impactSound = data.impactSound;
}

void Jetpack::SetRotation(const glitch::core::quaternion &value)
{
    Vehicle::SetRotation(value);
    rotation = value;
}

void Jetpack::loadExtraNodeElements() {}

// The only wheel sits at the main node.
void Jetpack::CreateWheels(Box2DUserInfo *)
{
    VehicleWheel &wheel = wheels[0];
    if (!wheel.node)
        return;
    wheel.offset = vector3df(wheel.node->getPosition());
    wheels[0].offset.Z = 0.0f;
    vector3df center(wheels[0].offset);
    center /= wheelCount;
    wheelCenter = center;
}

void Jetpack::move(float angle, float strength)
{
    moveAngle = angle;
    moveStrength = strength;
}

void Jetpack::boost(float amount)
{
    boostAmount = amount;
    if (getDriver())
        accelerate(amount);
}

void Jetpack::setGlowAnim(bool pickup)
{
    AnimatedNode *node = glowNode;
    if (!node)
        return;
    if (pickup) {
        node->setLoop(true);
        node->play("pickup");
    } else {
        node->setLoop(false);
        node->play("idle");
    }
}

void Jetpack::setBoostAnim(bool enabled)
{
    for (std::vector<glitch::scene::ISceneNode *>::iterator it = boostNodes.begin(); it != boostNodes.end();) {
        (*it)->setVisible(true);
        glitch::scene::ITimelineController *timeline =
            (*it)->getAnimators().front()->getTimelineController().get();
        ++it;
        if (!timeline)
            continue;
        if (enabled) {
            timeline->setTime((timeline->start + timeline->end) * 0.5f);
            timeline->setSpeed(1.0f);
            timeline->setLoop(true);
        } else {
            timeline->setTime(timeline->start);
            timeline->setSpeed(0.0f);
            timeline->setLoop(false);
        }
    }
}

void Jetpack::setIdleAnim(bool enabled)
{
    for (std::vector<glitch::scene::ISceneNode *>::iterator it = idleNodes.begin(); it != idleNodes.end();) {
        (*it)->setVisible(true);
        glitch::scene::ITimelineController *timeline =
            (*it)->getAnimators().front()->getTimelineController().get();
        ++it;
        if (!timeline)
            continue;
        if (enabled) {
            timeline->setTime(timeline->start);
            timeline->setSpeed(1.0f);
            timeline->setLoop(true);
        } else {
            timeline->setTime(timeline->end);
            timeline->setSpeed(0.0f);
            timeline->setLoop(false);
        }
    }
}

void Jetpack::setSmokeAnim(bool enabled)
{
    for (std::vector<glitch::scene::ISceneNode *>::iterator it = smokeNodes.begin(); it != smokeNodes.end();) {
        (*it)->setVisible(true);
        glitch::scene::ITimelineController *timeline =
            (*it)->getAnimators().front()->getTimelineController().get();
        ++it;
        if (!timeline)
            continue;
        if (enabled) {
            timeline->setTime(timeline->start);
            timeline->setSpeed(1.0f);
            timeline->setLoop(true);
        } else {
            timeline->setTime(timeline->end);
            timeline->setSpeed(0.0f);
            timeline->setLoop(false);
        }
    }
}

void Jetpack::startDriving()
{
    if (flightMode == 3)
        return;
    Vehicle::startDriving();
    setSmokeAnim(true);
    togglePickupMode(false);
    SoundManager *sounds = SoundManager::getInstance();
    vector3df position = GetPosition();
    emitters[0] = sounds->playAt("sfx_jetpack", position, 1, 1, 0.0f);
    emitters[1] = sounds->playAt("sfx_jetpack_flames", position, 1, 1, 0.0f);
    if (volumes[1] != 0.0f) {
        volumesChanged = true;
        volumes[1] = 0.0f;
    }
    emitters[2] = sounds->getEmitter("env_jetpack_boost", 0);
    emitters[3] = sounds->getEmitter("sfx_jetpack_boost_stop", 0);
    if ((StoryManager::getInstance()->flags & 1) && !s_jetpackTutorial) {
        if (!ScriptManager::getInstance()->isInCinematic()) {
            s_jetpackTutorial = true;
            if (MenuMgr::getInstance()->inGameText)
                MenuMgr::getInstance()->inGameText->showTutorial(12883, 12884, 0);
            CHudManager::getInstance()->blink(13);
            CHudManager::getInstance()->blink(0);
        } else {
            s_delayedJetpackTutorial = true;
        }
    }
}

void Jetpack::_cleanupSounds(bool unknown)
{
    Vehicle::_cleanupSounds(unknown);
    SoundManager *sounds = SoundManager::createInstance();
    if (sounds->getVolume(emitters[0]) < 0.5f)
        sounds->setVolume(emitters[0], 0.5f);
    sounds->setInteractiveMusicState(emitters[0], "stop");
    sounds->stop(emitters[1], 0.1f);
    sounds->stop(emitters[2], 0.1f);
    sounds->stop(emitters[3], 0.1f);
}

// A jetpack without a driver floats above the ground and can be picked up.
void Jetpack::togglePickupMode(bool enabled)
{
    if (enabled) {
        setGlowAnim(true);
        body->SetActive(false);
        float height =
            physicAttributes->GetHeight(wheels[0].position, getBoundingBox().getExtent().Z, 0, 1000.0f);
        if (height < 0.0f)
            height = 0.0f;
        vector3df position = GetPosition();
        position.Z = height + 75.0f;
        flags &= ~68;
        flags |= 0x8000;
        sceneNode->setPosition(position);
        exploded = true;
    } else {
        setGlowAnim(false);
        body->SetActive(true);
        exploded = false;
        flags |= 68;
        flags &= ~0x8000;
    }
}

int Jetpack::applyDamage(int damage, int kind, LevelObject *source, int unknown)
{
    if (!getDriver())
        return 0;
    int result = getDriver()->applyDamage(damage, kind, source, unknown);
    if (getDriver()->getHealth() <= 0) {
        getDriver()->unknownSlot1e0();
        body->SetActive(false);
        flags |= 0x1000;
        hide(true);
        exploded = true;
        unknown_5dc = 0;
        SoundManager *sounds = SoundManager::getInstance();
        for (std::vector<vox::EmitterHandle>::iterator it = emitters.begin(); it != emitters.end(); ++it)
            sounds->stop(*it, 0.2f);
    }
    return result;
}

void Jetpack::updateReactorLights(float)
{
    LightNodeInfo &lights = reactorLights;
    if (getDriver())
        lights.SetVisible(true);
    else
        lights.SetVisible(false);
}

void Jetpack::_applyStopCondition()
{
    bool moving = hasMovingWheel();
    if (!(unknown_0fc & 1) && speed <= 0.05f && unknown_54e && !moving)
        Stop();
}

void Jetpack::Stop()
{
    if (!object()->isEnabled())
        return;
    object()->LevelObject::Stop();
    linearVelocity = vector3df(0.0f, 0.0f, 0.0f);
    soundFlags &= ~7;
    body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
    _adjustEnginePitch(0);
    wheels[0].speed = 0.0f;
    unknown_7e0 = false;
}

int Jetpack::getProperty(int property) const
{
    return Vehicle::getProperty(property);
}

static inline bool isZero(float value)
{
    return value + 0.000001f >= 0.0f && value - 0.000001f <= 0.0f;
}

bool Jetpack::isStopped() const
{
    bool still = isZero(linearVelocity.X) && isZero(linearVelocity.Y) && isZero(linearVelocity.Z);
    return (still && !isAirborne()) || isInWater();
}

void Jetpack::stopDriving()
{
    Stop();
    Vehicle::stopDriving();
    unknown_87c = -1;
    setSmokeAnim(false);
    setIdleAnim(false);
    setBoostAnim(false);
    if (!unknown_4f4)
        togglePickupMode(true);
}

const char *Jetpack::getImpactSound(float impactSpeed, int material, Vehicle *) const
{
    if (material == 10 || material == 13)
        return impactSound.c_str();
    if (impactSpeed > maxSpeed * g_jetpackHardImpactSpeed)
        return hardImpactSound;
    if (impactSpeed > maxSpeed * g_jetpackMediumImpactSpeed)
        return mediumImpactSound;
    return softImpactSound;
}

bool Jetpack::isAlive() const
{
    return object()->LevelObject::isAlive() && !unknown_791 && !unknown_374 && !unknown_4f4;
}

void Jetpack::explode(bool first, bool second)
{
    Vehicle::explode(first, second);
    hide(true);
    body->SetActive(false);
    exploded = true;
    flags |= 0x1000;
}

// Relative to the largest speed in the current direction.
float Jetpack::getRelativeUpVelocity() const
{
    float up = wheels[0].speed;
    if (up > 0.0f)
        return up / g_jetpackMaxUpSpeed;
    return up / -g_jetpackMaxDownSpeed;
}

void Jetpack::enable()
{
    Vehicle::enable();
}

void Jetpack::disable()
{
    Vehicle::disable();
}

// A transparent vehicle draws its body with another technique.
void Jetpack::setTransparent(bool transparent, float alpha)
{
    const char *technique;
    if (transparent) {
        if (alpha > 1.0f) {
            alpha = 1.0f;
            technique = "BodyFade";
        } else if (alpha < 0.0f) {
            alpha = 0.0f;
            technique = "BodyFade";
        } else {
            technique = "BodyFade";
        }
    } else {
        alpha = 1.0f;
        technique = "Body";
    }
    if (isTransparent != transparent) {
        boost::intrusive_ptr<glitch::video::CMaterial> material =
            reinterpret_cast<glitch::collada::CRootSceneNode *>(sceneNode.get())
                ->getMaterial("car_texture_alpha", GetVideoDriver());
        if (material.get()) {
            unsigned char id = material.get()->renderer->getTechniqueID(technique);
            if (id != 255) {
                if (!gPhonePerf->unknown_109)
                    id += 6;
                material->technique = id;
            }
        }
    }
    GS3DStuff::SetAlpha(sceneNode.get(), "car_texture_alpha", alpha);
    Vehicle::setTransparent(transparent, alpha);
}

// Damages what stands around the position. Box2D works at one hundredth of the game's scale.
void Jetpack::AOEDamage(LevelObject *source, vector3df position, vector3df direction, float radius, float force,
                        int damage)
{
    b2AABB box;
    box.lowerBound.x = (position.X - radius) / 100.0f;
    box.lowerBound.y = (position.Y - radius) / 100.0f;
    box.lowerHeight = (position.Z - radius) / 100.0f;
    box.upperBound.x = (position.X + radius) / 100.0f;
    box.upperBound.y = (position.Y + radius) / 100.0f;
    box.upperHeight = (position.Z + radius) / 100.0f;
    AABBQueryCallback callback(AABB_QUERY_AREA_DAMAGE);
    callback.source = source;
    callback.radius = radius;
    callback.damage = damage;
    callback.force = force;
    callback.direction = direction;
    PhysicAttributes::s_world->QueryAABB(&callback, box);
}

void Jetpack::init()
{
    Vehicle::init();
    unknown_890 = 0.0f;
    flightMode = 0;
    moveAngle = 0.0f;
    moveStrength = 0.0f;
    boostAmount = 0.0f;
    unknown_8a4 = 0.0f;
    unknown_8e4 = false;
    unknown_874 = -1;
    unknown_878 = -1;
    unknown_8e5 = false;
    unknown_87c = -1;
    unknown_870 = false;
    tiltDegrees = 0.0f;
    for (std::vector<float>::iterator it = volumes.begin(); it != volumes.end(); ++it)
        *it = 1.0f;
}
