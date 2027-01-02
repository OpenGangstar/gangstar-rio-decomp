// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING ProcessBeginContact: 3328 of 3336 bytes. All calculations, calls and constants agree.
// The table is from round 8, before the two named conditions that round 9 added.
// Sections, with the instructions that agree when registers and stack offsets are ignored:
//   +0x000 objects of both fixtures, rotor test    19 of  25  different: loads scheduled in another order
//   +0x064 collisionWithVehicle                    35 of  38  same shape, other registers
//   +0x0fc rotor call                              17 of  17  same shape, other registers
//   +0x140 sensor of a vehicle                     60 of  89  the tests of the obstacle are laid out later here
//   +0x2a4 projectile                              50 of  55  same shape, other registers
//   +0x380 metatypes of the train cars             18 of  19  same shape, other registers
//   +0x3cc first setCollisionParams                41 of  43  same shape, other registers
//   +0x478 two humans, test                        18 of  18  same shape, other registers
//   +0x4c0 segment, destructible threshold         36 of  61  different: the cover test and the threshold change places
//   +0x5b4 collisionWithTrainCar                   30 of  37  same shape, other place of the returns
//   +0x648 second setCollisionParams               33 of  33  same shape, other registers
//   +0x6cc bouncing projectile                     46 of  51  same shape, other registers
//   +0x798 cover test of an object                  1 of  49  same instructions, laid out before the segment section
//   +0x85c onBumped                                76 of  76  same shape, other registers
//   +0x98c segment of a cover                      41 of  48  same shape, one branch inverted
//   +0xa4c impact sound                            56 of  79  the call for a suspended sound is not laid out of line
//   +0xb88 destructible                            61 of  68  same shape, other schedule
//   +0xc98 blocks at the end                        8 of  28  different: other blocks are laid out of line
// Retail keeps the normal in a register and spills the vehicle flag of the first object, GCC here does the opposite.
// Retail also computes "info is valid" as a value (subs, movne) after the test of two humans, also when there is no object.
// Tried: joined and nested conditions for each section (joined conditions for the sensor and for collisionWithVehicle
// bring the most sections in line), both orders of the sensor sections, inline type tests, early returns at the segment
// test, a named flag for the contact information at three places, both orders of the tests of info and object, and
// -fno-early-inlining, which moves the calls of WakeUp and of the suspended sound out of line but breaks other sections.
// Round 8, one search of 30 forms: the sensor and the collisionWithVehicle sections as two branches of one test in both
// orders, the second object set by an if, and five places for the test of the contact information. None had retail's size.
// Round 9, five searches (172 forms) of named conditions. The numbers are differing instructions, with registers counted.
// - One joined condition for the first setCollisionParams, kept as "isHit", lowers them from 822 to 449.
// - "isObstacle" for the test of the sensor section lowers them to 412, but the size falls from 3332 to 3328. Kept here.
// - One vehicle flag for the sensor, collisionWithVehicle and setCollisionParams sections gives retail's size of 3336,
//   but 727 instructions differ.
// - A named test for two humans gives the closest order of the blocks (339 against 479 here when registers are ignored),
//   but 657 instructions differ. Names for the cover, segment and driver tests changed nothing.
// Round 12. The counts below are unmatched instructions of both sides together, with registers / without registers;
// round 11's text had 528 / 308, this text has 518 / 298. The size stays 3328, and 33 of 38 landmarks (calls and
// typical constants) stand in retail's order.
// - Sensor and collisionWithVehicle sections, 6 attempts (flags, nesting, if/else in both orders, operand orders, forms of
//   the train test; 24 to 48 forms each). Found: retail keeps the vehicle byte of the first object in a stack slot over
//   the train test, and GCC only does that (by partial redundancy elimination) when the sensor test and the object test
//   are both threaded before that pass. "if (!sensor) {...} else {...}" gives this, retail's size of 3336 and retail's
//   second test of "info is valid", but moves collisionWithVehicle out of line (743 / 545). With two separate tests, as
//   here, the blocks stand in retail's order, but the first dominator pass threads only the sensor test.
// - Destructible, 1 attempt: the velocity assigned by members, after the offset, gives retail's loads. Kept.
// - Bouncing projectile, 1 attempt: named steps with the vector as the first factor. Kept (4 instructions better).
// - Impact sound, 2 attempts: the StartingSound guard of the matching weapon files is kept, without effect on the order.
// - Threshold, 1 attempt: a switch over the segment type and three forms of the driver test, no gain.
// - Cover test, 1 attempt: 12 forms of the tests of info, object and segment, no gain.
// Round 13, two attempts, the text is unchanged.
//   1. 18 forms of the if/else on the sensor flag with named bools, predicates, kept predicates and a helper with early
//      returns: 3308 to 3340 bytes, at most 28 of 38 landmarks in order.
//   2. 30 forms of the rotor test in both versions, none better. In the if/else form collisionWithVehicle has a frequency of
//      369 and needs 500 to stand in line. Nested rotor tests give 554 and bring it in line (3332 bytes, 29 of 38), but the
//      blocks for the train and for the parameters then still stand before the projectile.
// Round 14, four attempts (46, 42, 32 and 36 forms of the sensor and train sections), the text is unchanged.
//   In the if/else form with the nested rotor test the train block has a frequency of 2,988. It is then placed in the same
//   round of the block reordering as the projectile (2,047) and before it. Behind it the block needs less than 2,000, which
//   is 20 percent of the entry frequency. The reaction to a train car as a static function that is called once, with the
//   sections from the sensor to the two humans inside one "if (object)", gives retail's size of 3336, 30 of 38 landmarks
//   and the parameters behind the projectile, but the train block has 2,540 and stays in front (1077 / 625).
// Round 17, one search of 32 forms, none better than 518 / 298: the rotor test as isRotor() or in place, four structures of
//   the sensor and collisionWithVehicle sections, the sections up to the cover test inside one "if (object)" or not, and the
//   train test as an inline predicate. Only "if (!sensor) {...} else {...}" has retail's size (737 / 535).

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
        StartingSound starting(this);
        return playEx(label, &position, false, 1.0f, 0.0f, true, 1.0f, 0);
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
                const b2Vec2 before = projectile->getBody()->GetLinearVelocity();
                const float restitution = projectile->getBody()->GetFixtureList()->GetRestitution();
                const float speed = powf(before.x * before.x + before.y * before.y, 0.5f);
                const float projectileSpeed = projectile->speed;
                const b2Vec2 along = projectileSpeed * normal;
                const float ratio = speed / projectileSpeed;
                const b2Vec2 after(before.x - along.x * ratio, before.y - along.y * ratio);
                projectile->getBody()->SetLinearVelocity(b2Vec2(after.x * restitution, after.y * restitution));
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

    if (fixture->IsSensor() && object && object->isVehicle()) {
        const bool isObstacle = !other->IsSensor() && otherObject && (otherObject->isVehicle() || otherObject->isHuman());
        if (!isObstacle)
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
    if (!fixture->IsSensor() && object && object->isVehicle() && otherObject && otherObject->isHuman()) {
        static_cast<Character *>(otherObject)->collisionWithVehicle(static_cast<Vehicle *>(object),
                                                                    Vector3(velocity.x, velocity.y, 0.0f));
        return true;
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

    const bool isHit = object && object->isVehicle() && !other->IsSensor()
        && (!otherObject || otherObject->type->type != KIND_PROJECTILE);
    if (isHit) {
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

    const bool areHumans = object && object->isHuman() && otherObject && otherObject->isHuman()
        && (!object->is<Player>() || !otherObject->is<Player>());
    if (areHumans) {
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
                    b2Vec2 offset = fixture->GetBody()->GetPosition() - other->GetBody()->GetPosition();
                    destructible->velocity.x = other->GetBody()->GetLinearVelocity().x;
                    destructible->velocity.y = other->GetBody()->GetLinearVelocity().y;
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
