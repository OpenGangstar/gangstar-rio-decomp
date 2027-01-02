#ifndef GANGSTAR_RIO_CHARACTER_INTERNAL_H
#define GANGSTAR_RIO_CHARACTER_INTERNAL_H

// Partial declarations of the classes that the Character source files use.

#include "Character.h"

extern "C" long lrand48();
extern "C" int strcmp(const char *left, const char *right);
extern "C" void *memset(void *memory, int value, size_t size);

namespace glitch {
namespace collada {

class CModularSkinnedMeshSceneNode {
public:
    int getCategoryId(const char *name) const;
    int getModuleId(const char *name) const;
    const char *getCategoryName(int category) const;
    int getCurrentModuleId(int category) const;
    const char *getModuleName(int category, int module) const;
    int getCategoryCount() const;
    int getCategoryModuleCount(int category) const;
    void setCategoryModule(int category, int module, bool update);
};

}
}

glitch::collada::CModularSkinnedMeshSceneNode *GetModularSkinMesh(glitch::scene::ISceneNode *node);
void InitAllInOnes();

namespace glitch {
namespace collada {
class CColladaDatabase;
}
}

class SceneAnimationSet {
public:
    SceneAnimationSet(int database);
    static glitch::collada::CColladaDatabase *getColladaDatabase(int index, const char *file);

private:
    int unknown_00[17];
};

static inline int randomBelow(int limit)
{
    return limit > 0 ? lrand48() % limit : 0;
}

class ITimer {
public:
    virtual ~ITimer();
    virtual void unknown_08();
    virtual unsigned int getRealTime();
    virtual unsigned int getTime();
};

class IDevice {
public:
    unsigned char unknown_00[28];
    ITimer *timer;
};

class CControlManager {
public:
    bool isLocked() const;
    void enterSniping(bool transition);
    void unlock();
    void exitSniping(bool transition, bool unknown);
};

class Application {
public:
    void addDelayedTask(class DelayedTask *task);
    static unsigned int getTime();

    static Application *s_application;

    unsigned char unknown_00[0x17abc];
    IDevice *device;
    unsigned char unknown_17ac0[52];
    CControlManager *controls;
};

inline unsigned int currentTime()
{
    return Application::s_application->device->timer->getTime();
}

// Classes and most functions of the animation library are not identified.
class IAnimationTrack {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual float getLength();
};

class IAnimator {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual IAnimationTrack **getTracks();
};

class AnimatorTree {
public:
    AnimatorTree();
    void createTree(glitch::scene::ISceneNode *node, SceneAnimationSet *animations);
    IAnimator *getAnimator(int index) const;
    void setBlend2Weights(int first, int second, int third, int fourth, int fifth, float x, float y);
    void setBlend2_5Weights(int animation, float x, float y);
    void setBlend9Weights(int animation, float x, float y);

private:
    int unknown_00[4];
};

void smooth(float &value, float previous, float amount);

class Prop {
public:
    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
    const char *handUid; // Uncertain name.
    const char *nodeUid;
};

class Path {
public:
    bool getWaypoint(int index, Vector3 &position) const;
#ifndef LIBRARY_CONTAINERS
    int getWaypointCount() const { return waypoints.finish - waypoints.start; }
#endif

    unsigned char unknown_00[164];
    std::vector<Vector3, GameAllocator<Vector3> > waypoints;
};

class Transformation : public LevelObject {
public:
    Transformation(bool unknown);
    Vector3 &getPosition();

    unsigned char unknown_6c[28];
};

inline Character::Guard::Guard() : radius(0.0f), currentRadius(0.0f), nearDetectionRadius(0.0f), viewAngle(0.0f), unknown_14(false)
{
    zone = new Transformation(true);
    zone->setMetatype(316);
}

inline Character::Guard::~Guard()
{
    zone->Release();
}

class Weapon : public LevelObject {
public:
    bool isClipFull(WeaponInfos *infos) const;
    bool hasAmmo(WeaponInfos *infos) const;
    bool isGrenade() const;
    void startChainsawSmokeParticles();
    void stopChainsawSmokeParticles();
    void stopChainsawBloodParticles();
    void startChainsawBloodParticles();
    bool hasMeleeAOE() const;
    bool isVehicleMounted() const;
    bool isDouble() const;
    void reload(WeaponInfos *infos);
    void cleanupWeapon();
    void cleanShootSound();
    bool hasSpecialHUD() const;
    bool reloadProjectile(WeaponInfos *infos);
    void playReloadSound(Character *owner);
    int getWeaponType() const;
    bool isGun() const;
    bool isProjectile() const;
    bool isReady(float unknown);
    void startGrenadeTimer();
    void update(int elapsed);
    void show();
    void hide();
    bool shoot(Character *owner);
    int getRange() const;
    int getMeleeSnapDistance() const;
    bool isMelee() const;
    bool isUseableInMelee() const;
    void stopShootSound(Vector3 position, Character *owner);

    void changeVxnState(const std::basic_string<char, std::char_traits<char>, GameAllocator<char> > &state);

    int getAngle() const;

    unsigned char unknown_6c[16];
    int animationSet;
    unsigned char unknown_80[28];
    int clip;
    unsigned char unknown_a0[8];
    float unknown_a8;
    unsigned char unknown_ac[52];
    int unknown_e0;
    int damage;
    int extraDamage; // Uncertain name.
    int meleeRange;
    unsigned char unknown_f0[8];
    unsigned int reloadDelay; // Uncertain name.
    unsigned char unknown_fc[4];
    int projectileCount; // Uncertain name.
    unsigned char unknown_104[92];
    glitch::scene::ISceneNode *unknown_160;
    unsigned char unknown_164[4];
    glitch::scene::ISceneNode *model; // Uncertain name.
    glitch::scene::ISceneNode *secondModel; // Uncertain name.
};

class CharacterSFXManager {
public:
    static CharacterSFXManager *getInstance();
    CharacterSFXManager();
    bool playSFX(Character *character, int sound) const;

    static CharacterSFXManager *s_instance;

private:
    unsigned char unknown_00[20];
};

#ifndef SINGLETONS_OUT_OF_LINE
inline CharacterSFXManager *CharacterSFXManager::getInstance()
{
    if (!s_instance)
        s_instance = new ("../../sources/IO/Audio/CharacterSFXManager.h", 49, 1) CharacterSFXManager;
    return s_instance;
}
#endif

class StateMachine {
public:
    static bool s_wasArrested;
};

extern bool gDebugAim;

namespace glitch {
namespace scene {

// Only the slots that are used here are known.
class ICameraSceneNode : public ISceneNode {
public:
    virtual void unknown_slot_d8();
    virtual void unknown_slot_dc();
    virtual void unknown_slot_e0();
    virtual void unknown_slot_e4();
    virtual void unknown_slot_e8();
    virtual void unknown_slot_ec();
    virtual void unknown_slot_f0();
    virtual void unknown_slot_f4();
    virtual void unknown_slot_f8();
    virtual void unknown_slot_fc();
    virtual void unknown_slot_100();
    virtual const core::vector3d<float> &getTarget() const;
};

}
}

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ICameraSceneNode *getCamera() const;
    const Vector3 &getPosition() const;
    void setClimbingMode(bool climbing);
    void enterMode(int mode, LevelObject *target, float blend, int side);

    unsigned char unknown_00[28];
    class Camera *camera;
};

// Uncertain name; the first slots are not named.
class Camera {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual const Vector3 &getPosition() const; // Name inferred.
    virtual Vector3 getTarget() const; // Name inferred.
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual Vector3 getDirection() const; // Name inferred.
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    ScriptManager();
    ~ScriptManager();
    bool isInCinematic() const;

    static int s_fadeIntensity;

private:
    unsigned char unknown_00[2092];
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    WeaponManager();
    ~WeaponManager();
    Weapon *getWeaponInList(int weapon, WeaponInfos &infos);
    Weapon *getCurrentWeapon(WeaponInfos &infos);
    bool isWeaponUsable(Character &character, Weapon *weapon);
    void releaseWeaponInfos(WeaponInfos *infos);

private:
    unsigned char unknown_00[108];
};

void DestroyBody(b2World *world, b2Body *&body, bool unknown);

class Player : public Character {
public:
    bool hasRoomForFollower(int type) const;
    virtual void unknown_208();
    virtual void unknown_20c(); // Uncertain purpose; called while covered.
    void grenadeAbort();
    void meleeZoom();
    void resetMeleeZoom();
    void onHijacking(Character *victim);
    void setLastUsedVehicle(Vehicle *vehicle);
    void addFollower(Character *follower);
    void removeFollower(Character *follower);

    void setLastKillTime();
    int getTotalTimedKillStreak(bool keep);
    void resetBloodlustTimer();

    static Player *s_player;

    unsigned char unknown_after_character[48];
    int unknown_b40;
    unsigned char unknown_b44[42];
    bool unknown_b6e;
    bool unknown_b6f;
    bool unknown_b70;
    unsigned char unknown_b71[27];
    Vehicle *lastUsedVehicle;
};

namespace SpawnType {
enum Enum {
    UNKNOWN_2 = 2
};
}

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

class SpawnMgr {
public:
    static SpawnMgr *Get();
    void Update(int elapsed);
    bool GetValidPosition(Vector3 &position, glitch::core::quaternion &rotation, const Vector3 &near, SpawnType::Enum type, const LevelObject *object, bool unknown1, bool unknown2);
};

extern SpawnMgr gSpawnMgr;

struct HeightmapTriangle {
    unsigned char unknown_00[12];
    unsigned short vertices[3]; // Name inferred.
    unsigned char unknown_12[14];
};

// Position within the height map; X and Y are stored in units of four. Name inferred.
struct HeightmapVertex {
    Vector3 getPosition() const { return Vector3(x << 2, y << 2, z); }

    short x;
    short y;
    short z;
};

struct HeightmapLayer {
    size_t getTriangleCount() const { return trianglesEnd - triangles; }

    HeightmapTriangle *triangles;
    HeightmapTriangle *trianglesEnd;
    unsigned char unknown_08[16];
    bool hasIntersections;
};

struct HeightmapSegment {
    unsigned char materials[8]; // the first one belongs to the main layer, the second one to crossings
    HeightmapLayer *layers;
    unsigned char unknown_0c[8];
    HeightmapVertex *vertices; // Name inferred.
    unsigned char unknown_18[12];
};

struct PhysicMgr {
    unsigned char unknown_00[12];
    HeightmapSegment *segments;
};

extern PhysicMgr gPhysicMgr;

namespace BehaviorManager {
extern const Behavior *DIE;
extern const Behavior *SHUTDOWN;
}

class b2PolygonShape;

namespace GS3DStuff {
int TestSegment(const b2PolygonShape &shape, const b2Transform &transform, float *fraction, b2Vec2 *normal, const b2Segment &segment, float maxFraction);
bool isInGame();
void forceDespawn(LevelObject *object);
}

class GameObjectManager {
public:
    static bool isCritter(LevelObject *object);
    LevelObject *disable(LevelObject *object, bool unknown);
    void SetInteraction(LevelObject *object, int script, int unknown1, int unknown2, int unknown3, float radius);
    static bool isJetpack(int metatype);
    static bool isAirplane(int metatype);
    LevelObject *GetFirst(int list) const;

    // Characters of one metatype that share knowledge about their target; the
    // element types are uncertain.
    struct Group {
        unsigned char unknown_00[16];
        int kind; // Uncertain name.
        unsigned char unknown_14[16];
        int *range[2]; // Begin and end of a list. Retail forms one address for both in getClosestVehicleFrom().
        unsigned char unknown_2c[12];
    };

    unsigned char unknown_00[16];
    Group *groups;
    unsigned char unknown_14[220];
    bool unknown_f0;

    static GameObjectManager sGom;

    // Uncertain name; the vehicles of kind 6 are boats in the sibling games.
    static bool isBoat(int metatype) { return sGom.groups[metatype].kind == 6; }

    // Whether objects of this metatype share the police force's knowledge.
    static bool isCop(int metatype)
    {
        const Group &group = sGom.groups[metatype];
        return group.range[0] != group.range[1] && *group.range[0] >= 0;
    }
};


// Runs on the next frame, once the attack that caused it has finished.
class DelayedTask {
public:
    DelayedTask() : unknown_04(0) {}
    virtual void unknown_00();

    int unknown_04;
};

class TurnCharacterIntoZombie : public DelayedTask {
public:
    TurnCharacterIntoZombie(Character *character, Character *source) : character(character), source(source) {}
    virtual void unknown_00();

    Character *character;
    Character *source;
};

extern int s_bloodSplashParticlePoolId;
extern int s_bloodExplosionParticlePoolId;
extern int s_fireParticlePoolId;
extern int s_bigWaterSplashParticlePoolId;
extern int s_smallWaterSplashParticlePoolId;
extern __attribute__((visibility("hidden"))) int s_voodooParticlePoolId; // Not exported; name inferred.
extern const char *gDebugNPCWithID;

namespace glf {
namespace Console {
void Println(const char *format, ...);
}
}

extern int s_miniBloodExplosionParticlePoolId;
extern bool g_throwGrenadeStarted;
extern bool g_canFlinch;

#define CHARACTER_FILE "../../project_vs2008/../sources_spec/Game/Gangstar/Character.cpp"

// Speed in the ground plane, converted from units per second.
static inline float bodySpeed(const b2Body *body)
{
    const b2Vec2 &velocity = body->linearVelocity;
    return __builtin_sqrtf(velocity.x * velocity.x + velocity.y * velocity.y) / 1000.0f * 3600.0f;
}

static inline void setBodyHeight(b2Body *body, float height)
{
    if (body) {
        body->fixtures->shape->SetZMax(height);
        body->height = height;
    }
}


extern __attribute__((visibility("hidden"))) int s_shieldParticlePoolId; // Not exported; name inferred.
extern __attribute__((visibility("hidden"))) int s_secondShieldParticlePoolId; // Not exported; name inferred.
extern int s_bloodPuddleParticlePoolId;
extern int g_enterCarThreshold;

extern "C" float acosf(float value);
extern "C" double acos(double value);
extern "C" float cosf(float value);

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    bool drop(int pool, glitch::scene::ISceneNode *node);
    int findOrCreatePool(const char *file, int count, glitch::collada::CColladaFactory *factory);
};

namespace glitch {
namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};
}

namespace os {
class Randomizer {
public:
    static int rand();
};
}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool unknown);
    ~CLightFactory();

    static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

private:
    int unknown_04;
};

class TimedScope {
public:
    TimedScope(const char *name, bool enabled);
    ~TimedScope();

private:
    const char *name;
    bool enabled;
    int startTime;
};

extern int gFirePoolId;

class FactionsManager {
public:
    static FactionsManager *getInstance();
    const char *getFactionName(int faction) const;
    FactionsManager();
    void init();
    bool isFriendly(int faction, int other);
    bool isHostile(int faction, int other);
    int getReputationLevel(int faction, int other);

    // Name inferred.
    bool isActive(int faction) const { return s_factionStatus[faction]; }

    static FactionsManager *s_factionsManager;
    static bool s_factionStatus[];
};

#ifndef SINGLETONS_OUT_OF_LINE
inline FactionsManager *FactionsManager::getInstance()
{
    if (!s_factionsManager) {
        s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54, 1) FactionsManager;
        s_factionsManager->init();
    }
    return s_factionsManager;
}
#endif

namespace glitch {
namespace core {
// Name unknown; not exported.
// Rotation around the Z axis. The retail function has no symbol; that it is a
// constructor is inferred from the order in which its arguments are set up.
class ZRotation : public quaternion {
public:
    ZRotation(float angle);
};

inline float clamp(float value, float low, float high)
{
    return value > high ? high : value < low ? low : value;
}
}

namespace video {
class SColor {
public:
    SColor() {}
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    void set(unsigned char alpha, unsigned char red, unsigned char green, unsigned char blue)
    {
        a = alpha;
        r = red;
        g = green;
        b = blue;
    }

    union {
        struct {
            unsigned int r : 8;
            unsigned int g : 8;
            unsigned int b : 8;
            unsigned int a : 8;
        };
        unsigned int color; // The union is inferred from the copies of a whole color.
    };
};
}
}

// Names inferred from the shader parameters that the values are for.
class SpecValues {
public:
    float characterSpecFactor;
    float characterGlossiness;
    unsigned int cameraSpecColor; // Red in the lowest byte, alpha in the highest.
    float cameraSpecFactor;
    float cameraSpecGlossiness;
    float cameraSpecYaw;
    float cameraSpecPitch;
};

namespace glitch {
namespace core {
template <typename T>
class vector4d {
public:
    vector4d(T x, T y, T z, T w) : X(x), Y(y), Z(z), W(w) {}

    T X;
    T Y;
    T Z;
    T W;
};
}
}

namespace GS3DStuff {
void drawShape(b2Fixture *fixture, glitch::video::SColor color);
void drawCircle(const Vector3 &center, float radius, unsigned int segments, const glitch::video::SColor &color);
void drawSegment(b2Segment segment, float height, glitch::video::SColor color);
void drawAABB(const struct b2AABB &area, glitch::video::SColor color);
void drawPoint(Vector3 point, float height, float size, glitch::video::SColor color);
}

inline b2Vec2 makeVec2(float x, float y)
{
    return b2Vec2(x, y);
}

inline b2Vec2 operator+(const b2Vec2 &left, const b2Vec2 &right)
{
    return makeVec2(left.x + right.x, left.y + right.y);
}

inline b2Vec2 operator-(const b2Vec2 &left, const b2Vec2 &right)
{
    return makeVec2(left.x - right.x, left.y - right.y);
}

inline b2Vec2 operator*(float scale, const b2Vec2 &vector)
{
    return makeVec2(scale * vector.x, scale * vector.y);
}

// Moves a body to a height in physics units, with the up axis of a transformation.
inline void setBodyElevation(b2Body *body, float height, const glitch::core::CMatrix4<float> &transformation)
{
    Vector3 axis(transformation.M[8], transformation.M[9], transformation.M[10]);
    body->SetTransformZ(height, &axis.X);
}

// Angle between two vectors in radians; name inferred.
inline float getAngle(const Vector3 &left, const Vector3 &right)
{
    if (left.getLengthSQ() < 0.1)
        return 0.0f;
    const float cosine = left.dotProduct(right) / (left.getLength() * right.getLength());
    if (cosine > 1.0f)
        return 0.0f;
    if (cosine < -1.0f)
        return 3.14159265f;
    return (float)acos(cosine);
}

// How far to turn the steering wheel for an angle in radians; name inferred.
inline float getTurnIntensity(float angle)
{
    if (angle > 1.57079637f)
        return 1.0f;
    return angle / 1.57079637f;
}

// Name inferred.
inline int getSeatValue(Vehicle *car, int seat)
{
    if (seat >= 0 && seat < car->seatCount)
        return car->seats[seat].unknown_18;
    return -1;
}

inline float boxHeight(const BoundingBox &box)
{
    return box.max.Z - box.min.Z;
}

extern int g_NPCCurrentTargetThreatFactor;

class WantedLevelManager {
public:
    bool isAffected(const LevelObject &object) const;
    void incrementMayhemPoints(int offence);
    static WantedLevelManager *getInstance();

    unsigned char unknown_00[107];
    bool unknown_6b;
};

namespace GS3DStuff {
void drawLine(Vector3 start, Vector3 end, float height, glitch::video::SColor color); // Uncertain third parameter.
void draw3DLineBuffered(const Vector3 &start, const Vector3 &end, glitch::video::SColor color);
}

class InGameTextLayout {
public:
    void setCarName(int name);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    MenuMgr();
    ~MenuMgr();

    int unknown_00;
    InGameTextLayout *textLayout;
    unsigned char unknown_08[220];
};

struct b2AABB {
    b2Vec2 lowerBound;
    b2Vec2 upperBound;
    float lowerZ;
    float upperZ;
};

enum EAABBQueryType {
    QUERY_AREA_DAMAGE = 1,
    QUERY_COVER = 3 // Names inferred.
};

class b2QueryCallback {
public:
    virtual bool ReportFixture(b2Fixture *fixture) = 0;
};

// Only the members that Character reads.
class b2PolygonShape : public b2Shape {
public:
    virtual void *Clone(void *allocator) const;
    virtual int GetType() const; // Uncertain name.
    virtual bool TestPoint(const b2Transform &transform, const b2Vec2 &point) const;
    virtual bool RayCast(b2RayCastOutput *output, const b2RayCastInput &input, const b2Transform &transform) const;

    b2Vec2 centroid;
    b2Vec2 vertices[8];
    float zMax; // Name inferred.
    unsigned char unknown_58[28];
    int vertexCount;
};

class AABBQueryCallback : public b2QueryCallback {
public:
    AABBQueryCallback(EAABBQueryType type);
    virtual bool ReportFixture(b2Fixture *fixture);

    int type; // Uncertain name.
    LevelObject *source;
    int unknown_0c;
    float radius;
    int damage;
    int damageType; // Uncertain name.
    int unknown_1c;
    float angle;
    Vector3 direction;
    b2Fixture *coverFixture;
    b2Segment coverSegment; // Runs from the source to the edge of the cover.
    Vector3 coverPoint; // Uncertain name.
    b2Vec2 coverNormal;
    int coverEdge; // Names inferred.
    unsigned char unknown_5c[60];
};

// Twice the signed area between a point and an edge, in the ground plane.
inline float sideOfEdge(const Vector3 &point, const Vector3 &start, const Vector3 &end)
{
    return (point.Y - start.Y) * (end.X - start.X) - (point.X - start.X) * (end.Y - start.Y);
}

inline void normalizeVector(Vector3 &vector)
{
    float length = vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
    if (length == 0.0f)
        return;
    length = 1.0f / __builtin_sqrtf(length);
    vector.X *= length;
    vector.Y *= length;
    vector.Z *= length;
}

// Whether shield particles move with the vehicle; the metatypes are not named.
inline bool isShieldVehicle(const Vehicle *vehicle)
{
    if (GameObjectManager::sGom.groups[vehicle->metatype].kind == 5 || vehicle->metatype == 5
        || GameObjectManager::isJetpack(vehicle->metatype))
        return true;
    return vehicle->metatype == 408;
}

// A source file defines SINGLETONS_OUT_OF_LINE when its functions call these
// accessors instead of inlining them.
#ifndef SINGLETONS_OUT_OF_LINE
inline MenuMgr *MenuMgr::getInstance()
{
    static MenuMgr mgr;
    return &mgr;
}

inline AnimationManager *AnimationManager::getInstance()
{
    if (!s_animMgr) {
        s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager;
        s_animMgr->init();
    }
    return s_animMgr;
}
#endif

inline bool Character::stopAndLeaveVehicle()
{
    vehicle->brake(1.0f);
    if (!(vehicle->getSpeed() <= 1.0f))
        return false;
    if (GameObjectManager::sGom.groups[vehicle->metatype].kind != 6)
        triggerExitVehicle(false, false);
    clearDrivingManeuver();
    return true;
}

// The character behind an attack: a character itself, the driver of a vehicle
// or the owner of a projectile. Name inferred.
inline Character *responsibleFor(LevelObject *object)
{
    if (object->isHuman())
        return static_cast<Character *>(object);
    if (object->isVehicle())
        return static_cast<Character *>(static_cast<Vehicle *>(object)->getDriver());
    if (object->info->flags & 8) {
        LevelObject *owner = static_cast<Character *>(object)->getAttacker();
        if (object->isHuman())
            return static_cast<Character *>(owner);
    }
    return 0;
}

// Name inferred.
inline Vector3 scaled(const Vector3 &vector, float scale)
{
    Vector3 result(vector);
    result.X *= scale;
    result.Y *= scale;
    result.Z *= scale;
    return result;
}

// Name inferred.
inline Vector3 difference(const Vector3 &left, const Vector3 &right)
{
    Vector3 result;
    result.X = left.X - right.X;
    result.Y = left.Y - right.Y;
    result.Z = left.Z - right.Z;
    return result;
}

// Name inferred.
inline Vector3 translated(const Vector3 &point, const Vector3 &offset)
{
    Vector3 result(point);
    result.X += offset.X;
    result.Y += offset.Y;
    result.Z += offset.Z;
    return result;
}

namespace glitch {
namespace core {
namespace detail {

template <typename T, typename Id, bool Unknown, typename Properties, typename Traits>
class SIDedCollection {
public:
    Id getId(const char *name) const;
};

}
}

namespace video {

class SShaderParameterDef;

namespace detail {
namespace globalmaterialparametermanager {
class SPropeties;
class SValueTraits;
class SEmptyBase {};
}
}

class CGlobalMaterialParameterManager
    : public detail::IMaterialParameters<CGlobalMaterialParameterManager, detail::globalmaterialparametermanager::SEmptyBase>,
      public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
          detail::globalmaterialparametermanager::SPropeties, detail::globalmaterialparametermanager::SValueTraits> {
};

class IVideoDriver {
public:
    unsigned char unknown_00[208];
    CGlobalMaterialParameterManager *globalParameters; // Name inferred from the functions that retail calls on it.
};

}
}

glitch::video::IVideoDriver *GetVideoDriver();

extern const char *animationSetNames[];
extern bool g_throwGrenadeEnded;
extern bool g_debug_jetpackLean;
extern bool g_smooth_h;
extern bool g_smooth_v;
extern bool g_smooth_ratio;
extern bool g_update_h;
extern bool g_update_v;
extern float g_max_dh_rate;
extern float g_max_dv_rate;
extern float g_max_dratio_rate;
extern bool g_disablePathFinding;

#ifndef HAS_VOX_ENGINE
namespace vox {
class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};
}
#endif

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance()
    {
        if (!s_soundManager) {
            vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }
    void stop(vox::EmitterHandle &emitter, float fade);
    static SoundManager *s_soundManager;

private:
    unsigned char unknown_000[344];
};

class MiniMap {
public:
    void deregisterForMapTracking(LevelObject *object);
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    unsigned char unknown_000[200];
    MiniMap *miniMap;
    unsigned char unknown_0cc[4]; // The class is larger; its size is not known here.
};
extern bool gDebugAllNPCsAnimation;

#endif
