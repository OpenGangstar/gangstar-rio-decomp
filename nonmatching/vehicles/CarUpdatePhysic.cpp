// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector  --param large-unit-insns=3085 --param inline-unit-growth=0
// Not matching: 9,988 of 9,940 bytes, 1,608 differing words. All parts of the function are written. The first
// difference is the frame size (644 against 668 bytes) and the register for the wheel index conversion at +0x90;
// the ratio timer (+0x61c) and the cold blocks after +0xc1c are ordered differently. The inlining limits
// are fitted to the point where the original stops expanding b2Body functions and vector normalisation.
// Car::stepPhysic must stay in this file: with a second caller, the compiler expands intrusive_ptr::operator-> late.
#include "CarUpdatePhysicState.h"

extern float g_turning;
extern float g_frontRearRatio;
extern float g_frontRearRatioBreaking;
extern float g_frontRearRatioBreakingReturnTime;

class JumpParentMarker {
public:
    static bool s_isInSlowMotion;
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

class InGameTextLayout {
public:
    void setReputationGainTextLong(const char *text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordWheelie(int distance);
    void recordStoppie(int distance);

private:
    unsigned char unknown_00[64];
};

namespace glitch {
namespace core {
template <class T> inline vector3d<T> &vector3d<T>::normalize()
{
    T length = X * X + Y * Y + Z * Z;
    if (length == T(0))
        return *this;
    length = T(1) / sqrtf(length);
    X *= length;
    Y *= length;
    Z *= length;
    return *this;
}
}
}

static float s_frontRearRatioTimer;
static float s_driftFinishedTimer;

template<class T> static inline T max_(const T &a, const T &b) { return a < b ? b : a; }

static inline float degToRad(float degrees) { return degrees * glitch::core::DEGTORAD; }

// Response curve of the player's steering input.
static inline float steeringCurve(float amount)
{
    if (amount == 0.0f)
        return 0.0f;
    if (amount == 1.0f)
        return 1.0f;
    return pow(amount, 1.618034f);
}

void Car::UpdatePhysic(float dt)
{
    float turning = this->turning;
    const unsigned int ownMass = this->mass;
    float mass;
    if (g_overrideCarSpecs && getDriver() && getDriver()->isCurrentPlayer()) {
        mass = g_mass;
        turning = g_turning;
    } else {
        mass = ownMass;
    }
    timeStep = dt;
    if (!((wheels[0].previousHeight < 0.0f && wheels[3].previousHeight < 0.0f && wheels[1].previousHeight > 0.0f && wheels[2].previousHeight > 0.0f)
            || (wheels[1].previousHeight < 0.0f && wheels[2].previousHeight < 0.0f && wheels[0].previousHeight > 0.0f && wheels[3].previousHeight > 0.0f)
            || (wheels[0].previousHeight < 0.0f && wheels[2].previousHeight < 0.0f && wheels[3].previousHeight > 0.0f && wheels[1].previousHeight > 0.0f)
            || (wheels[1].previousHeight < 0.0f && wheels[3].previousHeight < 0.0f && wheels[2].previousHeight > 0.0f && wheels[0].previousHeight > 0.0f)
            || !(speed > 0.01f))
        || resetDistance > 0.0f) {
        resetDistance += dt * -1000.0f;
        if (resetDistance < 0.0f)
            resetDistance = 0.0f;
        for (int i = 0; i < wheelCount; ++i)
            sceneNode->getRelativeTransformation().transformVect(wheels[i].wheelPosition, wheels[i].position);
    }
    if (!getDriver()) {
        accelerationAmount = 0.0f;
        turnIntensity = 0.0f;
        brakeScale = 0.0f;
        unknown_514 = 0.0f;
    } else {
        _handleDriverLean();
    }
    _handleBurnoutTrigger(wheels[2].skidding && wheels[3].skidding,
        b2Vec2((wheels[0].node->getAbsolutePosition().X + wheels[1].node->getAbsolutePosition().X) * 0.5f / 100.0f,
               (wheels[0].node->getAbsolutePosition().Y + wheels[1].node->getAbsolutePosition().Y) * 0.5f / 100.0f));

    b2Vec2 drag;
    const b2Vec2 heading(cosf(steeringAngle), sinf(steeringAngle));
    b2Vec2 frontImpulse = b2Mul(body->R, heading);
    b2Vec2 rearImpulse = body->R.col1;
    const b2Vec2 frontVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[0].wheelPosition.X + wheels[1].wheelPosition.X) * 0.5f / 100.0f,
               (wheels[0].wheelPosition.Y + wheels[1].wheelPosition.Y) * 0.5f / 100.0f));
    const b2Vec2 rearVelocity = body->GetLinearVelocityFromWorldPoint(
        b2Vec2((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
               (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f));
    if (getDriver() && !getDriver()->isCurrentPlayer()) {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 1.5f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    } else {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 0.375f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    }

    if (getDriver() && getDriver()->isCurrentPlayer()) {
        // The rear axle loses grip while the player brakes and gets it back over the return time.
        const float returnTime = g_overrideCarSpecs ? g_frontRearRatioBreakingReturnTime : frontRearRatioReturnTime;
        if ((flags & 2) && getVelDirec() != 3)
            s_frontRearRatioTimer = returnTime;
        float breaking = 0.0f;
        if (s_frontRearRatioTimer > 0.0f) {
            breaking = s_frontRearRatioTimer / returnTime;
            s_frontRearRatioTimer -= dt;
            if (s_frontRearRatioTimer < 0.0f)
                s_frontRearRatioTimer = 0.0f;
        }
        const float grip = 1.0f - breaking;
        const float rearGrip = g_overrideCarSpecs
            ? grip * g_frontRearRatio + breaking * g_frontRearRatioBreaking
            : grip * frontRearRatio + breaking * frontRearRatioBreaking;

        // The car drifts when the side force of the rear axle exceeds the threshold.
        const float threshold = getSkidThreshold();
        const float inverse = 1000.0f / mass;
        const float energy = inverse * b2Dot(rearImpulse, rearImpulse);
        const float measure = inverse * energy;
        const float previousDrift = driftAmount;
        if (driftAmount > 0.0f) {
            driftAmount += dt;
            if (driftAmount > 1.0f)
                driftAmount = 1.0f;
            const float friction = mass * 0.3f / 1000.0f;
            frontImpulse *= 1.0f - driftAmount + friction * driftAmount;
            rearImpulse *= rearGrip * friction * driftAmount + (1.0f - driftAmount);
            const float stopLimit = threshold * 15000.0f;
            if (measure < stopLimit)
                driftAmount = 0.0f;
        } else {
            const float skidLimit = threshold * 20000.0f;
            const float slideLimit = threshold * 5000.0f;
            if (measure > skidLimit || (measure > slideLimit && (flags & 2)))
                driftAmount = flags & 2 ? 1.0f : 0.5f;
        }
        if (speed < minDriftSpeed && driftAmount > 0.0f)
            driftAmount = max_(driftAmount - dt, 0.0f);
        if (isAirborne())
            driftAmount = 0.0f;
        if (driftAmount <= 0.6f) {
            if (previousDrift > 0.6f) {
                s_driftFinishedTimer = 0.5f;
            } else if (s_driftFinishedTimer > 0.0f) {
                s_driftFinishedTimer -= dt;
                if (s_driftFinishedTimer < 0.0f)
                    Player::s_player->driftFinished();
            }
        }
        // Each smoke node plays its animation while its wheel skids on the ground.
        for (int i = 0; i < wheelCount; ++i) {
            if ((i == 0 || i == 1) && burningOut)
                continue;
            if (!wheels[i].smokeNode)
                continue;
            glitch::scene::ITimelineController *controller
                = wheels[i].smokeNode->getAnimators()->animator->getTimelineCtrl().px;
            if (controller) {
                if (!wheels[i].touching && wheels[i].skidding && (burningOut || speed >= skidSpeed)
                    && ((driftAmount != 0.0f && previousDrift == 0.0f) || burningOut || ((flags & 2) && controlMode == 1))) {
                    wheels[i].smokeNode->setVisible(true);
                    controller->setCurrentTime((controller->startTime + controller->endTime) * 0.5f);
                    controller->setSpeed(1.0f);
                    wheels[i].touching = true;
                } else if ((driftAmount == 0.0f && !((flags & 2) && controlMode == 1))
                    || !wheels[i].skidding || (speed < skidSpeed && !burningOut)) {
                    wheels[i].smokeNode->setVisible(false);
                    controller->setCurrentTime(controller->startTime);
                    controller->setSpeed(0.0f);
                    wheels[i].touching = false;
                }
            }
        }
    }

    if (engineOn && speed > 0.5f) {
        drag = body->GetLinearVelocityFromWorldPoint(
            b2Vec2((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                   (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f));
        const float length = drag.Length();
        if (length != 0.0f)
            drag *= dragFactor / length;
    } else {
        drag = b2Vec2(0.0f, 0.0f);
    }
    driveForce = -body->R.col2;
    driveForce *= 2.0f * brakeForce;

    glitch::core::vector3df normal = (physics->getMaterial(1).normal + physics->getMaterial(2).normal
        + physics->getMaterial(3).normal + physics->getMaterial(4).normal) / 4.0f;
    normal.normalize();

    if (!isEngineKept()) {
        if (!(flags & 0x20)) {
            const glitch::core::vector3df center = GetPosition();
            const float waterHeight = physics->GetWaterHeight(center);
            const bool inWater = waterHeight > center.Z;
            if (hasAWheelDown() || inWater) {
                const float healthRatio = (float)health / (float)maximumHealth;
                float maximum;
                if (healthRatio > 0.3f)
                    maximum = maxSpeed;
                else if (healthRatio < 0.15f)
                    maximum = maxSpeed * 0.15f * 2.0f;
                else
                    maximum = healthRatio * maxSpeed * 2.0f;
                if ((flags & 0x10000000) && Player::s_player->getVehicle()) {
                    maximum = (float)((double)maximum * ((double)turnIntensity * -0.7 + 1.0));
                    const glitch::core::vector3df difference = Player::s_player->getVehicle()->GetPosition() - GetPosition();
                    maximum += maximum * glitch::core::clamp(difference.dotProduct(GetFront()) / 1500.0f, -1.0f, 1.0f) * 0.8f;
                }
                const b2Vec2 rearPoint((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                    (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f);
                const b2Vec2 frontPoint((wheels[0].wheelPosition.X + wheels[1].wheelPosition.X) * 0.5f / 100.0f,
                    (wheels[0].wheelPosition.Y + wheels[1].wheelPosition.Y) * 0.5f / 100.0f);
                floating = false;
                if (physics->ground->IsCurrentMaterialID(6)) {
                    const float height = GetPosition().Z;
                    if (inWater) {
                        // The deeper the car sinks, the stronger the drag and the weaker the engine.
                        const float depth = height - waterHeight;
                        const bool airborne = isAirborne();
                        float ratio;
                        if (depth < -150.0f || airborne) {
                            floating = true;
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
                if (!burningOut) {
                    if (physics && !physics->isBlocked()) {
                        if (getDriver() && getDriver()->catchUpTarget) {
                            const float target = getDriver()->updateCatchUp(catchUpSpeed);
                            if (target >= 0.0f)
                                setTargetSpeed(target, true);
                        }
                        const float speedSQ = b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity());
                        const float limitSQ = getTargetSpeed() * getTargetSpeed();
                        if (speedSQ > limitSQ)
                            body->SetLinearVelocity(limitSQ / speedSQ * body->GetLinearVelocity());
                        else if (speedSQ != limitSQ) {
                            b2Vec2 force;
                            if (speed < maximum || ((flags & 2) && controlMode == 1))
                                force = driveForce;
                            else
                                force = b2Vec2(0.0f, 0.0f);
                            body->ApplyForce(force - drag, rearPoint);
                        }
                        body->ApplyLinearImpulse(rearImpulse, rearPoint);
                        body->ApplyLinearImpulse(frontImpulse, frontPoint);
                    } else {
                        // Against a wall: only a force that leads away from it is applied.
                        glitch::core::vector3df wall = physics->ground->wallNormal;
                        if (-wall.Z > physics->ground->normal.Z)
                            wall = physics->ground->normal;
                        const glitch::core::vector3df force(driveForce.x, driveForce.y, 0.0f);
                        const glitch::core::vector3df motion(body->GetLinearVelocity().x, body->GetLinearVelocity().y, 0.0f);
                        wall.Z = 0.0f;
                        wall.normalize();
                        if (!(force.dotProduct(wall) < 0.0f || motion.dotProduct(wall) < 0.0f)) {
                            body->ApplyForce(b2Vec2(force.X, force.Y), rearPoint);
                        } else {
                            body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
                            body->SetAngularVelocity(0.0f);
                            for (int i = 0; i < wheelCount; ++i)
                                wheels[i].spin = 0.0f;
                            velocity.set(0.0f, 0.0f, 0.0f);
                            previousVelocity.set(0.0f, 0.0f, 0.0f);
                        }
                        physics->blocked = false;
                    }
                } else {
                    // A burnout turns the car on the spot around its front axle.
                    driveForce = body->R.col2;
                    glitch::core::vector2df direction(driveForce.x, driveForce.y);
                    direction.rotateBy((turnRight ? -90.0f : 90.0f) * turnIntensity, glitch::core::vector2df(0.0f, 0.0f));
                    driveForce.x = direction.X;
                    driveForce.y = direction.Y;
                    if (engineOn && speed > 0.5f) {
                        drag = body->GetLinearVelocityFromWorldPoint(
                            b2Vec2((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                                   (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f));
                        const float length = drag.Length();
                        if (length != 0.0f)
                            drag *= 1000.0f / length;
                    } else {
                        drag = b2Vec2(0.0f, 0.0f);
                    }
                    driveForce *= dt * 5000.0f;
                    body->ApplyForce(driveForce - drag, rearPoint);
                    driftAmount = 1.0f;
                }
            }
        }
    }

    if (isEngineKept()) {
        int contacts = 0;
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].skidding || wheels[i].groundHeight < 0.0f)
                ++contacts;
        }
        const float grip = contacts * 0.25f;
        const float linearFactor = b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f);
        const float angularFactor = b2Clamp(1.0f - dt * grip * 1.5f, 0.0f, 1.0f);
        body->SetLinearVelocity(linearFactor * body->GetLinearVelocity());
        body->SetAngularVelocity(body->GetAngularVelocity() * angularFactor);
        if (b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity()) + body->GetAngularVelocity() < 0.001f) {
            Stop();
            unknown_fc = 0;
        }
    }

    // A steep slope pushes the car away.
    b2Vec2 push(0.0f, 0.0f);
    int steepWheels = 0;
    for (int i = 0; i < wheelCount; ++i) {
        const float slope = physics->getMaterial(i + 1).normal.Z;
        if (slope < 0.766f && wheels[i].skidding && !physics->getMaterial(i + 1).IsCurrentMaterialID(7)
            && !physics->getMaterial(i + 1).IsCurrentMaterialID(0)) {
            const float amount = (0.766f - slope) / 0.424f;
            push.x += amount * physics->getMaterial(i + 1).normal.X;
            push.y += amount * physics->getMaterial(i + 1).normal.Y;
            ++steepWheels;
        }
    }
    if (steepWheels)
        body->SetLinearVelocity(body->GetLinearVelocity() + 0.5f * push);

    // The border of the world pushes the car back.
    const float overX = fabsf(GetPosition().X) - 94000.0f;
    const float y = GetPosition().Y;
    if (overX > 0.0f && fabsf(GetPosition().X) - 98000.0 < 0.0) {
        glitch::core::vector3df direction = -GetPosition();
        direction.normalize();
        body->SetLinearVelocity(b2Vec2(overX * direction.X / 1000.0f, overX * direction.Y / 1000.0f) + body->GetLinearVelocity());
    } else {
        const float overY = fabsf(y) - 94000.0f;
        if (overY > 0.0f && fabsf(GetPosition().Y) - 98000.0 < 0.0) {
            glitch::core::vector3df direction = -GetPosition();
            direction.normalize();
            body->SetLinearVelocity(b2Vec2(overY * direction.X / 1000.0f, overY * direction.Y / 1000.0f) + body->GetLinearVelocity());
        }
    }

    if (!isEngineKept()) {
        float angle = 0.0f;
        if (getDriver()) {
            if (!getDriver()->isCurrentPlayer() && getDriver()->driveMode == 2) {
                // The driver steers towards the destination.
                Character *driver = getDriver();
                if (driver) {
                    glitch::core::vector3df target = driver->destination - GetPosition();
                    target.Z = 0.0f;
                    target.normalize();
                    glitch::core::vector3df heading = GetFront();
                    heading.Z = 0.0f;
                    heading.normalize();
                    angle = acos(glitch::core::clamp(heading.dotProduct(target), -1.0f, 1.0f));
                    angle = glitch::core::clamp(angle, -(turning * glitch::core::DEGTORAD), turning * glitch::core::DEGTORAD);
                    angle = (turnRight ? 1.0f : -1.0f) * angle;
                }
            } else {
                // The player's input follows a curve and loses effect with the speed.
                angle = steeringCurve(turnIntensity) * degToRad(turning) * (turnRight ? 1.0f : -1.0f)
                    * (1.0f - speed / maxSpeed * steeringSpeedFactor) * steeringScale;
            }
        }
        steeringAngle = -angle;
    }

    const glitch::core::vector3df delta = velocity - previousVelocity;
    float slope = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        if (physics)
            slope = delta.dotProduct(-physics->getMaterial(i + 1).normal) * 100.0f * dt;
        const float acceleration = dt * -1961.33f + slope;
        const float height = wheels[i].wheelPosition.Z;
        const float water = physics->GetWaterHeight(wheels[i].wheelPosition);
        float lift;
        if (height < water) {
            lift = -acceleration * (height - water) / floatHeight;
            if (fabsf(wheels[i].spin) > 0.0f) {
                const float damping = dt * 600.0f;
                if (wheels[i].spin > 0.0f)
                    wheels[i].spin -= damping;
                else
                    wheels[i].spin += damping;
            }
        } else {
            lift = 0.0f;
        }
        wheels[i].spin += acceleration + lift;
    }
    if ((wheels[0].height < 0.0f && wheels[3].height < 0.0f && wheels[1].height > 0.0f && wheels[2].height > 0.0f)
        || (wheels[1].height < 0.0f && wheels[2].height < 0.0f && wheels[0].height > 0.0f && wheels[3].height > 0.0f)) {
        for (int i = 0; i < wheelCount; ++i)
            wheels[i].spin = 0.0f;
    }
    if (wheels[0].height < 0.0f && wheels[2].height < 0.0f && wheels[3].height > 0.0f && wheels[1].height > 0.0f)
        wheels[3].spin = wheels[1].spin = 0.0f;
    if (wheels[1].height < 0.0f && wheels[3].height < 0.0f && wheels[2].height > 0.0f && wheels[0].height > 0.0f)
        wheels[2].spin = wheels[0].spin = 0.0f;

    groundHeight = physics->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, 0.0f);
    _handleWheelie(glitch::core::vector2df(wheels[0].wheelPosition.X - wheels[3].wheelPosition.X,
                       wheels[0].wheelPosition.Y - wheels[3].wheelPosition.Y),
        wheels[0].wheelPosition - wheels[3].wheelPosition);
    for (int i = 0; i < wheelCount; ++i) {
        WheelInfo &wheel = wheels[i];
        if (wheelieEnabled) {
            wheel.spin += dt * -1961.33f + slope;
            if (i == 2 || i == 3)
                wheel.spin -= dt * wheelieForce * wheelieRearRatio;
            else
                wheel.spin += dt * wheelieForce;
        }
        wheel.groundHeight = physics->GetHeight(wheel.wheelPosition, getBoundingBox().getExtent().Z, i + 1, 0.0f);
        wheel.height = (wheel.groundHeight - wheel.wheelPosition.Z) * physics->getMaterial(i + 1).normal.Z;
        wheel.height = glitch::core::clamp(wheel.height, -springLengthUnderWheel, springLengthOverWheel);
        wheel.wheelPosition.Z += dt * wheel.spin;
        if (wheel.skidding && wheel.spin < 0.0f)
            wheel.spin = (-physics->getMaterial(i + 1).normal).dotProduct(velocity) * 100.0f;
        const float floor = (unknown_368 && wheel.unknown_48 ? wheel.unknown_4c : 1.0f) + wheel.groundHeight;
        if (wheel.wheelPosition.Z <= floor) {
            wheel.wheelPosition.Z = floor;
            wheel.skidding = true;
        } else {
            const float ceiling = physics->getMaterial(i + 1).ceiling;
            if (wheel.wheelPosition.Z + getBoundingBox().getExtent().Z > ceiling) {
                wheel.wheelPosition.Z = ceiling - getBoundingBox().getExtent().Z;
                wheel.spin = 0.0f;
            }
            wheel.skidding = false;
        }
        const float stiffness = springStiffness * 1000.0f;
        const float acceleration = -stiffness * wheel.suspension / wheel.load
            - wheel.springVelocity * springDamping - 9.8f;
        wheel.springVelocity += dt * acceleration;
        wheel.suspension += dt * wheel.springVelocity;
        wheel.suspension -= wheel.height - wheel.previousHeight;
        wheel.suspension = glitch::core::clamp(wheel.suspension, -springLengthUnderWheel, springLengthOverWheel);
        wheel.previousHeight = wheel.height;
    }

    if (isAirborne()) {
        jumping = true;
    } else if (jumping) {
        jumping = false;
        if (hasDriver() && passengers[0] == Player::s_player && !JumpParentMarker::s_isInSlowMotion)
            Player::s_player->jumpFinished();
    }
    HandleLights(dt);
    if (!shouldLeaveWheelTrail()) {
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].trail)
                wheels[i].trail->restart = true;
        }
    }

    // Wheelies and stoppies of the player give reputation.
    if (wheelieEnabled && hasDriver() && passengers[0] == Player::s_player) {
        if (wheels[2].skidding && wheels[3].skidding && !wheels[0].skidding && !wheels[1].skidding) {
            const glitch::core::vector3df motion = velocity;
            wheelieDistance += motion.getLength() * dt;
        } else {
            if (wheelieDistance > 10.0f) {
                const int distance = static_cast<int>(wheelieDistance);
                const int gain = static_cast<int>(distance * 3 / 10.0f);
                Player *player = Player::s_player;
                player->setReputation(player->getReputation() + gain);
                char text[256];
                sprintf(text, Application::s_application->stringManager->getString(12825), distance, gain);
                if (MenuMgr::getInstance()->textLayout)
                    MenuMgr::getInstance()->textLayout->setReputationGainTextLong(text);
                AchievementManager::getInstance()->recordWheelie(static_cast<int>(wheelieDistance));
            }
            wheelieDistance = 0.0f;
        }
        if (!wheels[2].skidding && !wheels[3].skidding && wheels[0].skidding && wheels[1].skidding) {
            const glitch::core::vector3df motion = velocity;
            stoppieDistance += motion.getLength() * dt;
        } else {
            if (stoppieDistance > 10.0f) {
                const int distance = static_cast<int>(stoppieDistance);
                const int gain = static_cast<int>(distance * 6 / 10.0f);
                Player *player = Player::s_player;
                player->setReputation(player->getReputation() + gain);
                char text[256];
                sprintf(text, Application::s_application->stringManager->getString(12826), distance, gain);
                if (MenuMgr::getInstance()->textLayout)
                    MenuMgr::getInstance()->textLayout->setReputationGainTextLong(text);
                AchievementManager::getInstance()->recordStoppie(static_cast<int>(stoppieDistance));
            }
            stoppieDistance = 0.0f;
        }
    }
    if (accelerationAmount == 0.0f && brakeScale == 0.0f && turnIntensity == 0.0f)
        body->SetAngularVelocity(_accelerateVelocity(body->GetAngularVelocity(), 0.0f, 0.2f, dt));
    noLandingSound = false;
}

extern "C" int abs(int value);

// Places the scene node after a physics step: the position follows the body and the mean wheel
// height, the rotation follows the slope through the four wheels.
void Car::stepPhysic()
{
    const WheelInfo &wheel0 = wheels[0];
    const WheelInfo &wheel1 = wheels[1];
    const WheelInfo &wheel2 = wheels[2];
    const WheelInfo &wheel3 = wheels[3];
    sceneNode->getRelativeTransformation().rotateVect(transformedCentre, wheelCentre);
    const glitch::core::vector3df position(
        body->GetPosition().x * 100.0f, body->GetPosition().y * 100.0f,
        (wheel0.wheelPosition.Z + wheel1.wheelPosition.Z + wheel2.wheelPosition.Z + wheel3.wheelPosition.Z)
                / static_cast<float>(wheelCount) - transformedCentre.Z);
    glitch::core::vector3df forward = (wheel1.wheelPosition + wheel0.wheelPosition) * 0.5f
        - (wheel3.wheelPosition + wheel2.wheelPosition) * 0.5f;
    glitch::core::vector3df right = (wheel1.wheelPosition + wheel3.wheelPosition) * 0.5f
        - (wheel0.wheelPosition + wheel2.wheelPosition) * 0.5f;
    forward.normalize();
    right.normalize();
    glitch::core::vector3df normal = right.crossProduct(forward);
    normal.normalize();
    body->SetTransformZ(GetPosition().Z / 100.0f, &normal.X);
    // The integer version of abs truncates the component.
    if (abs(forward.Z) > 0.95f) {
        wheels[0].skidding = false;
        wheels[1].skidding = false;
        wheels[2].skidding = false;
        wheels[3].skidding = false;
        resetDistance = 1000.0f;
    }
    glitch::core::vector3df flatForward(forward.X, forward.Y, 0.0f);
    glitch::core::vector3df flatRight(right.X, right.Y, 0.0f);
    flatForward.normalize();
    flatRight.normalize();
    if (getDriver() && shouldOverrideCharacterTurn()) {
        const glitch::core::vector3df motion = velocity;
        const float speedSQ = motion.getLengthSQ();
        if (speedSQ != 0.0f) {
            const float sideways = motion.dotProduct(flatRight);
            float slip = 0.0f;
            if (speedSQ > 0.01f)
                slip = sideways * sideways / speedSQ;
            const float lateral = (sideways >= 0.0f ? 1.0f : -1.0f) * slip;
            const float turn = glitch::core::clamp(
                (turnRight ? -1.0f : 1.0f) * (1.0f - slip) * turnIntensity * (speed / maxSpeed), -1.0f, 1.0f);
            const float previous = riderLean;
            const float target = glitch::core::clamp(lateral * 2.0f + turn, -1.0f, 1.0f);
            riderLean = glitch::core::clamp(previous + (target - previous) / 0.2f * timeStep, -1.0f, 1.0f);
            if (controlMode != 3)
                getDriver()->lean(-riderLean, getDriver()->leanSpeed);
        }
    }
    float forwardAngle = glitch::core::clamp(
        acosf(glitch::core::clamp(flatForward.dotProduct(forward), -1.0f, 1.0f)), 0.0f, 1.0471976f);
    float rightAngle = acosf(glitch::core::clamp(flatRight.dotProduct(right), -1.0f, 1.0f));
    if (forward.dotProduct(glitch::core::vector3df(0.0f, 0.0f, 1.0f)) > 0.0f)
        forwardAngle = -forwardAngle;
    if (right.dotProduct(glitch::core::vector3df(0.0f, 0.0f, 1.0f)) < 0.0f)
        rightAngle = -rightAngle;
    rotationZ = body->GetAngle() * glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);
    glitch::core::quaternion yaw;
    glitch::core::quaternion pitch;
    glitch::core::quaternion roll;
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, glitch::core::vector3df(0.0f, 0.0f, 1.0f));
    pitch.fromAngleAxis(forwardAngle, glitch::core::vector3df(1.0f, 0.0f, 0.0f));
    roll.fromAngleAxis(rightAngle, glitch::core::vector3df(0.0f, 1.0f, 0.0f));
    sceneNode->setRotation(yaw * pitch * roll);
    sceneNode->setPosition(position);
    sceneNode->updateAbsolutePosition(false);
    if (hasDriver() && Player::s_player == passengers[0]) {
        const float distance = position.getDistanceFrom(previousPosition);
        Player::s_player->addDistanceTravelled(distance, 1);
        if (driftAmount > 0.6f)
            Player::s_player->addCurrentDriftDistance(distance);
        if (jumping && position.Z > physics->GetWaterHeight(position))
            Player::s_player->addCurrentJumpDistance(distance);
    }
    previousPosition = position;
}
