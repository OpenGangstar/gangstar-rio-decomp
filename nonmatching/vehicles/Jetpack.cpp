// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/vehicles/Jetpack.h"

namespace glitch {
namespace core {
template <> vector3d<float> &vector3d<float>::operator/=(float divisor);

template <class T> inline vector3d<T> &vector3d<T>::normalize()
{
    const T length = X * X + Y * Y + Z * Z;
    if (length == 0)
        return *this;
    return *this *= 1.0f / sqrtf(length);
}
}
}


static inline bool isZero(float value)
{
    return value + 0.000001f >= 0.0f && value - 0.000001f <= 0.0f;
}

// 460 bytes, the right size. With -fno-early-inlining only 2 of 115 words differ, at +0x94: retail computes the address
// of the rotated vector before the arguments of quaternion::set().
// The jetpack turns with the camera.
glitch::core::quaternion Jetpack::calculateRotation(float angle, float)
{
    const vector3df up(0.0f, -1.0f, 0.0f);
    vector3df direction;
    vector3df position = GetPosition();
    const vector3df &camera = CameraManager::getInstance()->getPosition();
    direction = position;
    direction -= camera;
    direction.Z = 0.0f;
    direction.normalize();
    vector3df rotated = glitch::core::quaternion(0.0f, 0.0f, angle) * direction;
    glitch::core::quaternion result(0.0f, 0.0f, 0.0f, 1.0f);
    result.rotationFromTo(up, rotated);
    result.normalize();
    return result;
}

// This function matches here, but not in a file of its own: GCC then places the failed assertion of the scene node pointer
// at the end. It needs another caller of SoundManager::createInstance() and three more uses of sceneNode-> in the file,
// which only the unfinished CreateBody() has so far. It can move to src/game when CreateBody() matches.
void Jetpack::Update(int milliseconds)
{
    if (static_cast<float>(unknown_5dc) <= 0.0f) {
        moveStrength = glitch::core::clamp(moveStrength, 0.0f, 0.2f);
        boostAmount = 0.0f;
    }
    const float time = milliseconds;
    Vehicle::Update(milliseconds);
    updateLean(time);
    updateReactorLights(time);
    SoundManager *sounds = SoundManager::createInstance();
    if (unknown_874 != -1) {
        unknown_874 -= milliseconds;
        if (unknown_874 < 0) {
            unknown_874 = -1;
            emitters[2] = sounds->playAt("env_jetpack_boost", GetPosition(), 0, 1, 0.0f);
            setTargetVolume(1, g_jetpackFireVolumeBoost2);
        }
    }
    if (boostAmount > 0.0f)
        unknown_878 -= milliseconds;
    if (unknown_87c != -1) {
        unknown_87c -= milliseconds;
        if (unknown_87c < 0) {
            unknown_4f4 = true;
            unknown_87c = -1;
            exploded = true;
            unknown_56d = true;
            return;
        }
    }
    UpdateSoundsAndParticles(time);
    if (moveStrength > 0.0f || boostAmount > 0.0f) {
        Player *player = Player::s_player;
        const vector3df down = -player->sceneNode->getAbsoluteTransformation().getUp();
        const vector3df position = player->GetPosition();
        if (boostAmount > 0.0f)
            AOEDamage(reinterpret_cast<LevelObject *>(player), position, down, g_jetpackBoostRange,
                      g_jetpackBoostAngle, g_jetpackBoostDamage);
        else
            AOEDamage(reinterpret_cast<LevelObject *>(player), position, down, g_jetpackFireRange,
                      g_jetpackFireAngle, g_jetpackFireDamage);
    }
    if (s_delayedJetpackTutorial && !ScriptManager::getInstance()->isInCinematic()) {
        s_delayedJetpackTutorial = false;
        s_jetpackTutorial = true;
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->showTutorial(12883, 12884, 0);
        CHudManager::getInstance()->blink(13);
        CHudManager::getInstance()->blink(0);
    }
}

// 1332 bytes, retail 1344. Retail places the block for no boost further away and compares the volume iterators in
// another operand order.
void Jetpack::UpdateSoundsAndParticles(float)
{
    SoundManager *sounds = SoundManager::createInstance();
    const vector3df position = GetPosition();
    if (getDriver() && !unknown_4f4 && !unknown_56d && unknown_5dc > 0) {
        if (boostAmount == 0.0f)
            setTargetVolume(1, (moveStrength * 0.7f + 0.3f) * g_jetpackFireVolumeIdle);
        if (!unknown_8e4 && boostAmount > 0.0f) {
            unknown_874 = 150;
            unknown_878 = 800;
            setTargetVolume(1, g_jetpackFireVolumeBoost1);
            sounds->setInteractiveMusicState(emitters[0], "ride");
            if (sounds->isSoundPlaying(emitters[3]))
                sounds->stop(emitters[3], 0.05f);
            setBoostAnim(true);
            unknown_8e4 = true;
        } else if (unknown_8e4 && boostAmount == 0.0f) {
            unknown_874 = -1;
            sounds->setInteractiveMusicState(emitters[0], "initial");
            if (sounds->isSoundPlaying(emitters[2]))
                sounds->stop(emitters[2], 0.2f);
            if (static_cast<float>(unknown_878) < 0.0f)
                sounds->playEmitterAt(emitters[3], position);
            setBoostAnim(false);
            unknown_8e4 = false;
        }
        if (!unknown_8e5 && moveStrength > 0.0f) {
            setIdleAnim(true);
            unknown_8e5 = true;
        } else if (unknown_8e5 && moveStrength == 0.0f) {
            setIdleAnim(false);
            unknown_8e5 = false;
        }
    }
    if (getDriver() && unknown_793 && unknown_5dc > 0) {
        if (!unknown_870) {
            emitter = sounds->playAt("car_failing", position, 1, 1, 0.2f);
            unknown_870 = sounds->isSoundPlaying(emitter);
        } else {
            sounds->setSourcePos(emitter, position);
        }
    } else if (unknown_870) {
        sounds->stop(emitter, 0.2f);
        sounds->resetEmitterHandle(emitter);
        unknown_870 = false;
        if (static_cast<float>(unknown_5dc) <= 0.0f) {
            _cleanupSounds(false);
            if (getDriver())
                getDriver()->stateFlags &= ~0x800000ULL;
        }
    }
    for (std::vector<vox::EmitterHandle>::iterator it = emitters.begin(); emitters.end() != it; ++it)
        sounds->setSourcePos(*it, position);
    if (volumesChanged) {
        std::vector<float>::iterator volume = volumes.begin();
        for (std::vector<vox::EmitterHandle>::iterator it = emitters.begin(); it != emitters.end(); ++it, ++volume) {
            if (volume == volumes.end())
                break;
            sounds->setVolume(*it, *volume * masterVolume);
        }
        volumesChanged = false;
    }
}

#define JETPACK_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/Vehicle/Jetpack.cpp"

// 1368 bytes, retail 1364. Retail computes the two ends of the body before it stores the width and keeps one
// more value in a floating point register.
// Two changes bring it closer (43 differing lines, then only registers): "__builtin_expect(unknown_150 != 0, 1)"
// moves the second Box2DUserInfo behind the failed assertions as in retail, and computing bodyLength directly before
// massData.I keeps low and high alive over the calls as in retail.
// The body is a circle. Box2D works at one hundredth of the game's scale.
void Jetpack::CreateBody()
{
    b2World *world = PhysicAttributes::s_world;
    if (sceneNode.get()) {
        sceneNode->setPosition(vector3df(0.0f, 0.0f, 0.0f));
        sceneNode->setScale(vector3df(1.0f, 1.0f, 1.0f));
        sceneNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f, 1.0f));
        sceneNode->updateAbsolutePosition(true);
    }
    glitch::scene::ISceneNode *node = collisionNode;
    if (!node)
        node = bodyNode;
    const glitch::core::aabbox3d box = node->getBoundingBox();
    b2BodyDef definition;
    definition.type = 2;
    definition.bullet = true;
    definition.height.Set(box.MinEdge.Z / 100.0f, box.MaxEdge.Z / 100.0f);
    body = world->CreateBody(&definition);
    body->SetUserData(0);
    physicAttributes = new (JETPACK_FILE, 1491, 1) PhysicAttributes(wheelCount + 1, body, true);
    for (int i = 0; i < wheelCount; ++i)
        physicAttributes->SetIsOnGround(i, true);
    const float front = box.MaxEdge.Y / 100.0f;
    const float back = box.MinEdge.Y / 100.0f;
    width = box.MaxEdge.X - box.MinEdge.X;
    length = box.MaxEdge.Y - box.MinEdge.Y;
    const float radius = box.MaxEdge.X / 100.0f;
    float low = back;
    float high = front;
    if (back > front) {
        low = front;
        high = back;
    }
    b2FixtureDef fixture;
    b2CircleShape shape;
    fixture.density = 1.0f;
    fixture.filter.categoryBits = 8;
    fixture.filter.maskBits = 0xffff;
    fixture.filter.groupIndex = physicAttributes->id + 1;
    shape.radius = front;
    shape.height.Set(box.MinEdge.Z / 100.0f, box.MaxEdge.Z / 100.0f);
    fixture.shape = &shape;
    const vector3df up(0.0f, 0.0f, 1.0f);
    body->SetTransformZ(GetPosition().Z / 100.0f, &up.X);
    const float bodyLength = high - low;
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), yawDegrees * 0.017453292f);
    body->CreateFixture(&fixture);
    body->ResetMassData();
    massData.mass = mass;
    massData.center.Set(0.0f, 0.0f);
    massData.I = massData.mass * (2.0f * (2.0f * radius * radius) + (2.0f * radius + bodyLength) * (2.0f * radius + bodyLength)) / 12.0f;
    body->SetMassData(&massData);
    if (unknown_150)
        body->SetUserData(new (JETPACK_FILE, 1624, 1) Box2DUserInfo(this));
    else
        body->SetUserData(new (JETPACK_FILE, 1626, 1) Box2DUserInfo(this));
    CreateWheels(static_cast<Box2DUserInfo *>(body->GetUserData()));
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].unknown_38.X = mass * 0.25f;
        wheels[i].unknown_38.Y = 0.0f;
    }
}
