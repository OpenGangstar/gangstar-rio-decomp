// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=2160
// Airplane::UpdatePhysic, apart from Airplane.cpp because of its flags.
// The inlining limits are fitted stand-ins: they mark the point where the original stops expanding small functions, and only the
// matching bytes support them. With 2130 or 2200 in place of 2160 the size is wrong.
//
// The compiler orders cold blocks by estimated frequency, and a call directly behind a test lowers the estimate of that branch.
//
// Some spellings decide the operand order of compares, sums and products, because GCC numbers its temporaries with numbers that earlier
// passes freed, and each repeated read or local moves that list: the wheel that the loop over the trails takes by reference, frontSlip and
// rearSlip in the drift, drag.Set(), the motion that starts as zero, and degToRad().

// A stand-in: `used` keeps the separate copies of three inline functions of the body, see Airplane.h. Their calls stay as in retail
// only with them.
#define AIRPLANE_KEEP_COPY __attribute__((used))
#include "Airplane.h"

extern "C" float fabsf(float value);
extern "C" double fabs(double value);
extern "C" double pow(double base, double exponent);

extern float g_planeZRollForce;
extern float g_planeXYFallForce;
extern float g_planeZFallForce;
extern float g_planeThrottleZForceScaler;
extern float g_planeMaxPosZVelocity;
extern float g_planeMaxNegZVelocity;
extern float g_planeRollCapScaler;
extern float g_planeSafeGroundLanding;
extern float g_planeFatalGroundLanding;
extern float g_planeSafeWaterLanding;
extern float g_planeFatalWaterLanding;

namespace glitch {
namespace core {
inline float reciprocal_squareroot(float value) { return 1.0f / sqrtf(value); }

template <class T> inline vector3d<T> &vector3d<T>::normalize()
{
    const T length = X * X + Y * Y + Z * Z;
    if (length == 0)
        return *this;
    return *this *= reciprocal_squareroot(length);
}
}
}

// Stand-ins: this and the other explicit instances below keep small functions as calls, as retail has them.
template vector3df vector3df::operator-(const vector3df &) const;

template <class T> inline T b2Min(T a, T b) { return a < b ? a : b; }
template <class T> inline T b2Max(T a, T b) { return a > b ? a : b; }
template <class T> inline T b2Clamp(T a, T low, T high) { return b2Max(low, b2Min(a, high)); }

template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
static const float DEGTORAD = 3.14159265359f / 180.0f;
static const float PI = 3.14159265359f;
static const float KMH = 1.0f / 3.6f; // converts to metres per second

static inline float powf(float base, float exponent) { return pow(base, exponent); }

// The steering is less sensitive to small input.
static inline float steeringCurve(float amount)
{
    if (amount == 0.0f)
        return 0.0f;
    if (amount == 1.0f)
        return 1.0f;
    return powf(amount, 1.618034f);
}

template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator-() const;
template glitch::core::vector3d<float> &glitch::core::vector3d<float>::operator/=(float);

// The first entry of the ground belongs to the body, the others to the wheels.
static inline PhysicInfo &getMaterial(PhysicAttributes *attributes, int index) { return attributes->ground[index]; }

template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator+(const glitch::core::vector3d<float> &) const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator/(float) const;

// The name is inferred. Retail tests the vehicle type out of line: the accessor makes the front end keep the result of the whole
// condition in a bool.
static inline int getType(const Airplane *airplane) { return airplane->vehicleType; }

static inline float degToRad(float degrees) { return degrees * DEGTORAD; }

// The name is inferred. The order of the two returns decides the order of blocks.
static inline Character *getDriverOf(const Airplane *airplane)
{
    if (airplane->driverCount <= 0)
        return 0;
    return airplane->drivers[0];
}

// The name is inferred.
static inline bool isAccelerating(const Airplane *airplane)
{
    return airplane->unknown_094 != 0.0f || airplane->unknown_524 != 0.0f;
}

// Moves the airplane for one physics step, as Car::UpdatePhysic does for a car.
void Airplane::UpdatePhysic(float elapsed)
{
    unknown_81c = elapsed;
    if (!((wheels[0].unknown_24.Z < 0.0f && wheels[3].unknown_24.Z < 0.0f && wheels[1].unknown_24.Z > 0.0f && wheels[2].unknown_24.Z > 0.0f)
          || (wheels[1].unknown_24.Z < 0.0f && wheels[2].unknown_24.Z < 0.0f && wheels[0].unknown_24.Z > 0.0f && wheels[3].unknown_24.Z > 0.0f)
          || (wheels[0].unknown_24.Z < 0.0f && wheels[2].unknown_24.Z < 0.0f && wheels[3].unknown_24.Z > 0.0f && wheels[1].unknown_24.Z > 0.0f)
          || (wheels[1].unknown_24.Z < 0.0f && wheels[3].unknown_24.Z < 0.0f && wheels[2].unknown_24.Z > 0.0f && wheels[0].unknown_24.Z > 0.0f)
          || !(speed > 0.01f))
        || unknown_6d4 > 0.0f) {
        unknown_6d4 += elapsed * -1000.0f;
        if (unknown_6d4 < 0.0f)
            unknown_6d4 = 0.0f;
        for (int i = 0; i < wheelCount; ++i)
            sceneNode->getAbsoluteTransformation().transformVect(wheels[i].position, wheels[i].offset);
    }

    if (!getDriverOf(this) || unknown_5dc <= 0) {
        unknown_54e = true;
        unknown_524 = 0.0f;
        unknown_510 = 0.0f;
        unknown_52c = 0.0f;
        unknown_094 = 0.0f;
    } else {
        if (engineState == 1 || engineState == 3) {
            float scale;
            if (engineState != 1)
                scale = 0.0f;
            else
                scale = propellerSpeed / 0.03f;
            unknown_094 *= scale;
            unknown_510 *= scale;
            unknown_524 *= scale;
        }
    }

    // The wheels resist sideways movement.
    const b2Vec2 heading(cosf(steeringAngle), sinf(steeringAngle));
    b2Vec2 frontImpulse = b2Mul(body->GetRotation(), heading);
    b2Vec2 rearImpulse = body->GetRotation().col1;
    const b2Vec2 frontVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
               (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f));
    const b2Vec2 rearVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
               (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f));
    if (getDriverOf(this) && !getDriverOf(this)->isCurrentPlayer()) {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 1.5f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    } else {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.375f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    }

    if (getDriverOf(this) && !isAirborne()) {
        if (getDriverOf(this)->isCurrentPlayer()) {
            // The airplane drifts when the side force of the rear axle exceeds the threshold.
            const float weight = mass;
            const float rearGrip = driftRearGrip;
            const float threshold = skidThreshold;
            const float inverse = 1000.0f / weight;
            const float energy = inverse * b2Dot(rearImpulse, rearImpulse);
            const float measure = inverse * energy;
            if (driftAmount > 0.0f) {
                driftAmount += elapsed;
                if (driftAmount > 1.0f)
                    driftAmount = 1.0f;
                const float friction = weight * 0.3f / 1000.0f;
                const float frontSlip = driftAmount;
                frontImpulse *= 1.0f - frontSlip + friction * frontSlip;
                const float rearFriction = rearGrip * friction;
                const float rearSlip = driftAmount;
                rearImpulse *= 1.0f - rearSlip + rearFriction * rearSlip;
                const float stopLimit = threshold * 15000.0f;
                if (measure < stopLimit) {
                    driftAmount = 0.0f;
                    if (getDriverOf(this) == Player::s_player)
                        Player::s_player->driftFinished();
                }
            } else {
                const float skidLimit = threshold * 20000.0f;
                const float slideLimit = threshold * 5000.0f;
                if (measure > skidLimit || (measure > slideLimit && (soundFlags & 2)))
                    driftAmount = soundFlags & 2 ? 1.0f : 0.5f;
            }
        }
    }

    vector3df rotation(0.0f, 0.0f, 0.0f);
    sceneNode.get()->getRotation().toEulerDegree(rotation);
    rotation *= DEGTORAD;
    float pitch = rotation.X;
    float roll = rotation.Y;
    if (pitch > PI)
        pitch -= 2.0f * PI;
    if (roll > PI)
        roll -= 2.0f * PI;

    const float speedRatio = glitch::core::clamp(body->GetLinearVelocity().Length() / unknown_82c, 0.0f, 1.0f);
    if (speedRatio < 1.0f)
        unknown_960 = true;
    else if (speedRatio >= 1.0f && isAccelerating(this))
        unknown_960 = false;

    const float pitchRatio = fabsf(pitch) / (0.5f * PI);
    const float rollRatio = fabsf(roll) / (0.5f * PI);
    const float rollForce = rollRatio * g_planeZRollForce;

    b2Vec2 drag;
    drag.Set(0.0f, 0.0f);
    if (unknown_54e && speed > 0.5f) {
        const b2Vec2 current = body->GetLinearVelocityFromWorldPoint(
            b2Vec2((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
                   (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f));
        drag = current;
    }
    const float length = drag.Length();
    if (length != 0.0f) {
        drag *= dragFactor / length;
        if (!isAirborne())
            drag *= 2.0f;
    }

    const vector3df position = GetPosition();
    const float waterHeight = physicAttributes->GetWaterHeight(position);
    const bool inWater = waterHeight > position.Z;
    const bool diving = pitch > 0.0f;
    float forwardFall = 0.0f;
    float verticalFall = 0.0f;
    if (diving) {
        if (isAirborne() && !inWater) {
            forwardFall = pitchRatio * g_planeXYFallForce;
            verticalFall = pitchRatio * -g_planeZFallForce;
        }
    }
    driveForce = -body->GetRotation().col2;
    driveForce *= forwardFall + (1.0f - pitchRatio) * thrust;
    float direction = 0.0f;
    if (diving && thrust > 0.0f)
        direction = -1.0f;
    else if (thrust > 0.0f)
        direction = 1.0f;
    const float climb = direction * thrust * pitchRatio / g_planeThrottleZForceScaler;

    vector3df normal = (physicAttributes->ground[1].normal + physicAttributes->ground[2].normal
                        + physicAttributes->ground[3].normal + physicAttributes->ground[4].normal) / 4.0f;
    normal.normalize();

    if (!(unknown_0fc & 1)) {
        if (!(soundFlags & 0x20)) {
            const float healthRatio = static_cast<float>(unknown_5dc) / static_cast<float>(maximumHealth);
            float maximum;
            if (healthRatio > 0.3f)
                maximum = maxSpeed;
            else if (healthRatio < 0.15f)
                maximum = maxSpeed * 0.15f * 2.0f;
            else
                maximum = healthRatio * maxSpeed * 2.0f;
            if ((soundFlags & 0x10000000) && Player::s_player->getVehicle()) {
                maximum = static_cast<float>(static_cast<double>(maximum) * (static_cast<double>(unknown_510) * -0.7 + 1.0));
                const vector3df difference = Player::s_player->getVehicle()->GetPosition() - GetPosition();
                maximum += maximum * glitch::core::clamp(GetFront().dotProduct(difference) / 1500.0f, -1.0f, 1.0f) * 0.8f;
            }
            const b2Vec2 rearPoint((wheels[2].position.X + wheels[3].position.X) * 0.5f / 100.0f,
                                   (wheels[2].position.Y + wheels[3].position.Y) * 0.5f / 100.0f);
            const b2Vec2 frontPoint((wheels[0].position.X + wheels[1].position.X) * 0.5f / 100.0f,
                                    (wheels[0].position.Y + wheels[1].position.Y) * 0.5f / 100.0f);
            unknown_4f4 = false;
            if (physicAttributes->ground->IsCurrentMaterialID(6)) {
                const float height = GetPosition().Z;
                if (inWater && vehicleType == 286) {
                    // The deeper the airplane sinks, the stronger the drag and the weaker the engine.
                    const float depth = height - waterHeight;
                    const bool airborne = isAirborne();
                    float ratio;
                    if (depth < -150.0f || airborne) {
                        unknown_4f4 = true;
                        ratio = 1.0f;
                    } else {
                        ratio = depth / -150.0f;
                    }
                    drag = body->GetLinearVelocityFromWorldPoint(rearPoint);
                    const float length = drag.Length();
                    if (length > 0.0f)
                        drag *= ratio * dragFactor * 5.0f / length;
                    maximum *= 1.0f - ratio;
                }
            }
            const bool open = physicAttributes && !physicAttributes->blocked;
            if (open) {
                const float speedSQ = b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity());
                const float limitSQ = getTargetSpeed() * getTargetSpeed();
                if (speedSQ > limitSQ)
                    body->SetLinearVelocity(limitSQ / speedSQ * body->GetLinearVelocity());
                else if (speedSQ != limitSQ) {
                    b2Vec2 force;
                    if (speed < maximum)
                        force = driveForce;
                    else
                        force.Set(0.0f, 0.0f);
                    body->ApplyForce(force - drag, rearPoint);
                }
                body->ApplyLinearImpulse(rearImpulse, rearPoint);
                body->ApplyLinearImpulse(frontImpulse, frontPoint);
            } else if (!unknown_4f4 || getType(this) != 286) {
                // Against a wall: only a force that leads away from it is applied.
                vector3df wall = physicAttributes->ground->ceilingNormal;
                if (-wall.Z > physicAttributes->ground->normal.Z)
                    wall = physicAttributes->ground->normal;
                const vector3df force(driveForce.x, driveForce.y, 0.0f);
                const b2Vec2 velocity = body->GetLinearVelocity();
                // Zeroed first, and Y before X: this decides operand orders here and at 0x83c.
                vector3df motion(0.0f, 0.0f, 0.0f);
                motion.Y = velocity.y;
                motion.X = velocity.x;
                wall.Z = 0.0f;
                wall.normalize();
                const float forceIntoWall = force.dotProduct(wall);
                const float motionIntoWall = motion.dotProduct(wall);
                if (forceIntoWall < 0.0f || motionIntoWall < 0.0f) {
                    body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
                    body->SetAngularVelocity(0.0f);
                    for (int i = 0; i < wheelCount; ++i)
                        wheels[i].speed = 0.0f;
                    linearVelocity = vector3df(0.0f, 0.0f, 0.0f);
                    previousVelocity = vector3df(0.0f, 0.0f, 0.0f);
                } else {
                    body->ApplyForce(b2Vec2(force.X, force.Y), rearPoint);
                }
                physicAttributes->blocked = false;
            }
        }
    }

    if (unknown_0fc & 1) {
        int contacts = 0;
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].onGround || wheels[i].unknown_24.X < 0.0f)
                ++contacts;
        }
        const float grip = contacts * 0.25f;
        const float linearFactor = b2Clamp(1.0f - elapsed * grip * 1.5f, 0.0f, 1.0f);
        const float angularFactor = b2Clamp(1.0f - elapsed * grip * 1.5f, 0.0f, 1.0f);
        const b2Vec2 current = body->GetLinearVelocity();
        body->SetLinearVelocity(linearFactor * current);
        body->SetAngularVelocity(body->GetAngularVelocity() * angularFactor);
        if (b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity()) + body->GetAngularVelocity() < 0.001f) {
            Stop();
            unknown_0fc = 0;
        }
    }

    // Steep ground pushes the airplane away.
    int steepWheels = 0;
    b2Vec2 push(0.0f, 0.0f);
    int i = 0;
    while (i < wheelCount) {
        ++i; // the first entry of the ground belongs to the body
        const float slope = physicAttributes->ground[i].normal.Z;
        if (slope < 0.766f && wheels[i - 1].onGround) {
            if (!physicAttributes->ground[i].IsCurrentMaterialID(7) && !physicAttributes->ground[i].IsCurrentMaterialID(0)) {
                const vector3df &surface = physicAttributes->ground[i].normal;
                push += (0.766f - slope) / (0.766f - 0.342f) * b2Vec2(surface.X, surface.Y);
                ++steepWheels;
            }
        }
    }
    if (steepWheels > 0) {
        const b2Vec2 motion = body->GetLinearVelocity();
        body->SetLinearVelocity(motion + 1.0f / steepWheels * push);
    }

    // The airplane turns back at the edge of the world.
    const float overX = fabsf(GetPosition().X) - 94000.0f;
    const float overY = fabsf(GetPosition().Y) - 94000.0f;
    // The test of `turning` behind this block is fitted: GCC removes it, because each path already knows the value. It gives the blocks
    // the frequencies that retail's order and registers need; the plain conditions give 8,468 bytes. The original form is unknown.
    vector3df place;
    bool turning;
    if (overX > 0.0f) {
        turning = fabsf(GetPosition().X) - 98000.0 < 0.0;
        if (turning)
            place = GetPosition();
    } else {
        turning = false;
    }
    if (turning) {
        vector3df inward = -place;
        inward.normalize();
        const b2Vec2 push(overX * inward.X / 1000.0f, overX * inward.Y / 1000.0f);
        body->SetLinearVelocity(push + body->GetLinearVelocity());
    } else if (overY > 0.0f && fabsf(GetPosition().Y) - 98000.0 < 0.0) {
        vector3df inward = -GetPosition();
        inward.normalize();
        const b2Vec2 push(overY * inward.X / 1000.0f, overY * inward.Y / 1000.0f);
        body->SetLinearVelocity(push + body->GetLinearVelocity());
    }

    if (!(unknown_0fc & 1)) {
        const float steer = unknown_510;
        float angle;
        if (getDriverOf(this) && (getDriverOf(this)->isCurrentPlayer() || getDriverOf(this)->controlMode != 2)) {
            angle = steeringCurve(unknown_510) * degToRad(steeringLimit) * (unknown_50c ? 1.0f : -1.0f)
                * (1.0f - speed / maxSpeed * steeringSpeedFactor) * steeringScale;
        } else {
            const float limit = steeringLimit * DEGTORAD;
            angle = limit * steer * (unknown_50c ? 1.0f : -1.0f) * steeringScale;
        }
        steeringAngle = -angle;
    }

    const vector3df delta(linearVelocity.X - previousVelocity.X, linearVelocity.Y - previousVelocity.Y, linearVelocity.Z - previousVelocity.Z);
    float slope = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        if (physicAttributes) {
            const int index = i + 1; // the first entry of the ground belongs to the body
            slope = delta.dotProduct(-physicAttributes->ground[index].normal) * 100.0f * elapsed;
        }
        const float acceleration = elapsed * -1961.33f + slope;
        const float lift = climb - acceleration + verticalFall + rollForce;
        physicAttributes->GetWaterHeight(wheels[i].position);
        float cap = pitchRatio + rollRatio * g_planeRollCapScaler * 0.01f;
        cap = glitch::core::clamp(cap, 0.0f, 1.0f);
        const float slowest = g_planeMaxNegZVelocity * cap * KMH * 100.0f;
        const float fastest = pitchRatio * g_planeMaxPosZVelocity * KMH * 100.0f;
        const float speed = acceleration + wheels[i].speed + lift;
        wheels[i].speed = glitch::core::clamp(speed, slowest, fastest);
    }
    if ((wheels[0].unknown_24.Y < 0.0f && wheels[3].unknown_24.Y < 0.0f && wheels[1].unknown_24.Y > 0.0f && wheels[2].unknown_24.Y > 0.0f)
        || (wheels[1].unknown_24.Y < 0.0f && wheels[2].unknown_24.Y < 0.0f && wheels[0].unknown_24.Y > 0.0f && wheels[3].unknown_24.Y > 0.0f)) {
        for (int i = 0; i < wheelCount; ++i)
            wheels[i].speed = 0.0f;
    }
    if (wheels[0].unknown_24.Y < 0.0f && wheels[2].unknown_24.Y < 0.0f && wheels[3].unknown_24.Y > 0.0f && wheels[1].unknown_24.Y > 0.0f)
        wheels[3].speed = wheels[1].speed = 0.0f;
    if (wheels[1].unknown_24.Y < 0.0f && wheels[3].unknown_24.Y < 0.0f && wheels[2].unknown_24.Y > 0.0f && wheels[0].unknown_24.Y > 0.0f)
        wheels[2].speed = wheels[0].speed = 0.0f;

    groundHeight = physicAttributes->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, 0.0f);
    bool damaged = false;
    float fall = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        VehicleWheel &wheel = wheels[i];
        wheel.unknown_24.X = wheel.onGround && getMaterial(physicAttributes, i + 1).triangle != -1
            ? physicAttributes->GetHeight(wheel.position, getBoundingBox().getExtent().Z, i + 1, 0.0f)
            : physicAttributes->GetHeightFrom(0, getBoundingBox().getExtent().Z, wheel.position, i + 1);
        wheel.unknown_24.Y = (wheel.unknown_24.X - wheel.position.Z) * getMaterial(physicAttributes, i + 1).normal.Z;
        wheel.unknown_24.Y = glitch::core::clamp(wheel.unknown_24.Y, -suspensionDown, suspensionUp);
        const bool moving = wheel.position.Z < 20000.0f || wheel.speed < 0.0f;
        if (moving) {
            wheel.position.Z += elapsed * wheel.speed;
        } else {
            wheel.position.Z = 20000.0f;
            wheel.speed = 0.0f;
        }
        const float water = physicAttributes->GetWaterHeight(wheels[i].position) + waterOffset;
        if (wheel.position.Z < water) {
            wheel.position.Z = water;
            if (physicAttributes)
                fall = (-physicAttributes->ground->normal).dotProduct(linearVelocity) * 100.0f;
            wheel.speed = fall;
            const vector3df surface = physicAttributes->ground->normal;
            const float impact = fabsf(surface.dotProduct((GetPosition() - previousPosition) * 1000.0f / static_cast<unsigned int>(GS3DStuff::s_dt)));
            if (!hasWaterSound && !damaged) {
                const float safe = g_planeSafeWaterLanding * KMH * 100.0f;
                if (safe <= impact) {
                    const float fatal = g_planeFatalWaterLanding * KMH * 100.0f;
                    applyDamage(glitch::core::clamp(static_cast<int>((impact - safe) / (fatal - safe) * 100.0f), 0, 100), 13, 0, -1);
                    damaged = true;
                }
            }
        } else if (wheel.position.Z < wheel.unknown_24.X) {
            wheel.position.Z = wheel.unknown_24.X;
            if (physicAttributes)
                fall = (-physicAttributes->ground->normal).dotProduct(linearVelocity) * 100.0f;
            wheel.speed = fall;
            const vector3df surface = physicAttributes->ground->normal;
            const float impact = fabsf(surface.dotProduct((GetPosition() - previousPosition) * 1000.0f / static_cast<unsigned int>(GS3DStuff::s_dt)));
            if (!damaged) {
                const float fatal = g_planeFatalGroundLanding * KMH * 100.0f;
                if (fatal <= impact) {
                    const float safe = g_planeSafeGroundLanding * KMH * 100.0f;
                    applyDamage(glitch::core::clamp(static_cast<int>((impact - safe) / (fatal - safe) * 100.0f), 0, 100), 13, 0, -1);
                    damaged = true;
                }
            }
        } else {
            if (wheel.position.Z + getBoundingBox().getExtent().Z > getMaterial(physicAttributes, i + 1).ceiling) {
                wheel.position.Z = getMaterial(physicAttributes, i + 1).ceiling - getBoundingBox().getExtent().Z;
                const float safe = g_planeSafeGroundLanding * KMH * 100.0f;
                const float fatal = g_planeFatalGroundLanding * KMH * 100.0f;
                applyDamage(glitch::core::clamp(static_cast<int>((-fabs(wheel.speed) - safe) / (fatal - safe) * 100.0), 0, 100), 13, 0, -1);
                damaged = true;
            }
        }
        wheel.onGround = false;
        if (wheel.position.Z <= wheel.unknown_24.X + 5.0f)
            wheel.onGround = true;
        wheel.unknown_24.Z = wheel.unknown_24.Y;
    }

    HandleLights(elapsed);
    if (!shouldLeaveWheelTrail()) {
        for (int i = 0; i < wheelCount; ++i) {
            VehicleWheel &wheel = wheels[i];
            if (wheel.unknown_44)
                wheel.unknown_44->restart = true;
        }
    }
    if (unknown_524 == 0.0f && unknown_52c == 0.0f && unknown_510 == 0.0f)
        body->SetAngularVelocity(_accelerateVelocity(body->GetAngularVelocity(), 0.0f, 0.2f, elapsed));
    noLandingSound = false;
}
