#ifndef RIO_VEHICLES_JETPACK_H
#define RIO_VEHICLES_JETPACK_H

// Airplane.h holds the parts of Vehicle that both classes use.
#include "Airplane.h"

namespace Structs {
struct Jetpack : Vehicle {
    void Read(DataStream &stream)
    {
        Vehicle::Read(stream);
        stream.ReadString(unknown_168);
        stream.ReadString(impactSound);
        unknown_170 = stream.ReadInt();
    }

    String unknown_168;
    String impactSound;
    int unknown_170;
};
}

class AnimatedNode { // the name is inferred
public:
    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void play(const char *animation);
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual void setLoop(bool loop); // the name is inferred
};

// Members up to the slots used here; the names are inferred.
namespace glitch {
namespace scene {
class ITimelineController {
public:
    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void setTime(float time);
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual void setLoop(bool loop);
    virtual void unknownSlot48();
    virtual void setSpeed(float speed);

    int unknown_04[3];
    float start;
    float end;
};

class ISceneNodeAnimator : public IReferenceCounted {
public:
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineController() const;
};
}
}

class CHudManager {
public:
    static CHudManager *getInstance();
    void blink(int control);
};

extern int gFireJetpackBoostPoolId;
extern int gFireJetpackIdlePoolId;
extern int gFireJetpackSmokePoolId;
// The model of the light and two values for the light's record; the names are inferred.
struct EngineLight {
    const char *file;
    int unknown_04;
    int unknown_08;
    int unknown_0c;
};
extern EngineLight gJetpackEngineLightBdae;
extern float g_jetpackBoostDamage;
extern float g_jetpackBoostRange;
extern float g_jetpackBoostAngle;
extern float g_jetpackFireDamage;
extern float g_jetpackFireRange;
extern float g_jetpackFireAngle;
extern float g_jetpackFireVolumeIdle;
extern float g_jetpackFireVolumeBoost1;
extern float g_jetpackFireVolumeBoost2;
extern float g_jetpackHardImpactSpeed;
extern float g_jetpackMediumImpactSpeed;
extern float g_jetpackMaxUpSpeed;
extern float g_jetpackMaxDownSpeed;
extern float g_jetpackAirborneHeight;
extern float g_jetpackOnGroundHeight;
extern float g_jetpackMaxTilt;
extern float g_jetpackMinTilt;
extern float g_jetpackGroundBoostMaxTilt;
extern float g_jetpackGroundBoostMod;
extern float g_jetpackUpThrustScaler;
extern float g_jetpackMinThrust;
extern float g_jetpackThrustScalar;
extern float g_jetpackAirDrag;
extern float g_jetpackGroundDrag;
extern float g_jetpackMaxDownMod;
extern float g_jetpackMaxUpMod;
extern float g_jetpackMaxFullUpSpeedHeight;
extern float g_jetpackMaxHeight;
extern float g_jetpackMinDamageSpeed;
extern float g_jetpackMaxDamage;

// The part of the camera manager used here.
class CameraManager {
public:
    static CameraManager *getInstance();
    const vector3df &getPosition() const;
};

enum EAABBQueryType { AABB_QUERY_AREA_DAMAGE = 2 }; // the name is inferred

class AABBQueryCallback : public b2QueryCallback {
public:
    AABBQueryCallback(EAABBQueryType type);

    int unknown_004;
    LevelObject *source;
    int unknown_00c;
    float radius;
    int damage;
    int unknown_018[2];
    float force; // the name is inferred
    vector3df direction;
    int unknown_030[26];
};

extern bool g_apply_lean_from_jetpack;
extern float g_jetpackBackwardTiltLimiter;
extern float g_threshold_maxIntensityToBackwardMode;
extern float g_threshold_angleToBackwardMode;
extern float g_threshold_maxIntensityToForwardMode;
extern float g_threshold_angleToForwardMode;

// Versions of vector::resize for one size, which retail does not name.
void resizeToFour(std::vector<vox::EmitterHandle> &emitters, vox::EmitterHandle value = vox::EmitterHandle());
void resizeToFour(std::vector<float> &values);
void resizeToTwo(std::vector<glitch::scene::ISceneNode *> &nodes);

class Jetpack : public Vehicle {
public:
    Jetpack(bool unknown);
#ifdef JETPACK_DEFINE_DESTRUCTOR // only Jetpack.cpp emits it; an inline definition leaves out the unused base destructor, as retail does
    __attribute__((used, noinline)) virtual ~Jetpack() {}
#else
    virtual ~Jetpack();
#endif
    virtual const Rtti *GetRtti() const;
    virtual bool grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual bool setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual int getProperty(int) const;
    virtual void WarmUp();
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject *, int);
    virtual void UpdateCarSounds();
    virtual void loadExtraNodeElements();
    virtual void startDriving();
    virtual void stopDriving();
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateBody();
    virtual void CreateWheels(Box2DUserInfo *);
    virtual void ResetBodyPosition();
    virtual void setTransparent(bool, float);
    virtual bool hasWheels() const;
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _applyStopCondition();
    virtual void _cleanupSounds(bool);
    virtual void loadExplosion();
    virtual bool isStopped() const;
    virtual void explode(bool, bool);
    virtual void UpdatePhysic(float);
    virtual const char *getImpactSound(float, int, Vehicle *) const;
    virtual void respondToCollision(const glitch::core::vector3d<float> &, float);
    virtual float getMaxSpeed() const;
    virtual void removeGlow();
    virtual void Load(const Structs::Jetpack &);
    virtual void UpdateSoundsAndParticles(float);
    virtual glitch::core::vector3d<float> Get2DFront() const;

    static Jetpack *New(bool unknown);
    static Jetpack *NewAndLoad(DataStream &stream, bool unknown);
    static Jetpack *NewAndLoad(const Structs::Jetpack &data, bool unknown);
    void move(float angle, float strength);
    void boost(float amount);
    void setGlowAnim(bool pickup);
    void setBoostAnim(bool enabled);
    void setIdleAnim(bool enabled);
    void setSmokeAnim(bool enabled);
    void togglePickupMode(bool enabled);
    void updateReactorLights(float unknown);
    float getRelativeUpVelocity() const;
    void updateLean(float unknown);
    void setTargetVolume(int emitter, float volume) // the name is inferred
    {
        if (volume != volumes[emitter]) {
            volumesChanged = true;
            volumes[emitter] = volume;
        }
    }
    void setMasterVolume(float volume) // the name is inferred
    {
        if (volume != masterVolume) {
            masterVolume = volume;
            volumesChanged = true;
        }
    }
    glitch::core::quaternion calculateRotation(float angle, float unknown);
    void AOEDamage(LevelObject *source, vector3df position, vector3df direction, float radius, float force, int damage);

    static const Rtti sRtti;
    static bool s_jetpackTutorial;
    static bool s_delayedJetpackTutorial;

private:
    float unknown_81c;
    int flightMode; // 1: forward, 2: backward; the name is inferred
    std::vector<vox::EmitterHandle> emitters;
    std::vector<float> volumes;
    float masterVolume;
    bool volumesChanged;
    unsigned char unknown_841[3];
    String impactSound;
    vox::EmitterHandle emitter;
    bool unknown_870;
    unsigned char unknown_871[3];
    int unknown_874;
    int unknown_878;
    int unknown_87c;
    float moveAngle;
    float moveStrength;
    float boostAmount;
    float tiltDegrees; // the name is inferred
    float unknown_890;
    glitch::core::quaternion rotation;
    float unknown_8a4;
    vector3df front;
    std::vector<glitch::scene::ISceneNode *> boostNodes;
    std::vector<glitch::scene::ISceneNode *> idleNodes;
    std::vector<glitch::scene::ISceneNode *> smokeNodes;
    std::vector<glitch::scene::ISceneNode *> unknown_8d8;
    bool unknown_8e4;
    bool unknown_8e5;
    unsigned char unknown_8e6[2];
    LightNodeInfo reactorLights;
    AnimatedNode *glowNode;
    bool exploded;
    unsigned char unknown_91d[3];
};

#endif
