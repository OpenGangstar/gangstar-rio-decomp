// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=1020
// NONMATCHING: 4,352 bytes like retail, 120 of 1,088 words differ (offsets below are from the start of the function).
//   0x000  water, engine state                     exact
//   0x054  stick, rotor pitch and roll             exact
//   0x16c  wheel positions                         exact
//   0x2d4  lift axis, heading of the body          exact
//   0x454  power, lift, ground normal              exact
//   0x644  drag, turn by rudder                    exact
//   0x79c  start of the wheel loop                 same shape, other registers
//   0x808  water and speed of a wheel              same shape, other registers
//   0x8e0  ground height and position of a wheel   same shape, other registers
//   0xc60  turn without rudder                     exact
//   0xd88  motion and drag                         the same two blocks in the other order
//   0xecc  cold blocks                             exact
// The loop differs in one point: retail loads 0 for "rise" before the product of climb and control, so "rise"
// gets s19 and the height s17. The two blocks have the same estimated frequency (450) here; in retail the block
// for "speed > 0.05" is ahead. Tried: 14 forms of ApplyForce, 5 forms of the speed test, all orders and places of
// the two loop variables, 17 rewritten statements of the loop, and seven explicit instances.
//
// The inlining limits keep the second call of b2Vec2::Normalize and expand the first, as in retail.
#define VECTOR_COPIES_LEFT_OPERAND
#define BODY_VELOCITY_OUT_OF_LINE
#include "../../src/game/vehicles/Helicopter.h"

extern "C" float fabsf(float value);

template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

// Adapted from gangstar-mv-decomp src/game/vehicles/Helicopter.cpp. One physics step: sinking in water, the lift
// and drag of the tilted rotor, the turn rate, and the height of the four contact points.
void Helicopter::UpdatePhysic(float elapsed)
{
    tiltRate = elapsed;
    HandleLights(elapsed);
    sceneNode.get()->updateAbsolutePosition(true);
    float maximumSpeed = maxSpeed;
    unknown_4f4 = false;
    float control = 1.0f;
    bool submerged = false;
    if (physicAttributes->ground->IsCurrentMaterialID(6)) {
        const vector3df center = GetPosition();
        const float waterHeight = physicAttributes->GetWaterHeight(center);
        const float bodyHeight = GetPosition().Z;
        if (waterHeight > center.Z) {
            const float depth = bodyHeight - waterHeight;
            unknown_4f4 = true;
            if (depth < -37.5f) {
                submerged = true;
                if (engineState == ENGINE_STARTING || engineState == ENGINE_RUNNING)
                    engineState = ENGINE_STOPPED;
            } else {
                submerged = false;
                if (engineState != ENGINE_STARTING && engineState != ENGINE_RUNNING && getDriver() && !rotorSoundDisabled)
                    engineState = ENGINE_STARTING;
            }
            const float immersion = depth < -150.0f ? 1.0f : depth / -150.0f;
            control = 1.0f - immersion;
            maximumSpeed *= control;
        }
    }

    if (!unknown_324) {
        vector3df stick(unknown_090, -unknown_094, 0.0f);
        const float amount = glitch::core::clamp(stick.getLength(), 0.0f, 1.0f);
        rotorRoll = (control * 0.95f + 0.05f) * amount;
        if (stick.getLengthSQ() != 0.0f) {
            stick.normalize();
            rotorPitch = acos(glitch::core::clamp(vector3df(0.0f, 1.0f, 0.0f).dotProduct(stick), -1.0f, 1.0f));
            if (vector3df(1.0f, 0.0f, 0.0f).dotProduct(stick) < 0.0f)
                rotorPitch = -rotorPitch;
        } else {
            rotorPitch = 0.0f;
        }
    }
    const int state = engineState;
    if (state == ENGINE_STARTING || state == ENGINE_STOPPED) {
        float ratio;
        switch (state) {
        case ENGINE_STARTING:
            ratio = rotorSpeed / maxRotorSpeed;
            break;
        case ENGINE_STOPPED:
            ratio = 0.0f;
            break;
        }
        unknown_510 *= ratio;
        rotorRoll *= ratio;
        unknown_524 *= ratio;
    }
    // On the ground the tilt can only decrease.
    if (!isAirborne() && rotorRoll > unknown_834)
        rotorRoll = unknown_834;
    unknown_834 = rotorRoll;

    unknown_6d4 += elapsed * -1000.0f;
    if (unknown_6d4 < 0.0f)
        unknown_6d4 = 0.0f;
    for (int i = 0; i < wheelCount; ++i)
        sceneNode->getAbsoluteTransformation().transformVect(wheels[i].position, wheels[i].offset);

    // The lift follows the rotor axis: tilted by the stick, turned to the heading of the tilted body.
    vector3df up(0.0f, 0.0f, 1.0f);
    const float lean = rotorRoll * 35.0f;
    up.rotateYZBy(-lean, vector3df(0.0f, 0.0f, 0.0f));
    vector3df front = glitch::core::quaternion(rotationX, rotationY, 0.0f) * vector3df(0.0f, 0.0f, 1.0f);
    front.Z = 0.0f;
    front.normalize();
    float heading = 0.0f;
    if (front.getLengthSQ() > 0.0f)
        heading = acos(glitch::core::clamp(vector3df(0.0f, -1.0f, 0.0f).dotProduct(front), -1.0f, 1.0f));
    if (vector3df(1.0f, 0.0f, 0.0f).dotProduct(front) > 0.0f)
        heading = -heading;
    up.rotateXYBy(heading * 57.295776f, vector3df(0.0f, 0.0f, 0.0f));
    up.normalize();
    const vector3df direction = front;

    float power;
    if (!getDriver())
        power = 0.75f;
    else if (unknown_52c > 0.0f)
        power = (1.0f - unknown_52c) * 0.6f + 0.4f;
    else if (unknown_524 > 0.0f)
        power = unknown_524 * 100.0f / 100.0f + 1.0f;
    else
        power = 1.0f;
    const float lift = power * 1961.33f;
    const float thrust = lift + dragFactor;
    up.X *= thrust;
    up.Y *= thrust;
    up.Z *= lift;
    b2Vec2 rotorForce(up.X, -up.Y);
    rotorForce *= 3.0f;
    float climb = up.Z;
    if (submerged)
        climb = 0.0f;

    vector3df normal = (physicAttributes->getGround(1).normal + physicAttributes->getGround(2).normal) * 0.5f;
    normal.normalize();
    const float weight = normal.dotProduct(vector3df(0.0f, 0.0f, mass * 9.8f));
    normal *= weight;
    groundHeight = physicAttributes->GetHeight(GetPosition(), getBoundingBox().getExtent().Z, 0, 0.0f);

    b2Vec2 motion = speed > 0.05f ? body->GetLinearVelocity() : b2Vec2(0.0f, 0.0f);
    const float speedSQ = b2Dot(motion, motion);
    motion.Normalize();
    const b2Vec2 airDrag = speedSQ * 6.0f * 3.0f * 0.45f * motion;
    float friction = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].onGround)
            friction += 6000.0f;
    }
    const b2Vec2 rotorDrag = (dragFactor * (rotorRoll > 0.0f ? rotorRoll * 35.0f / 90.0f : 1.0f) + friction) * motion;
    const b2Vec2 drag = airDrag + rotorDrag;
    body->ApplyForce(control * (rotorForce - drag), body->GetPosition());
    if (maximumSpeed * maximumSpeed < b2Dot(body->GetLinearVelocity(), body->GetLinearVelocity())) {
        b2Vec2 limited = body->GetLinearVelocity();
        limited.Normalize();
        limited *= maximumSpeed;
        body->SetLinearVelocity(limited);
    }

    if (unknown_510 > 0.0f) {
        float target = 0.0f;
        if (!submerged)
            target = control * ((unknown_50c ? -1.0f : 1.0f) * unknown_510) * 200.0f / 100.0f;
        body->SetAngularVelocity(_accelerateVelocity(body->GetAngularVelocity(), target, 3.0f, elapsed));
    } else if (!unknown_4f4) {
        // Without rudder the nose turns towards the side the helicopter leans to.
        vector3df ahead = GetFront();
        ahead.Z = 0.0f;
        ahead.normalize();
        vector3df right = GetRight();
        right.Z = 0.0f;
        right.normalize();
        float angle = 0.0f;
        if (direction.getLengthSQ() > 0.0f && direction.Z != 1.0f)
            angle = acos(glitch::core::clamp(direction.dotProduct(ahead), -1.0f, 1.0f));
        if (direction.dotProduct(right) < 0.0f)
            angle = -angle;
        float amount;
        if (angle < 1.5707964f && angle > -1.5707964f)
            amount = angle / 1.5707964f;
        else if (angle > 0.0f)
            amount = -((angle - 1.5707964f) / -1.5707964f + 1.0f);
        else
            amount = (angle + 1.5707964f) / 1.5707964f + 1.0f;
        body->SetAngularVelocity(_accelerateVelocity(
            body->GetAngularVelocity(), control * (-amount * rotorRoll) * 100.0f / 100.0f, 3.0f, elapsed));
    } else {
        body->SetAngularVelocity(0.0f);
    }

    const vector3df delta = linearVelocity - previousVelocity;
    float rise = 0.0f;
    float slope = 0.0f;
    for (int i = 0; i < wheelCount; ++i) {
        VehicleWheel &wheel = wheels[i];
        if (physicAttributes)
            slope = delta.dotProduct(-physicAttributes->getGround(i + 1).normal) * 100.0f * elapsed;
        float acceleration = elapsed * -1961.33f + slope;
        const float height = wheel.position.Z;
        float water;
        switch (i) {
        case 0:
        case 2:
            water = physicAttributes->GetWaterHeight(wheel.position) + 50.0f;
            break;
        default:
            water = physicAttributes->GetWaterHeight(wheel.position) - 50.0f;
            break;
        }
        float buoyancy;
        if (height < water && physicAttributes->ground->IsCurrentMaterialID(6)) {
            buoyancy = -acceleration * (height - water) / waterOffset;
            if (fabsf(wheel.speed) > 0.0f) {
                const float damping = elapsed * 600.0f;
                if (wheel.speed > 0.0f)
                    wheel.speed -= damping;
                else
                    wheel.speed += damping;
            }
        } else {
            buoyancy = 0.0f;
        }
        acceleration += buoyancy;
        const float climbStep = climb * control * elapsed;
        wheel.speed += acceleration + climbStep;
        wheel.speed = glitch::core::clamp(wheel.speed, -1000.0f, 1000.0f);
        if (height > water || !physicAttributes->ground->IsCurrentMaterialID(6))
            wheel.speed = _accelerateVelocity(wheel.speed, 0.0f, 100.0f, elapsed);

        wheel.unknown_24.X = wheel.onGround && physicAttributes->getGround(i + 1).triangle != -1
            ? physicAttributes->GetHeight(wheel.position, getBoundingBox().getExtent().Z, i + 1, 0.0f)
            : physicAttributes->GetHeightFrom(0, getBoundingBox().getExtent().Z, wheel.position, i + 1);
        wheel.unknown_24.Y = (wheel.unknown_24.X - wheel.position.Z) * physicAttributes->getGround(i + 1).normal.Z;
        wheel.unknown_24.Y = glitch::core::clamp(wheel.unknown_24.Y, -suspensionDown, suspensionUp);
        const bool moving = wheel.position.Z < 20000.0f || wheel.speed < 0.0f;
        if (moving) {
            wheel.position.Z += elapsed * wheel.speed;
        } else {
            wheel.position.Z = 20000.0f;
            wheel.speed = 0.0f;
        }
        if (wheel.unknown_24.X > wheel.position.Z) {
            wheel.position.Z = wheel.unknown_24.X;
            if (physicAttributes)
                rise = (-physicAttributes->ground->normal).dotProduct(linearVelocity) * 100.0f;
            wheel.speed = rise;
        } else if (wheel.position.Z + getBoundingBox().getExtent().Z > physicAttributes->getGround(i + 1).ceiling) {
            wheel.position.Z = physicAttributes->getGround(i + 1).ceiling - getBoundingBox().getExtent().Z;
        }
        wheel.onGround = false;
        if (wheel.position.Z <= wheel.unknown_24.X + 5.0f)
            wheel.onGround = true;
        wheel.unknown_24.Z = wheel.unknown_24.Y;
    }
    unknown_8c8 = body->GetAngle();
}
