// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partly adapted from the Miami Vindication reconstruction of the same class.
#include "Boat.h"

class DataStream {
public:
    int ReadInt();
    bool ReadBoolean();
};

class PhysicInfo {
public:
    bool IsCurrentMaterialID(int material);
};

class PhysicAttributes {
public:
    enum { MATERIAL_WATER = 6 };

    float GetWaterHeight(const glitch::core::vector3d<float> &position);

    unsigned char unknown_00[148];
    PhysicInfo *infos;
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void manage(int pool, LevelObject *object, int unknown);
    void drop(int pool, glitch::scene::ISceneNode *node);
};

class SoundManager {
public:
    static SoundManager *getInstance();
    // Unnamed in retail.
    vox::EmitterHandle play(const char *name, const glitch::core::vector3d<float> &position, bool loop, bool unknown, float fade);
};

inline void Structs::Boat::Read(DataStream &stream)
{
    Vehicle::Read(stream);
    unknown_168 = stream.ReadInt();
    unknown_16c = stream.ReadBoolean();
    maximumPropellerSpeed = stream.ReadInt();
    unknown_174 = stream.ReadInt();
}

static inline void accumulate(glitch::core::vector3d<float> &sum, const glitch::core::vector3d<float> &value)
{
    sum.X += value.X;
    sum.Y += value.Y;
    sum.Z += value.Z;
}

static inline glitch::core::vector3d<float> quotient(glitch::core::vector3d<float> vector, float divisor)
{
    const float inverse = 1.0f / divisor;
    vector.X *= inverse;
    vector.Y *= inverse;
    vector.Z *= inverse;
    return vector;
}

static inline float dotProduct(const glitch::core::vector3d<float> &a, const glitch::core::vector3d<float> &b)
{
    return a.X * b.X + a.Y * b.Y + a.Z * b.Z;
}

static inline float clamp(float value, float low, float high)
{
    return value > high ? high : value < low ? low : value;
}

Boat *Boat::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Boat(unknown);
}

Boat *Boat::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Boat data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

Boat *Boat::NewAndLoad(const Structs::Boat &data, bool unknown)
{
    Boat *boat = New(unknown);
    boat->Load(data);
    boat->WarmUp();
    return boat;
}

void Boat::initDynamicHeight()
{
    float total = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        wheels[i].position.Z = physics->GetWaterHeight(wheels[i].position);
        total += wheels[i].position.Z;
    }
    glitch::core::vector3d<float> position = GetPosition();
    position.Z = total / wheelCount;
    SetPosition(position);
}

void Boat::WarmUp()
{
    LevelObject::WarmUp();
    if (hasNodePool())
        SceneNodeManager::getInstance()->manage(getNodePoolID(), this, 33);
}

void Boat::dropSceneNode()
{
    Vehicle::dropSceneNode();
    hullNode = 0;
    waterNode = 0;
    propellerNode = 0;
    SceneNodeManager *manager = SceneNodeManager::getInstance();
    if (wakeParents[0])
        manager->drop(wakePool, wakeNodes[0]);
    if (wakeParents[1])
        manager->drop(wakePool, wakeNodes[1]);
    if (beaconNode)
        manager->drop(beaconPool, beaconNode);
    wakeParents[0] = 0;
    wakeParents[1] = 0;
    beaconNode = 0;
    wakeNodes[0] = 0;
    wakeNodes[1] = 0;
}

void Boat::Load(const Structs::Boat &data)
{
    Vehicle::Load(data);
    unknown_83c = data.unknown_16c;
    unknown_87c = data.maximumPropellerSpeed;
}

void Boat::init()
{
    Vehicle::init();
    unknown_795 = true;
}

// Places the four contact points around the hull.
inline void Boat::placeWheels()
{
    VehicleWheel *const wheel = wheels;
    if (wheel[0].node) {
        VehicleWheel &frontLeft = wheel[0];
        VehicleWheel &frontRight = wheel[1];
        VehicleWheel &rearLeft = wheel[2];
        VehicleWheel &rearRight = wheel[3];
        const glitch::core::vector3d<float> front = frontLeft.node->getPosition();
        frontLeft.offset = glitch::core::vector3d<float>(50.0f, front.Y, 30.0f);
        frontRight.offset = glitch::core::vector3d<float>(-50.0f, front.Y, 30.0f);
        const glitch::core::vector3d<float> rear = wheels[2].node->getPosition();
        const glitch::core::vector3d<float> left(50.0f, rear.Y, 30.0f);
        const glitch::core::vector3d<float> right(-50.0f, rear.Y, 30.0f);
        rearLeft.offset = left;
        rearRight.offset = right;
        glitch::core::vector3d<float> sum = frontLeft.offset;
        accumulate(sum, frontRight.offset);
        accumulate(sum, rearLeft.offset);
        accumulate(sum, rearRight.offset);
        bodyOffset = quotient(sum, static_cast<float>(wheelCount));
    }
}

void Boat::CreateWheels(Box2DUserInfo *)
{
    placeWheels();
}

void Boat::ResetBodyPosition()
{
    if (!isEnabled())
        return;
    glitch::core::vector3d<float> rotation;
    GetRotation().toEulerDegree(rotation);
    b2Body *const currentBody = body;
    const float height = GetPosition().Z / 100.0f;
    const glitch::core::CMatrix4<float> &transformation = sceneNode->getAbsoluteTransformation();
    const glitch::core::vector3d<float> axis(transformation[8], transformation[9], transformation[10]);
    currentBody->SetTransformZ(height, &axis.X);
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), rotation.Z * 0.017453292f);
    resetPreviousPos();
    placeWheels();
    resetDistance = 1000.0f;
}

void Boat::playDriveSfx(unsigned int gear)
{
    if (!(driveFlags & 0x10) || !isPlayerInCar())
        return;
    if (isAirborne() && !unknown_544)
        wasAirborne = true;
    if (wasAirborne && hasAWheelDown()) {
        wasAirborne = false;
        SoundManager::getInstance()->play("env_boat_impact_small", GetPosition(), false, true, 0.0f);
    }
    if (gear > 1)
        _adjustEnginePitch(gear);
}

void Boat::respondToCollision(const glitch::core::vector3d<float> &normal, float force)
{
    const glitch::core::vector3d<float> frontVector = GetFront();
    const float forward = dotProduct(quotient(normal, force), frontVector);
    const glitch::core::vector3d<float> sideVector = GetRight();
    const float side = dotProduct(normal * (1.0f / force), sideVector);
    {
        VehicleWheel &wheel = wheels[0];
        const float spin = wheel.unknown_30;
        wheel.unknown_30 = spin + clamp((side - forward) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel &wheel = wheels[1];
        const float spin = wheel.unknown_30;
        wheel.unknown_30 = spin + clamp((-forward - side) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel &wheel = wheels[2];
        const float spin = wheel.unknown_30;
        wheel.unknown_30 = spin + clamp((forward + side) * force * 15.0f, 0.0f, 700.0f);
    }
    {
        VehicleWheel &wheel = wheels[3];
        const float spin = wheel.unknown_30;
        wheel.unknown_30 = spin + clamp((forward - side) * force * 15.0f, 0.0f, 700.0f);
    }
    wheels[0].isOnGround = false;
    wheels[1].isOnGround = false;
    wheels[2].isOnGround = false;
    wheels[3].isOnGround = false;
}

void Boat::startDriving()
{
    if (propellerNode)
        propellerState = PROPELLER_STARTING;
    Vehicle::startDriving();
}

void Boat::stopDriving()
{
    if (propellerNode)
        propellerState = PROPELLER_STOPPING;
    Vehicle::stopDriving();
}

int Boat::getProperty(int property) const
{
    if (property == 168)
        return !physics->infos->IsCurrentMaterialID(PhysicAttributes::MATERIAL_WATER) && getSpeed() <= 1.0f;
    return Vehicle::getProperty(property);
}

bool Boat::isAlive() const
{
    return LevelObject::isAlive() && !unknown_791 && !unknown_374 && !getProperty(168);
}

GameObjectType::Enum Boat::sType = GameObjectType::BOAT;
