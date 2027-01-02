// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=2000
//
// ContactListener::ProcessBeginContact: the reaction of the owner of the first fixture to a new contact: rotor hits,
// projectiles, vehicles and characters that touch each other, cover, and destructible parts of the streamed world.
//
// Stand-ins, which only the matching bytes support:
// - The last parameter is fitted. Without it GCC leaves isVehicleOnHuman() as a call, because the block that calls it is
//   estimated at 797 of 10000 and the limit is 1000. Retail has the code in line.
// - "used" on isVehicleOnHuman(), see there.
//
// Fitted tests that the compiler removes: the null test in asProjectile() and the type of the body in front of
// SetLinearVelocity().
//
// isVehicle() tests the pointer itself; that test is in retail for the first object of the sensor section. The second object
// is tested with the same helper there, although its pointer is known. Without that, one scratch register differs. Everywhere
// else the source tests the pointer and the member itself, which retail's order of the blocks needs.
//
// Members and helpers without a symbol in retail have inferred names.

#include "ContactListener.h"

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
        if (!isSuspended()) {
            StartingSound starting(this);
            return playEx(label, &position, false, 1.0f, 0.0f, true, 1.0f, 0);
        }
        return vox::EmitterHandle();
    }

private:
    // Sets a flag of the manager while a sound starts.
    class StartingSound {
    public:
        explicit StartingSound(SoundManager *manager) : manager(manager) { manager->unknown_13c = true; }
        ~StartingSound() { manager->unknown_13c = false; }

    private:
        SoundManager *manager;
    };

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

// The object as a projectile, or 0 if it is of a different kind. The name is inferred. GCC treats a test of a pointer
// as more likely true than a test of a flag, and only that gives retail's order of the blocks.
// Fitted: in ProcessBeginContact() the pointer is known already, so the compiler removes the null test.
static inline Projectile *asProjectile(LevelObject *object)
{
    return object && object->type->type == KIND_PROJECTILE ? static_cast<Projectile *>(object) : 0;
}

// The name is inferred.
static inline bool isVehicle(const LevelObject *object)
{
    return object && object->isVehicle();
}

// The name is inferred. "used" is a stand-in for a second caller: GCC then expands the function only after it has estimated
// the branches, and only that gives retail's order of the last blocks.
__attribute__((used)) inline bool isVehicleOnHuman(const LevelObject *object, const LevelObject *otherObject)
{
    return object->isVehicle() && otherObject && otherObject->isHuman();
}

bool ContactListener::ProcessBeginContact(b2Fixture *fixture, b2Fixture *other, b2Vec2 &point, b2Vec2 &normal, b2Vec2 &velocity)
{
    Box2DUserInfo *info = fixture->GetBody()->GetUserData();
    LevelObject *object = info ? info->object : 0;
    Box2DUserInfo *otherInfo = other->GetBody()->GetUserData();
    LevelObject *otherObject = otherInfo ? otherInfo->object : 0;

    const bool isRotorHit = isRotor(fixture, object);
    if (isRotorHit && !other->IsSensor()) {
        static_cast<Helicopter *>(object)->handleRotorCollision(otherObject, point, other->GetShape());
        return true;
    }
    if (isRotorHit)
        return true;

    if (object) {
        Projectile *projectile = asProjectile(object);
        if (projectile) {
            Character *owner = projectile->owner;
            if (otherObject) {
                if (owner) {
                    if (otherObject == owner)
                        return true;
                    if (otherObject == owner->getVehicle())
                        return true;
                }
                if (other->IsSensor())
                    return true;
            }
            if (!projectile->hasStruck) {
                if (projectile->metatype == METATYPE_BOUNCING_PROJECTILE) {
                    const b2Vec2 before = projectile->getBody()->GetLinearVelocity();
                    const float restitution = projectile->getBody()->GetFixtureList()->GetRestitution();
                    const float speed = powf(before.x * before.x + before.y * before.y, 0.5f);
                    const float projectileSpeed = projectile->speed;
                    b2Vec2 along(normal.x, normal.y);
                    along.x *= projectileSpeed;
                    along.y *= projectileSpeed;
                    const float ratio = speed / projectileSpeed;
                    const b2Vec2 after(before.x - along.x * ratio, before.y - along.y * ratio);
                    b2Body *body = projectile->getBody();
                    // Fitted: SetLinearVelocity() makes this test itself, so the compiler removes one of the two.
                    if (body->type == 0)
                        return true;
                    body->SetLinearVelocity(b2Vec2(after.x * restitution, after.y * restitution));
                } else {
                    if (projectile->isExplosive())
                        projectile->explode(true, true);
                    else
                        projectile->strikeObject(otherObject);
                    if (otherObject && otherObject->isVehicle() && otherObject->isDead()) {
                        Vehicle *vehicle = static_cast<Vehicle *>(otherObject);
                        if (!vehicle->unknown_56d)
                            vehicle->unknown_5ec = 6000;
                    }
                }
                return true;
            }
        }
    }

    if (!fixture->IsSensor()) {
        if (object && isVehicleOnHuman(object, otherObject)) {
            static_cast<Character *>(otherObject)->collisionWithVehicle(static_cast<Vehicle *>(object),
                                                                        Vector3(velocity.x, velocity.y, 0.0f));
            return true;
        }
    } else if (isVehicle(object)) {
        if (other->IsSensor() || !otherObject)
            return true;
        // The same helper as above; the pointer is known here, so the compiler removes its null test.
        if (!isVehicle(otherObject) && !otherObject->isHuman())
            return true;
        Vehicle *vehicle = static_cast<Vehicle *>(object);
        ++vehicle->sensorContacts;
        if (!otherObject->isVehicle()) {
            vehicle->obstacle = otherObject;
        } else {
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
        }
        if (!vehicle->unknown_110) {
            if (vehicle->getDriver()) {
                if (!vehicle->isDead()) {
                    if (otherObject == Player::s_player || otherObject == Player::s_player->getVehicle())
                        vehicle->playHorn();
                }
            }
        }
        return true;
    }

    const bool isTrain = object
        && (object->getMetatype() == METATYPE_TRAIN_CAR_5 || object->getMetatype() == METATYPE_TRAIN_CAR_2
            || object->getMetatype() == METATYPE_TRAIN_CAR_4 || object->getMetatype() == METATYPE_TRAIN_CAR_3
            || object->getMetatype() == METATYPE_TRAIN_CAR_1);
    if (isTrain && otherObject && otherObject->isHuman()) {
        static_cast<Character *>(otherObject)->collisionWithTrainCar(reinterpret_cast<TrainCar *>(object),
                                                                     Vector3(velocity.x, velocity.y, 0.0f));
        return true;
    }

    if (object && object->isVehicle() && !other->IsSensor()
        && (!otherObject || otherObject->type->type != KIND_PROJECTILE)) {
        b2Vec2 impact = b2Dot(normal, velocity) * normal;
        static_cast<Vehicle *>(object)->setCollisionParams(
            Vector3(impact.x, impact.y, 0.0f), Vector3(normal.x, normal.y, 0.0f), otherObject ? otherObject->type->type : -1,
            (otherObject && otherObject->isVehicle()) ? static_cast<Vehicle *>(otherObject) : 0);
        if (otherObject && otherObject->isVehicle()) {
            Vehicle *otherVehicle = static_cast<Vehicle *>(otherObject);
            if (!fixture->IsSensor()) {
                b2Vec2 opposite = -normal;
                b2Vec2 otherImpact = b2Dot(normal, velocity) * opposite;
                otherVehicle->setCollisionParams(
                    Vector3(otherImpact.x, otherImpact.y, 0.0f), Vector3(opposite.x, opposite.y, 0.0f),
                    object->type->type,
                    object->isVehicle() ? static_cast<Vehicle *>(object) : 0);
            }
            return true;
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

    if (info && object && !object->isVehicle()) {
        if (object->objectFlags & 0x2000) {
            if (otherObject->isHuman()) {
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
        }
    }

    if (info) {
        if (info->segment && !other->IsSensor()) {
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
            }
            if (segment->type == DestructibleSegment::DESTRUCTIBLE) {
                float threshold = 30.864195f;
                if (otherObject && otherObject->isVehicle()) {
                    Character *driver = static_cast<Vehicle *>(otherObject)->getDriver();
                    if (driver && driver != Player::s_player)
                        threshold = 0.0f;
                }
                const b2Body *otherBody = other->GetBody();
                const float energy = otherBody->GetMass() / 1000.0f * otherBody->GetLinearVelocity().LengthSquared();
                DestructibleInfo *destructible = 0;
                bool isHit = false;
                if (energy > threshold) {
                    destructible = AcquireDestructible();
                    isHit = destructible != 0;
                }
                if (isHit) {
                    destructible->staticShape = fixture;
                    destructible->shape = other;
                    b2Vec2 offset = fixture->GetBody()->GetPosition() - other->GetBody()->GetPosition();
                    const b2Vec2 speed = other->GetBody()->GetLinearVelocity();
                    destructible->velocity = speed;
                    destructible->push = Vector3(offset.x * 100.0f, offset.y * 100.0f, 50.0f).normalize()
                        * destructible->velocity.Length();
                    destructible->segment = segment;
                    destructible->count = 2000;
                    if (otherObject && otherObject->isVehicle()) {
                        Vehicle *playerVehicle = Player::s_player->getVehicle();
                        if (playerVehicle) {
                            if (otherObject == playerVehicle)
                                AchievementManager::getInstance()->recordDestroyedDestructible(*destructible);
                        }
                    }
                    if (!destructible->Hit())
                        destructible->Deinit();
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
    }
    return false;
}
