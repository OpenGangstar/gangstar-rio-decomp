// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING ProcessBeginContact: 3336 of 3336 bytes, 785 of 834 words differ, first at +0x8. All calculations, calls and
// constants agree. Retail keeps the normal in a register and spills the vehicle flag of the first object, GCC here does the
// opposite. Retail also lays the second setCollisionParams call, the rotor call and the cover test out of line.
// Tried: joined and nested conditions for each section, both orders of the sensor sections, inline type tests, early
// returns at the segment test, and a named flag for the contact information.
// With -fno-early-inlining (3348 bytes) the calls of WakeUp and the suspended sound move out of line like in retail, so
// retail's inline functions were too large for early inlining there.

// ContactListener::ProcessBeginContact: the reaction of the owner of the first fixture to a new contact.

#include "../../src/game/world/ContactListener.h"

extern "C" float fabsf(float value);

namespace vox {
enum EmitterExternState { EMITTER_STATE_0 };

class Handle {
public:
    Handle() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public Handle {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    static bool isSuspended();
    vox::EmitterHandle playEx(const char *label, const Vector3 *position, bool loop, float gain, float fadeIn, bool unknown,
                              float pitch, void (*callback)(vox::EmitterHandle &, void *, vox::EmitterExternState));
    vox::EmitterHandle play(const char *label, const Vector3 &position)
    {
        if (isSuspended())
            return vox::EmitterHandle();
        return playMarked(label, position);
    }

private:
    vox::EmitterHandle playMarked(const char *label, const Vector3 &position)
    {
        unknown_13c = true;
        vox::EmitterHandle emitter = playEx(label, &position, false, 1.0f, 0.0f, true, 1.0f, 0);
        unknown_13c = false;
        return emitter;
    }

    unsigned char unknown_00[316];
    bool unknown_13c;
};

class SegmentHandle {
    void *mesh;
    unsigned int segment;
};

class AutoLockSegment {
public:
    AutoLockSegment(SegmentHandle &handle);
    ~AutoLockSegment();

private:
    void *mesh;
};

// Part of a streamed mesh that takes part in collisions; the names of the types are inferred.
struct DestructibleSegment {
    enum Type { DESTRUCTIBLE = 2, COVER = 3 };

    short type;
    unsigned char unknown_02[14];
    SegmentHandle handle;
};

class DestructibleInfo {
public:
    bool Hit();
    void Deinit();

    b2Fixture *staticShape;
    b2Fixture *shape;
    b2Vec2 velocity;
    Vector3 push;
    DestructibleSegment *segment;
    unsigned char unknown_20[0x168 - 0x20];
    int count;
};

DestructibleInfo *AcquireDestructible();

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordDestroyedDestructible(const DestructibleInfo &info);
};

class Projectile : public LevelObject {
public:
    bool isExplosive() const;
    void explode(bool, bool);
    void strikeObject(LevelObject *object);

    unsigned char unknown_054[0x74 - 0x54];
    Character *owner;
    unsigned char unknown_078[0x84 - 0x78];
    int speed;
    unsigned char unknown_088[0xa0 - 0x88];
    bool hasStruck;
};

enum ObjectKind { KIND_PROJECTILE = 20 }; // Name inferred.
enum Metatype {                           // Names inferred.
    METATYPE_TRAIN_CAR_1 = 77,
    METATYPE_TRAIN_CAR_2 = 214,
    METATYPE_TRAIN_CAR_3 = 236,
    METATYPE_BOUNCING_PROJECTILE = 267,
    METATYPE_TRAIN_CAR_4 = 344,
    METATYPE_TRAIN_CAR_5 = 505
};


bool ContactListener::ProcessBeginContact(b2Fixture *fixture, b2Fixture *other, b2Vec2 &point, b2Vec2 &normal, b2Vec2 &velocity)
{
    Box2DUserInfo *info = fixture->GetBody()->GetUserData();
    Box2DUserInfo *otherInfo = other->GetBody()->GetUserData();
    LevelObject *object = info ? info->object : 0;
    LevelObject *otherObject = otherInfo ? otherInfo->object : 0;

    if (isRotor(fixture, object)) {
        if (!other->IsSensor())
            static_cast<Helicopter *>(object)->handleRotorCollision(otherObject, point, other->GetShape());
        return true;
    }

    if (object && object->type->type == KIND_PROJECTILE) {
        Projectile *projectile = static_cast<Projectile *>(object);
        Character *owner = projectile->owner;
        if (otherObject) {
            if (owner && (otherObject == owner || otherObject == owner->getVehicle()))
                return true;
            if (other->IsSensor())
                return true;
        }
        if (!projectile->hasStruck) {
            if (projectile->metatype == METATYPE_BOUNCING_PROJECTILE) {
                b2Vec2 bounced = projectile->getBody()->GetLinearVelocity();
                const float restitution = projectile->getBody()->GetFixtureList()->GetRestitution();
                const float speed = powf(bounced.x * bounced.x + bounced.y * bounced.y, 0.5f);
                const float projectileSpeed = projectile->speed;
                bounced = bounced - (speed / projectileSpeed) * (projectileSpeed * normal);
                projectile->getBody()->SetLinearVelocity(restitution * bounced);
                return true;
            }
            if (!projectile->isExplosive())
                projectile->strikeObject(otherObject);
            else
                projectile->explode(true, true);
            if (otherObject && otherObject->isVehicle() && otherObject->isDead()) {
                Vehicle *vehicle = static_cast<Vehicle *>(otherObject);
                if (!vehicle->unknown_56d)
                    vehicle->unknown_5ec = 6000;
            }
            return true;
        }
    }

    if (fixture->IsSensor()) {
        if (object && object->isVehicle()) {
            if (other->IsSensor() || !otherObject || !(otherObject->isVehicle() || otherObject->isHuman()))
                return true;
            Vehicle *vehicle = static_cast<Vehicle *>(object);
            ++vehicle->sensorContacts;
            if (otherObject->isVehicle()) {
                Vehicle *otherVehicle = static_cast<Vehicle *>(otherObject);
                if (otherVehicle->obstacle && vehicle == otherVehicle->obstacle)
                    vehicle->obstacle = 0;
                else
                    vehicle->obstacle = otherVehicle;
                if (otherVehicle->obstacle && otherVehicle->obstacle->isVehicle()) {
                    Character *driver = static_cast<Vehicle *>(otherVehicle->obstacle)->getDriver();
                    if (driver && driver->physics->unknown_90)
                        vehicle->obstacle = 0;
                }
            } else {
                vehicle->obstacle = otherObject;
            }
            if (!vehicle->unknown_110 && vehicle->getDriver() && !vehicle->isDead()
                && (otherObject == Player::s_player || otherObject == Player::s_player->getVehicle()))
                vehicle->playHorn();
            return true;
        }
    }
    if (!fixture->IsSensor() && object && object->isVehicle()) {
        if (otherObject && otherObject->isHuman()) {
            static_cast<Character *>(otherObject)->collisionWithVehicle(static_cast<Vehicle *>(object),
                                                                        Vector3(velocity.x, velocity.y, 0.0f));
            return true;
        }
    }

    if (object
        && (object->getMetatype() == METATYPE_TRAIN_CAR_5 || object->getMetatype() == METATYPE_TRAIN_CAR_2
            || object->getMetatype() == METATYPE_TRAIN_CAR_4 || object->getMetatype() == METATYPE_TRAIN_CAR_3
            || object->getMetatype() == METATYPE_TRAIN_CAR_1)) {
        if (otherObject && otherObject->isHuman()) {
            static_cast<Character *>(otherObject)->collisionWithTrainCar(reinterpret_cast<TrainCar *>(object),
                                                                         Vector3(velocity.x, velocity.y, 0.0f));
            return true;
        }
    }

    if (object && object->isVehicle() && !other->IsSensor()) {
        if (!otherObject || otherObject->type->type != KIND_PROJECTILE) {
            Vector3 axis(normal.x, normal.y, 0.0f);
            b2Vec2 impact = b2Dot(normal, velocity) * normal;
            static_cast<Vehicle *>(object)->setCollisionParams(
                Vector3(impact.x, impact.y, 0.0f), axis, otherObject ? otherObject->type->type : -1,
                (otherObject && otherObject->isVehicle()) ? static_cast<Vehicle *>(otherObject) : 0);
            if (otherObject && otherObject->isVehicle()) {
                if (!fixture->IsSensor()) {
                    b2Vec2 opposite = -normal;
                    b2Vec2 otherImpact = b2Dot(normal, velocity) * opposite;
                    static_cast<Vehicle *>(otherObject)->setCollisionParams(
                        Vector3(otherImpact.x, otherImpact.y, 0.0f), Vector3(opposite.x, opposite.y, 0.0f),
                        object->type->type,
                        object->isVehicle() ? static_cast<Vehicle *>(object) : 0);
                }
                return true;
            }
        }
    }

    if (object && object->isHuman() && otherObject && otherObject->isHuman()
        && (!object->is<Player>() || !otherObject->is<Player>())) {
        Character *character = static_cast<Character *>(object);
        Character *otherCharacter = static_cast<Character *>(otherObject);
        if (character->isCurrentPlayer()) {
            b2Vec2 speed = character->getBody()->GetLinearVelocity();
            if (speed.LengthSquared() >= otherCharacter->getBody()->GetLinearVelocity().LengthSquared())
                otherCharacter->onBumped(character, Vector3(velocity.x, velocity.y, 0.0f));
        } else if (otherCharacter->isCurrentPlayer()) {
            b2Vec2 speed = otherCharacter->getBody()->GetLinearVelocity();
            if (speed.LengthSquared() >= character->getBody()->GetLinearVelocity().LengthSquared())
                character->onBumped(otherCharacter, Vector3(velocity.x, velocity.y, 0.0f));
        }
        return true;
    }

    if (info && object && !object->isVehicle() && (object->objectFlags & 0x2000) && otherObject->isHuman()) {
        Character *character = static_cast<Character *>(otherObject);
        if (character->isInCover && character->coverFixture != fixture && fixture->GetShape()->GetType() == b2Shape::e_polygon) {
            const b2Vec2 side = b2Mul(fixture->GetBody()->GetTransform().R,
                                      static_cast<b2PolygonShape *>(fixture->GetShape())->firstNormal);
            if (fabsf(b2Dot(side, normal)) > 0.707f) {
                character->isTouchingCover = true;
                return true;
            }
        }
    }

    if (info && info->segment && !other->IsSensor()) {
        AutoLockSegment lock(info->segment->handle);
        DestructibleSegment *segment = info->segment;
        if (segment->type == DestructibleSegment::COVER) {
            if (otherObject && otherObject->isHuman()) {
                Character *character = static_cast<Character *>(otherObject);
                if (character->isInCover && character->coverFixture != fixture
                    && fixture->GetShape()->GetType() == b2Shape::e_polygon) {
                    if (fabsf(b2Dot(normal, static_cast<b2PolygonShape *>(fixture->GetShape())->firstNormal)) > 0.707f) {
                        character->isTouchingCover = true;
                        return true;
                    }
                }
            }
        } else if (segment->type == DestructibleSegment::DESTRUCTIBLE) {
            float threshold = 30.8642f;
            if (otherObject && otherObject->isVehicle()) {
                Character *driver = static_cast<Vehicle *>(otherObject)->getDriver();
                if (driver && driver != Player::s_player)
                    threshold = 0.0f;
            }
            const b2Body *otherBody = other->GetBody();
            if (otherBody->GetMass() / 1000.0f * otherBody->GetLinearVelocity().LengthSquared() > threshold) {
                DestructibleInfo *destructible = AcquireDestructible();
                if (destructible) {
                    destructible->staticShape = fixture;
                    destructible->shape = other;
                    destructible->velocity = other->GetBody()->GetLinearVelocity();
                    b2Vec2 offset = fixture->GetBody()->GetPosition() - other->GetBody()->GetPosition();
                    destructible->push = Vector3(offset.x * 100.0f, offset.y * 100.0f, 50.0f).normalize()
                        * destructible->velocity.Length();
                    destructible->segment = segment;
                    destructible->count = 2000;
                    if (otherObject && otherObject->isVehicle()) {
                        Vehicle *playerVehicle = Player::s_player->getVehicle();
                        if (playerVehicle)
                            if (otherObject == playerVehicle)
                            AchievementManager::getInstance()->recordDestroyedDestructible(*destructible);
                    }
                    if (!destructible->Hit())
                        destructible->Deinit();
                }
            }
            if (otherObject->isVehicle() && otherObject->getSpeed() > 15.0f) {
                Vehicle *vehicle = static_cast<Vehicle *>(otherObject);
                const char *sound = vehicle->getImpactSound(vehicle->getSpeed(), 2, 0);
                if (sound && !Player::s_player->hasState(Character::STATE_EJECTED) && vehicle == Player::s_player->getVehicle())
                    SoundManager::getInstance()->play(sound, vehicle->GetPosition());
            }
            return true;
        }
    }
    return false;
}
