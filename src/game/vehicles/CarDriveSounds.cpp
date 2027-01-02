// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from Moto::playDriveSfx in src/game/vehicles/Moto.cpp. Cars also have a hand brake
// sound, and buses and tanks have sounds of their own. The view of the class is partial.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X;
    T Y;
    T Z;
};

typedef vector3d<float> vector3df;
}
}

namespace vox {
class EmitterHandle {
public:
    EmitterHandle &operator=(const EmitterHandle &other);
    ~EmitterHandle();

private:
    unsigned char unknown_00[8];
    long long id; // its 8-byte alignment is observed, the name is inferred
    unsigned char unknown_10[24];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    bool isSoundPlaying(vox::EmitterHandle &handle);
    bool IsSoundPaused(vox::EmitterHandle &handle);
    void stop(vox::EmitterHandle &handle, float fadeTime);
    void setSourcePos(vox::EmitterHandle &handle, const glitch::core::vector3df &position);
    // Both functions are unnamed in retail: 0x51d1b0 and 0x51d268.
    vox::EmitterHandle playInterfaceSound(const char *label, bool loop, float fadeTime);
    vox::EmitterHandle play(const char *label, const glitch::core::vector3df &position, bool loop, bool unknown, float fadeTime);
};

struct VehicleWheel {
    unsigned char unknown_00[52];
    bool skidding;
    unsigned char unknown_35[27];
};

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class Rtti;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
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
    virtual glitch::core::vector3df GetPosition() const;
};

class Vehicle : public LevelObject {
public:
    bool isPlayerInCar() const;
    bool isCompletelyGrounded() const;
    bool isAirborne() const;
    bool hasAWheelDown() const;
    void _adjustEnginePitch(unsigned int gear);
    int getType() const { return type; }

protected:
    enum { VEHICLE_BUS = 36, VEHICLE_TANK_FIRST = 491, VEHICLE_TANK_SECOND = 492 }; // inferred from the sounds

    void stopSfx(vox::EmitterHandle &handle, bool &stopping)
    {
        if (!stopping) {
            stopping = true;
            SoundManager::getInstance()->stop(handle, 0.5f);
        }
    }
    // Whether a sound plays or is paused; one that ended can be stopped again.
    bool isSfxActive(vox::EmitterHandle &handle, bool &stopping)
    {
        const bool playing = SoundManager::getInstance()->isSoundPlaying(handle)
            || SoundManager::getInstance()->IsSoundPaused(handle);
        if (!playing)
            stopping = false;
        return playing;
    }

    unsigned char unknown_004[76];
    int type;
    unsigned char unknown_054[172];
    float driftAmount;
    bool wasAirborne;
    unsigned char unknown_105[447];
    int controlMode;
    unsigned char unknown_2c8[24];
    VehicleWheel *wheels;
    unsigned char unknown_2e4[292];
    vox::EmitterHandle skidSound;
    vox::EmitterHandle brakeSound;
    unsigned char unknown_458[192];
    unsigned int flags;
    unsigned char unknown_51c[8];
    float unknown_524;
    unsigned char unknown_528[28];
    bool noLandingSound;
    unsigned char unknown_545[7];
    bool startAccelerating;  // name inferred
    bool startReleasingAir;  // name inferred
    unsigned char unknown_54e[130];
    bool skidSoundStopping;
    bool brakeSoundStopping;
    unsigned char unknown_5d2[118];
    vox::EmitterHandle accelerationSound;
    unsigned char unknown_670[372];
    int brakeCause; // 0: skidding while braking, 1: unknown_524 above zero
};

class Car : public Vehicle {
public:
    virtual ~Car();
    virtual void playDriveSfx(unsigned int gear);
};

void Car::playDriveSfx(unsigned int gear)
{
    if (!((flags & 0x10) && isPlayerInCar()))
        return;

    const bool skids = driftAmount > 0.0f && isCompletelyGrounded();
    const bool skidPlaying = isSfxActive(skidSound, skidSoundStopping);
    if (skids && !skidPlaying)
        skidSound = SoundManager::getInstance()->playInterfaceSound("skid_long", true, 0.0f);
    else if ((!skids || wasAirborne) && skidPlaying)
        stopSfx(skidSound, skidSoundStopping);

    const bool brakes = (flags & 2) && (wheels[2].skidding || wheels[3].skidding) && controlMode == 1;
    const bool brakePlaying = isSfxActive(brakeSound, brakeSoundStopping);
    bool startsBraking = false;
    if (brakes && !brakePlaying) {
        brakeCause = 0;
        startsBraking = true;
    } else if (!brakePlaying && unknown_524 > 0.0f && controlMode == 3) {
        brakeCause = 1;
        startsBraking = true;
    }
    if (startsBraking) {
        if (type == VEHICLE_BUS)
            brakeSound = SoundManager::getInstance()->playInterfaceSound("bus_brake", true, 0.0f);
        else
            brakeSound = SoundManager::getInstance()->playInterfaceSound("brake_long", true, 0.0f);
    } else if (((brakeCause == 0 && (!brakes || wasAirborne)) || (brakeCause == 1 && controlMode != 3)) && brakePlaying) {
        stopSfx(brakeSound, brakeSoundStopping);
    }

    if (isAirborne() && !noLandingSound)
        wasAirborne = true;
    if (wasAirborne && hasAWheelDown()) {
        wasAirborne = false;
        SoundManager::getInstance()->play("env_car_impact_small", GetPosition(), false, true, 0.0f);
    }
    if (gear > 1)
        _adjustEnginePitch(gear);
    SoundManager *manager = SoundManager::getInstance();
    if ((getType() == VEHICLE_TANK_FIRST || getType() == VEHICLE_TANK_SECOND) && startAccelerating) {
        accelerationSound = manager->play("tank_accelerate", GetPosition(), false, true, 0.0f);
        startAccelerating = false;
    }
    if (manager->isSoundPlaying(accelerationSound))
        manager->setSourcePos(accelerationSound, GetPosition());
    if (type == VEHICLE_BUS && startReleasingAir) {
        SoundManager::getInstance()->play("env_bus_brake_air", GetPosition(), false, true, 0.0f);
        startReleasingAir = false;
    }
}
