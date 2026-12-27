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
