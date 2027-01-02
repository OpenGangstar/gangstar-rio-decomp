// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// AABBQueryCallback::ReportFixture, called for each collision shape in the area of a query. The class views declare
// only what the function uses, and members and slots named unknown_ have no confirmed use.
//
// Forms that the code depends on:
// - getBottomOf() has two if statements and no return after them; getTopOf() is a switch.
// - canCoverBehind() has two separate calls of isUsableAsCover().
// - The filter, sensor and surface tests before the two rays are separate if statements. They set the estimated
//   frequency of the ray tests, and with it the registers of the heights. As one joined condition 14 words differ.
extern "C" double cos(double angle);

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator*(T scale) const;
    vector3d operator/(T divisor) const;
    vector3d &normalize();
    T getLength() const;
    T getDistanceFrom(const vector3d &other) const { return (*this - other).getLength(); }
    T getDistanceFromSQ(const vector3d &other) const;
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }

    T X, Y, Z;
};
}

namespace video {
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }
    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int color;
    };
};
}
}

typedef glitch::core::vector3d<float> vector3df;

// One unit of the physics is a metre, one of the scene is a centimetre.
static const float PHYSICS_SCALE = 100.0f;

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float Normalize();
    void operator+=(const b2Vec2 &other)
    {
        x += other.x;
        y += other.y;
    }
    void operator*=(float scale)
    {
        x *= scale;
        y *= scale;
    }

    float x, y;
};

inline b2Vec2 operator+(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x + b.x, a.y + b.y); }
inline b2Vec2 operator-(const b2Vec2 &a, const b2Vec2 &b) { return b2Vec2(a.x - b.x, a.y - b.y); }
inline b2Vec2 operator*(float scale, const b2Vec2 &a) { return b2Vec2(scale * a.x, scale * a.y); }
inline float b2Cross(const b2Vec2 &a, const b2Vec2 &b) { return a.x * b.y - a.y * b.x; }

struct b2Segment {
    b2Vec2 p1;
    b2Vec2 p2;
};

struct b2Transform {
    b2Vec2 position;
    b2Vec2 column1;
    b2Vec2 column2;
};

struct b2RayCastInput {
    b2Vec2 p1;
    b2Vec2 p2;
    float z1; // the names of the two heights are inferred
    float z2;
    float maxFraction;
};

struct b2RayCastOutput {
    b2Vec2 normal;
    float fraction;
    float unknown_0c;
};

class b2Shape {
public:
    enum Type { e_circle, e_polygon };

    virtual ~b2Shape();
    virtual b2Shape *Clone(void *allocator) const;
    virtual int GetType() const; // name uncertain
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;
    virtual bool RayCast(b2RayCastOutput *output, const b2RayCastInput &input, const b2Transform &transform) const;

    Type type;
    float radius;
};

class b2CircleShape : public b2Shape {
public:
    b2Vec2 center;
    float bottom; // names of the two heights inferred
    float top;
};

class b2PolygonShape : public b2Shape {
public:
    b2Vec2 centroid;
    unsigned char unknown_14[64];
    float heights[8]; // name inferred
    int vertexCount;
};

class LevelObject;

struct Box2DUserInfo {
    bool hasSurface(int type) const { return surface && *surface == type; }

    LevelObject *object;
    float minimumHeight;
    float maximumHeight;
    LevelObject *user;
    short *surface; // name inferred
};

class b2Body {
public:
    enum { b2_dynamicBody = 2 };

    b2Vec2 GetZSpanFromPoint(b2Shape *shape, const b2Vec2 &point) const;
    const b2Transform &GetTransform() const { return transform; }
    const b2Vec2 &GetPosition() const { return transform.position; }
    float getZ() const { return z; }
    Box2DUserInfo *GetUserData() const { return userData; }
    void ApplyForce(const b2Vec2 &force, const b2Vec2 &point)
    {
        if (type != b2_dynamicBody)
            return;
        if (!IsAwake())
            WakeUp();
        this->force += force;
        torque += b2Cross(point - center, force);
    }

private:
    enum { e_awakeFlag = 0x400 };

    bool IsAwake() const { return (flags & e_awakeFlag) == e_awakeFlag; }
    // "used" stands for the other functions of the original unit that call WakeUp(): with more than one caller GCC
    // expands it late, as in ProjectileLaunch.cpp.
    __attribute__((used)) void WakeUp()
    {
        if ((flags & e_awakeFlag) == 0) {
            flags |= e_awakeFlag;
            sleepTime = 0.0f;
        }
    }

    int type;
    unsigned short flags;
    unsigned char unknown_06[6];
    b2Transform transform;
    float z; // name inferred
    unsigned char unknown_28[28];
    b2Vec2 center;
    unsigned char unknown_4c[20];
    b2Vec2 force;
    float torque;
    unsigned char unknown_6c[52];
    float sleepTime;
    Box2DUserInfo *userData;
};

struct b2Filter {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Fixture {
public:
    b2Body *GetBody() const { return body; }
    b2Shape *GetShape() const { return shape; }
    const b2Filter &GetFilterData() const { return filter; }
    bool IsSensor() const { return sensor; }

private:
    unsigned char unknown_00[32];
    b2Body *body;
    b2Shape *shape;
    unsigned char unknown_28[12];
    b2Filter filter;
    bool sensor;
};

struct MetatypeInfo {
    bool hasFlag(unsigned long long flag) const { return (flags & flag) != 0; }

    unsigned char unknown_00[16];
    int type;
    unsigned long long flags;
    bool isVehicle;
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
}

namespace collada {
class CColladaFactory;
}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}
}

namespace Structs {
struct GameObjectBasic;
struct Vehicle;
}

class Character;
class Rtti;
class TireSmoke;
class Trail;
class Vehicle;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    enum { FLAG_CHARACTER = 2, FLAG_COVER = 0x2000 }; // names inferred

    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual vector3df GetRight() const;
    virtual vector3df GetFront() const;
    virtual void SetPosition(const vector3df &);
    virtual void SetRotation(const vector3df &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual vector3df getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *);
    virtual int playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject *);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual unsigned char onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();

    bool isEnabled() const;
    bool isUsableAsCover() const { return (objectFlags & FLAG_COVER) != 0; } // name inferred
    bool isCharacter() const { return info->hasFlag(FLAG_CHARACTER); }
    bool isVehicle() const { return info->isVehicle; }
    int getType() const { return info->type; }
    bool TestRay(const vector3df &start, vector3df direction, bool unknown_0, bool unknown_1, bool unknown_2,
                 bool unknown_3, vector3df *position, vector3df *normal, b2Fixture **fixture, int *unknown_4);

    int unknownData_04;
    unsigned int objectFlags;
    unsigned char unknownData_0c[64];
    MetatypeInfo *info;
};

class Vehicle : public LevelObject {
public:
    virtual void UpdateCarSounds();
    virtual void menuCleanup();
    virtual void crush(Vehicle *);
    virtual void Load(const Structs::Vehicle &);
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual void spinWheels(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo *);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual float GetTireGrip() const;
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual float turningRight() const;
    virtual float GetBraking();
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion();
    virtual void loadExplosion(char const *);
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void postExplosion();
    virtual void UpdatePhysic(float);
    virtual void UpdateCarTireTrails(int, int);
    virtual void PostLoad(bool);
    virtual Trail **getTrails() const;
    virtual TireSmoke **getTireSmoke() const;
    virtual void setCollisionParams(vector3df impulse, vector3df normal, int unknown, vector3df *point);
    virtual bool mustProcessCollision() const;
    virtual void collision(float speed);

    float getMass();
    void setFireSwitch(bool on);
};

class Character : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;

    bool isCurrentPlayer() const;
    void setOnFire();
    void setBlastVelocity(const b2Vec2 &velocity);
    void setBlastZVelocity(float velocity);
    static int getCoverPoint(b2Fixture *fixture, float &fraction, b2Vec2 &normal, b2Segment &segment, bool unknown_0,
                             bool unknown_1);
    bool hasCoverFixture() const { return unknown_5b0; }
    bool hasCoverSegment() const { return isTakingCover && !unknown_5b0; }
    bool isProtectedFrom(const LevelObject *attacker) const;

    unsigned char unknownData_050[1284];
    bool isTakingCover; // name inferred
    unsigned char unknownData_555[79];
    b2Vec2 coverEnd;    // name inferred
    b2Fixture *coverFixture;
    bool unknown_5b0;
    unsigned char unknownData_5b1[391];
    bool showCover; // name inferred
    unsigned char unknownData_739[279];
    LevelObject *protector;
    unsigned char unknownData_854[124];
    int faction;
    unsigned char unknownData_8d4[140];
    LevelObject *target; // name inferred
    unsigned char unknownData_964[256];
    bool unknown_a64;
};

class Player : public Character {
public:
    static Player *s_player;
};

class FactionsManager {
public:
    static FactionsManager *getInstance();
    bool isFriendly(int faction, int other);
};

class GS3DStuff {
public:
    static void drawShape(b2Fixture *fixture, glitch::video::SColor color);
    static void drawSegment(b2Segment segment, float height, glitch::video::SColor color);
    static void drawPoint(vector3df position, float height, float size, glitch::video::SColor color);
    static void drawLine(vector3df from, vector3df to, float height, glitch::video::SColor color);
};

extern bool gCoverFromTarget;

class b2QueryCallback {
public:
    virtual ~b2QueryCallback() {}
    virtual bool ReportFixture(b2Fixture *fixture) = 0;
};

// Names inferred from what each kind does with a fixture.
enum EAABBQueryType {
    AABB_QUERY_EXPLOSION,
    AABB_QUERY_DAMAGE,
    AABB_QUERY_FIRE,
    AABB_QUERY_COVER,
    AABB_QUERY_RAYS
};

class AABBQueryCallback : public b2QueryCallback {
public:
    virtual ~AABBQueryCallback() {}
    virtual bool ReportFixture(b2Fixture *fixture);

private:
    EAABBQueryType type;
    LevelObject *source;
    LevelObject *attacker;
    float radius;
    int damage;
    int damageType;
    int unknown_1c;
    float angle;
    vector3df direction;
    b2Fixture *coverFixture;
    b2Segment coverSegment; // runs from the source to the edge of the cover
    vector3df coverPoint;
    b2Vec2 coverNormal;
    int coverEdge;
    float coverDistance;
    vector3df start1; // two rays through the area
    vector3df end1;
    vector3df start2;
    vector3df end2;
    float fraction1;
    float fraction2;
};

inline bool Character::isProtectedFrom(const LevelObject *attacker) const
{
    return Player::s_player == attacker && this != Player::s_player && attacker == protector;
}

static inline float clampToOne(float value)
{
    if (value > 1.0f)
        return 1.0f;
    if (value < 0.0f)
        return 0.0f;
    return value;
}

static inline float getBottomOf(const b2Fixture *fixture)
{
    if (fixture->GetShape()->type == b2Shape::e_circle)
        return (fixture->GetBody()->getZ() + static_cast<b2CircleShape *>(fixture->GetShape())->bottom) * PHYSICS_SCALE;
    if (fixture->GetShape()->type == b2Shape::e_polygon)
        return (fixture->GetBody()->getZ() + static_cast<b2PolygonShape *>(fixture->GetShape())->heights[static_cast<b2PolygonShape *>(fixture->GetShape())->vertexCount]) * PHYSICS_SCALE;
}

static inline float getTopOf(const b2Fixture *fixture)
{
    switch (fixture->GetShape()->type) {
    case b2Shape::e_circle:
        return (fixture->GetBody()->getZ() + static_cast<b2CircleShape *>(fixture->GetShape())->top) * PHYSICS_SCALE;
    case b2Shape::e_polygon:
        return (fixture->GetBody()->getZ() + static_cast<b2PolygonShape *>(fixture->GetShape())->heights[0]) * PHYSICS_SCALE;
    default:
        return 0.0f;
    }
}

static inline bool canCoverBehind(const Character *character, const LevelObject *object)
{
    if (object) {
        if (character->isCurrentPlayer()) {
            if (!object->isVehicle() || (!object->isDead() && !(object->getSpeed() > 1.0f)))
                return object->isUsableAsCover();
        } else if (!object->isVehicle()) {
            return object->isUsableAsCover();
        }
    }
    return false;
}

bool AABBQueryCallback::ReportFixture(b2Fixture *fixture)
{
    switch (type) {
    case AABB_QUERY_EXPLOSION: {
        Box2DUserInfo *const info = fixture->GetBody()->GetUserData();
        if (info && info->object && info->object != source) {
            LevelObject *const object = info->object;
            if (unknown_1c == 325) {
                const float strength = clampToOne(
                    (radius * 3.0f - object->GetPosition().getDistanceFrom(source->GetPosition())) / (radius * 3.0f));
                if (object->isVehicle()) {
                    object->applyDamage(static_cast<int>(damage * strength * 0.25f), 6, attacker, unknown_1c);
                    static_cast<Vehicle *>(object)->setFireSwitch(true);
                } else {
                    object->applyDamage(static_cast<int>(damage * strength), 6, attacker, unknown_1c);
                    if (object->isCharacter()) {
                        Character *const character = static_cast<Character *>(object);
                        if (!character->unknown_a64 && !character->isProtectedFrom(attacker))
                            character->setOnFire();
                    }
                }
            } else {
                float strength = clampToOne(
                    (radius - object->GetPosition().getDistanceFrom(source->GetPosition())) / radius * 1.2f);
                const float push = clampToOne(strength * 2.0f);
                strength *= strength;
                if (object->isVehicle()) {
                    Vehicle *const vehicle = static_cast<Vehicle *>(object);
                    vehicle->applyDamage(static_cast<int>(damage * strength * 0.25f), 5, attacker, unknown_1c);
                    const vector3df position = vehicle->GetPosition();
                    const vector3df normal = (position - source->GetPosition()).normalize();
                    vehicle->setCollisionParams(-normal * 50000.0f / vehicle->getMass(), normal, -2, 0);
                    vehicle->collision(0.0f);
                    b2Vec2 force(normal.X, normal.Y);
                    force.Normalize();
                    force *= strength * 50000.0f;
                    vehicle->getBody()->ApplyForce(
                        force, b2Vec2(position.X / PHYSICS_SCALE, position.Y / PHYSICS_SCALE));
                } else if (object->isCharacter()) {
                    Character *const character = static_cast<Character *>(object);
                    character->applyDamage(static_cast<int>(damage * strength), 5, attacker, unknown_1c);
                    const vector3df position = character->GetPosition();
                    const vector3df normal = (position - source->GetPosition()).normalize();
                    b2Vec2 velocity(normal.X, normal.Y);
                    velocity.Normalize();
                    velocity *= push * 10.0f;
                    character->setBlastVelocity(velocity);
                    character->setBlastZVelocity(push * 900.0f);
                }
            }
        }
        break;
    }
    case AABB_QUERY_DAMAGE: {
        Box2DUserInfo *const info = fixture->GetBody()->GetUserData();
        if (info && info->object && info->object != source) {
            if (source && source->isCharacter() && info->object->isCharacter()
                && FactionsManager::getInstance()->isFriendly(static_cast<Character *>(info->object)->faction,
                                                              static_cast<Character *>(source)->faction))
                return true;
            LevelObject *const object = info->object;
            if ((object->GetPosition() - source->GetPosition()).normalize().dotProduct(direction)
                > cos(angle * 3.14159265 / 180.0)) {
                const float strength = clampToOne(
                    (radius - object->GetPosition().getDistanceFrom(source->GetPosition())) / radius);
                object->applyDamage(static_cast<int>(damage * strength), damageType, source, unknown_1c);
            }
        }
        break;
    }
    case AABB_QUERY_FIRE: {
        Box2DUserInfo *const info = fixture->GetBody()->GetUserData();
        if (info && info->object && info->object != source) {
            if (source && source->isCharacter() && info->object->isCharacter()
                && FactionsManager::getInstance()->isFriendly(static_cast<Character *>(info->object)->faction,
                                                              static_cast<Character *>(source)->faction))
                return true;
            LevelObject *const object = info->object;
            if (object->isEnabled()
                && (object->GetPosition() - source->GetPosition()).normalize().dotProduct(direction)
                    > cos(angle * 3.14159265 / 180.0)) {
                const float strength = clampToOne(
                    (radius - object->GetPosition().getDistanceFrom(source->GetPosition())) / radius);
                object->applyDamage(static_cast<int>(damage * strength), 0, source, unknown_1c);
                if (object->isCharacter() && !static_cast<Character *>(object)->unknown_a64)
                    static_cast<Character *>(object)->setOnFire();
                if (object->getType() == 6 || object->getType() == 4 || object->getType() == 5
                    || object->getType() == 7)
                    static_cast<Vehicle *>(object)->setFireSwitch(true);
            }
        }
        break;
    }
    case AABB_QUERY_COVER: {
        Character *const character = static_cast<Character *>(source);
        if (fixture->GetBody() == character->getBody() || fixture->IsSensor())
            return true;
        Box2DUserInfo *const info = fixture->GetBody()->GetUserData();
        if (info && (character->isTakingCover || !info->user)
            && (!character->hasCoverFixture() || character->coverFixture != fixture)) {
            LevelObject *const object = info->object;
            float height;
            if (object)
                height = object->GetPosition().Z;
            else
                height = getBottomOf(fixture);
            // A hint that stands in for an unknown form: retail expects most fixtures to pass this test.
            if (__builtin_expect(character->GetPosition().Z > height + 50.0f || character->GetPosition().Z < height - 50.0f
                                     || (!info->hasSurface(3) && !canCoverBehind(character, object)), 0))
                return true;

            bool fromTarget = false;
            b2Segment segment;
            if (gCoverFromTarget && !character->isCurrentPlayer() && character->target && !character->isCovered()) {
                fromTarget = true;
                segment.p1 = character->target->getBody()->GetPosition();
            } else {
                segment.p1 = character->getBody()->GetPosition();
            }
            if (character->hasCoverSegment())
                segment.p2 = character->coverEnd;
            float fraction;
            b2Vec2 normal;
            const int edge = Character::getCoverPoint(fixture, fraction, normal, segment,
                                                      character->hasCoverSegment(), fromTarget);
            if (edge == -1)
                return true;

            const b2Vec2 hit = (1.0f - fraction) * segment.p1 + fraction * segment.p2;
            vector3df point;
            point.set(hit.x * PHYSICS_SCALE, hit.y * PHYSICS_SCALE, character->GetPosition().Z);
            if (fromTarget && !character->isCovered()) {
                b2Fixture *obstacle = 0;
                if (!character->TestRay(point + vector3df(normal.x, normal.y, 0.0f) * 30.0f
                                            + vector3df(0.0f, 0.0f, 120.0f),
                                        vector3df(0.0f, 0.0f, -100.0f), false, true, false, true, 0, 0, &obstacle,
                                        0)) {
                    if (!obstacle)
                        return true;
                    Box2DUserInfo *const obstacleInfo = obstacle->GetBody()->GetUserData();
                    if (obstacleInfo && obstacleInfo->object && !obstacleInfo->object->isCharacter())
                        return true;
                }
            }
            const float distance = point.getDistanceFromSQ(character->GetPosition());
            if (coverDistance < 0.0f || distance < coverDistance) {
                coverDistance = distance;
                coverFixture = fixture;
                coverSegment = segment;
                coverPoint = point;
                coverNormal = normal;
                coverEdge = edge;
            }
            if (character->showCover) {
                GS3DStuff::drawShape(fixture, glitch::video::SColor(255, 255, 255, 255));
                const float top = getTopOf(fixture);
                GS3DStuff::drawSegment(segment, top, glitch::video::SColor(255, 255, 255, 255));
                GS3DStuff::drawPoint(vector3df(point.X, point.Y, 0.0f), top, 5.0f, glitch::video::SColor(255, 255, 255, 255));
                vector3df from(point.X, point.Y, 0.0f);
                vector3df to(from);
                to.X += normal.x * PHYSICS_SCALE;
                to.Y += normal.y * PHYSICS_SCALE;
                GS3DStuff::drawLine(from, to, top, glitch::video::SColor(255, 255, 255, 255));
            }
        } else if (character->unknown_5b0 && info->user) {
            info->user = 0;
        }
        break;
    }
    case AABB_QUERY_RAYS: {
        Box2DUserInfo *const info = fixture->GetBody()->GetUserData();
        if (!fixture->GetFilterData().categoryBits && !fixture->GetFilterData().maskBits)
            break;
        if (fixture->IsSensor()) {
            if (info->object)
                break;
        }
        if ((info && info->object) || info->hasSurface(1))
            break;
        if (info->hasSurface(2))
            break;
        b2RayCastInput input;
        b2RayCastOutput output;
        input.p1 = b2Vec2(start1.X / PHYSICS_SCALE, start1.Y / PHYSICS_SCALE);
        input.p2 = b2Vec2(end1.X / PHYSICS_SCALE, end1.Y / PHYSICS_SCALE);
        input.z1 = start1.Z / PHYSICS_SCALE;
        input.z2 = end1.Z / PHYSICS_SCALE;
        input.maxFraction = fraction1;
        if (fixture->GetShape()->RayCast(&output, input, fixture->GetBody()->GetTransform())
            && fraction1 > output.fraction && output.fraction >= 0.0f) {
            const b2Vec2 span = fixture->GetBody()->GetZSpanFromPoint(
                fixture->GetShape(), input.p1 + output.fraction * (input.p2 - input.p1));
            const float height = (start1.Z + (end1.Z - start1.Z) * output.fraction) / PHYSICS_SCALE;
            if (span.x <= height && span.y >= height)
                fraction1 = output.fraction;
        }
        input.p1 = b2Vec2(start2.X / PHYSICS_SCALE, start2.Y / PHYSICS_SCALE);
        input.p2 = b2Vec2(end2.X / PHYSICS_SCALE, end2.Y / PHYSICS_SCALE);
        input.z1 = start2.Z / PHYSICS_SCALE;
        input.z2 = end2.Z / PHYSICS_SCALE;
        input.maxFraction = fraction2;
        if (fixture->GetShape()->RayCast(&output, input, fixture->GetBody()->GetTransform())
            && fraction2 > output.fraction && output.fraction >= 0.0f) {
            const b2Vec2 span = fixture->GetBody()->GetZSpanFromPoint(
                fixture->GetShape(), input.p1 + output.fraction * (input.p2 - input.p1));
            const float height = (start2.Z + (end2.Z - start2.Z) * output.fraction) / PHYSICS_SCALE;
            if (span.x <= height && span.y >= height)
                fraction2 = output.fraction;
        }
        break;
    }
    }
    return true;
}
