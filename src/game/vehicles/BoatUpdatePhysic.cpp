// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time --param large-unit-insns=1882 --param inline-unit-growth=0
// Boat::UpdatePhysic, apart from Boat.cpp because of its flags and its larger view of the vehicle.
// The inlining limits are fitted: they mark the point where the original stops expanding b2Body functions, and only the
// matching bytes support them.
//
// The operand order of commutative instructions follows GCC's numbering of its temporary values, and the elimination of
// partial redundancies reuses the numbers of repeated reads that earlier passes removed. So it matters, at a distance, how
// often a value is read again. These spellings are inferred from that order: getHullPoint() for the velocities at the
// ends of the hull, the local for the driver in the speed limit, the local for the velocity of the kept engine, the
// slope's normal read again in its test, and wheels[i] in place of wheel for the ground height. Equivalent spellings
// swap operands in the side friction (0x4d8), the spin of the wheels (0xc28) or a loop condition (0xfec).
#include "BoatUpdatePhysicState.h"

class JumpParentMarker {
public:
    static bool s_isInSlowMotion;
};

// The original file calls this operator elsewhere. The instance puts its assertion out of line, as in retail.
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template glitch::core::vector3d<float> glitch::core::vector3d<float>::operator-() const;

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

// Middle between two contact points, in physics units. The name is inferred.
static inline b2Vec2 getHullPoint(const WheelInfo &left, const WheelInfo &right)
{
    return b2Vec2((left.wheelPosition.X + right.wheelPosition.X) * 0.5f / 100.0f,
        (left.wheelPosition.Y + right.wheelPosition.Y) * 0.5f / 100.0f);
}

// Moves the boat for one physics step: side friction at both ends of the hull, the driving force, steering, and one
// contact point per wheel that follows the water or the ground.
void Boat::UpdatePhysic(float dt)
{
    leanStep = dt;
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
    if (propellerNode) {
        const int state = propellerState;
        if (state == 1 || state == 3) {
            const float ratio = getPropellerRatio();
            turnIntensity *= ratio;
            accelerationAmount *= ratio;
        }
    }

    // The player steers with both ends of the hull, the other drivers with the front only.
    b2Vec2 frontHeading;
    b2Vec2 rearHeading;
    if (getDriver() && !getDriver()->isCurrentPlayer()) {
        const float frontAngle = steeringAngle;
        frontHeading.Set(cosf(frontAngle), sinf(frontAngle));
        const float rearAngle = frontAngle * -0.0f;
        rearHeading.Set(cosf(rearAngle), sinf(rearAngle));
    } else {
        const float frontAngle = steeringAngle * 0.3f;
        frontHeading.Set(cosf(frontAngle), sinf(frontAngle));
        const float rearAngle = steeringAngle * -0.7f;
        rearHeading.Set(cosf(rearAngle), sinf(rearAngle));
    }
    b2Vec2 frontImpulse = b2Mul(body->R, frontHeading);
    b2Vec2 rearImpulse = b2Mul(body->R, rearHeading);
    const b2Vec2 frontVelocity = body->GetLinearVelocityFromWorldPoint(
        getHullPoint(wheels[0], wheels[1]));
    const b2Vec2 rearVelocity = body->GetLinearVelocityFromWorldPoint(
        getHullPoint(wheels[2], wheels[3]));
    if (getDriver() && !getDriver()->isCurrentPlayer()) {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 1.5f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.5f * mass * 0.15f;
    } else {
        frontImpulse *= -b2Dot(frontImpulse, frontVelocity) * 1.2f * mass * 0.15f;
        rearImpulse *= -b2Dot(rearImpulse, rearVelocity) * 1.2f * mass * 0.15f;
    }

    b2Vec2 drag;
    if (engineOn && speed > 0.5f) {
        const b2Vec2 current = body->GetLinearVelocityFromWorldPoint(
            b2Vec2((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                   (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f));
        drag = current;
    } else {
        drag = b2Vec2(0.0f, 0.0f);
    }
    const float length = drag.Length();
    if (length != 0.0f)
        drag *= dragFactor / length;
    driveForce = -body->R.col2;
    driveForce *= 2.0f * brakeForce;

    glitch::core::vector3df normal = (physics->getMaterial(1).normal + physics->getMaterial(2).normal
        + physics->getMaterial(3).normal + physics->getMaterial(4).normal) / 4.0f;
    normal.normalize();
    const float weight = normal.dotProduct(glitch::core::vector3df(0.0f, 0.0f, mass * 9.8f));
    normal *= weight;

    if (!isEngineKept()) {
        if (!(flags & 0x20)) {
            glitch::core::vector3df center;
            center = wheels[2].wheelPosition + wheels[3].wheelPosition;
            center /= 2.0f;
            const float level = center.Z;
            const float water = physics->GetWaterHeight(center);
            const bool inWater = level < water && physics->ground->IsCurrentMaterialID(6);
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
                    maximum += maximum * glitch::core::clamp(GetFront().dotProduct(difference) / 4500.0f, -1.0f, 1.0f) * 0.67f;
                }
                const b2Vec2 rearPoint((wheels[2].wheelPosition.X + wheels[3].wheelPosition.X) * 0.5f / 100.0f,
                    (wheels[2].wheelPosition.Y + wheels[3].wheelPosition.Y) * 0.5f / 100.0f);
                const b2Vec2 frontPoint((wheels[0].wheelPosition.X + wheels[1].wheelPosition.X) * 0.5f / 100.0f,
                    (wheels[0].wheelPosition.Y + wheels[1].wheelPosition.Y) * 0.5f / 100.0f);
                if (!physics->ground->IsCurrentMaterialID(6) && !inWater && !unknown_83c) {
                    // Aground: a weaker rudder, a strong drag and no engine force.
                    turnIntensity *= 0.75f;
                    drag = body->GetLinearVelocityFromWorldPoint(rearPoint);
                    const float length = drag.Length();
                    if (length > 0.0f)
                        drag *= dragFactor * 5.0f / length * 0.75f;
                    maximum = 0.0f;
                }
                {
                    if (physics && !physics->isBlocked()) {
                        Character *driver = getDriver();
                        if (driver && driver->catchUpTarget) {
                            const float target = driver->updateCatchUp(catchUpSpeed);
                            if (target >= 0.0f)
                                setTargetSpeed(target, true);
                        }
                        const b2Vec2 current = body->GetLinearVelocity();
                        const float speedSQ = b2Dot(current, current);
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
                    } else {
                        // Against a wall: only a force that leads away from it is applied.
                        glitch::core::vector3df wall = physics->ground->wallNormal;
                        if (-wall.Z > physics->ground->normal.Z)
                            wall = physics->ground->normal;
                        const glitch::core::vector3df force(driveForce.x, driveForce.y, 0.0f);
                        const glitch::core::vector3df motion(body->GetLinearVelocity().x, body->GetLinearVelocity().y, 0.0f);
                        wall.Z = 0.0f;
                        wall.normalize();
                        const float push = force.dotProduct(wall);
                        const float drift = motion.dotProduct(wall);
                        if (push < 0.0f || drift < 0.0f) {
                            body->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
                            body->SetAngularVelocity(0.0f);
                            for (int i = 0; i < wheelCount; ++i)
                                wheels[i].spin = 0.0f;
                            velocity.set(0.0f, 0.0f, 0.0f);
                            previousVelocity.set(0.0f, 0.0f, 0.0f);
                        } else {
                            body->ApplyForce(b2Vec2(force.X, force.Y), rearPoint);
                        }
                        physics->blocked = false;
                    }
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
        const b2Vec2 current = body->GetLinearVelocity();
        body->SetLinearVelocity(linearFactor * current);
        body->SetAngularVelocity(body->GetAngularVelocity() * angularFactor);
        if (b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity()) + body->GetAngularVelocity() < 0.001f) {
            Stop();
            unknown_fc = 0;
        }
    }

    // A steep slope pushes the boat away.
    b2Vec2 push(0.0f, 0.0f);
    int steepWheels = 0;
    for (int i = 0; i < wheelCount; ++i) {
        const float slope = physics->getMaterial(i + 1).normal.Z;
        if (physics->getMaterial(i + 1).normal.Z < 0.766f && wheels[i].skidding && !physics->getMaterial(i + 1).IsCurrentMaterialID(7)
            && !physics->getMaterial(i + 1).IsCurrentMaterialID(0)) {
            const float amount = (0.766f - slope) / (0.766f - 0.342f);
            push.x += amount * physics->getMaterial(i + 1).normal.X;
            push.y += amount * physics->getMaterial(i + 1).normal.Y;
            ++steepWheels;
        }
    }
    pushFromSlope(push, steepWheels);

    // The border of the world pushes the boat back.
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
        if (getDriver() && (getDriver()->isCurrentPlayer() || getDriver()->driveMode != 2)) {
            // The player's input follows a curve and loses effect with the speed.
            angle = steeringCurve(turnIntensity) * degToRad(turning) * (turnRight ? 1.0f : -1.0f)
                * (1.0f - speed / maxSpeed * steeringSpeedFactor) * steeringScale;
        } else if (getDriver()) {
            Character *driver = getDriver();
            glitch::core::vector3df target = driver->destination - GetPosition();
            target.Z = 0.0f;
            target.normalize();
            glitch::core::vector3df heading = GetFront();
            heading.Z = 0.0f;
            heading.normalize();
            glitch::core::vector3df side = GetRight();
            side.Z = 0.0f;
            turnRight = side.dotProduct(target) > 0.0f;
            angle = acos(glitch::core::clamp(heading.dotProduct(target), -1.0f, 1.0f));
            angle = glitch::core::clamp(angle, -(turning * glitch::core::DEGTORAD), turning * glitch::core::DEGTORAD);
            angle = (turnRight ? 1.0f : -1.0f) * angle;
        }
        steeringAngle = -angle;
    }

    // All three components are read first. That decides the operand order here.
    const float currentX = velocity.X;
    const float currentY = velocity.Y;
    const float currentZ = velocity.Z;
    glitch::core::vector3df delta;
    delta.X = currentX - previousVelocity.X;
    delta.Y = currentY - previousVelocity.Y;
    delta.Z = currentZ - previousVelocity.Z;
    float slope = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        if (physics)
            slope = delta.dotProduct(-physics->getMaterial(i + 1).normal) * 100.0f * dt;
        const float acceleration = dt * -1961.33f + slope;
        const float height = wheels[i].wheelPosition.Z;
        const float water = physics->GetWaterHeight(wheels[i].wheelPosition);
        float lift;
        if (noLandingSound) {
            wheels[i].wheelPosition.Z = water + floatHeight;
            wheels[i].spin = 0.0f;
            lift = -acceleration;
        } else if (height < water) {
            lift = -acceleration * (height - water) / floatHeight;
            if (fabsf(wheels[i].spin) > 0.0f) {
                const float damping = dt * 600.0f;
                if (wheels[i].spin > 0.0f) {
                    wheels[i].spin -= damping;
                    if (wheels[i].spin > 750.0f)
                        wheels[i].spin = 750.0f;
                } else {
                    wheels[i].spin += damping;
                    if (wheels[i].spin < -750.0f)
                        wheels[i].spin = -750.0f;
                }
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
    float rise = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        float extra;
        float low;
        switch (i) {
        case 0:
        case 1:
            extra = 100.0f;
            low = 0.0f;
            break;
        default:
            extra = 0.0f;
            low = springLengthUnderWheel;
            break;
        }
        WheelInfo &wheel = wheels[i];
        wheel.groundHeight = wheels[i].skidding && physics->getMaterial(i + 1).triangle != -1
            ? physics->GetHeight(wheels[i].wheelPosition, getBoundingBox().getExtent().Z, i + 1, 0.0f)
            : physics->GetHeightFrom(0, getBoundingBox().getExtent().Z, wheel.wheelPosition, i + 1);
        wheel.height = (wheel.groundHeight - wheel.wheelPosition.Z) * physics->getMaterial(i + 1).normal.Z;
        wheel.height = glitch::core::clamp(wheel.height, -low, extra + springLengthOverWheel);
        wheel.skidding = false;
        wheel.wheelPosition.Z += dt * wheel.spin;
        if (wheel.wheelPosition.Z < wheel.groundHeight) {
            wheel.wheelPosition.Z = wheel.groundHeight;
            if (physics)
                rise = (-physics->getMaterial(i + 1).normal).dotProduct(velocity) * 100.0f;
            wheel.spin = rise;
        } else {
            const float top = wheel.wheelPosition.Z + getBoundingBox().getExtent().Z;
            const float ceiling = physics->getMaterial(i + 1).ceiling;
            if (top > ceiling)
                wheel.wheelPosition.Z = ceiling - getBoundingBox().getExtent().Z;
        }
        if (wheel.wheelPosition.Z <= wheel.groundHeight + 1.0f)
            wheel.skidding = true;
        wheel.previousHeight = wheel.height;
    }

    if (isAirborne() && !isInWater()) {
        jumping = true;
    } else if (jumping) {
        jumping = false;
        if (hasDriver() && passengers[0] == Player::s_player && !JumpParentMarker::s_isInSlowMotion)
            Player::s_player->jumpFinished();
    }
    if (!shouldLeaveWheelTrail()) {
        for (int i = 0; i < wheelCount; ++i) {
            if (wheels[i].trail)
                wheels[i].trail->restart = true;
        }
    }
    HandleLights(dt);
    if (accelerationAmount == 0.0f && brakeScale == 0.0f && turnIntensity == 0.0f)
        body->SetAngularVelocity(_accelerateVelocity(body->GetAngularVelocity(), 0.0f, 0.2f, dt));
    noLandingSound = false;
}
