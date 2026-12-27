// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::setWeaponDestinationVector turns the turret of the vehicle and its barrel towards a
// direction, within the limits of the weapon. Vehicle::resetWeaponDestinationVector turns an unused
// turret back to the front of the vehicle and lowers its barrel.

#define VEHICLE_CALLS_ROTATION
#include "Vehicle.h"

extern "C" double acos(double);
extern "C" float fabsf(float);

// The part of Weapon that limits how fast a turret turns; the names are inferred.
struct TurretSettings {
    unsigned char unknown_000[0x18c];
    float blindAngle;  // half of the angle at the back that the turret cannot reach, in degrees
    float lowestPitch;
    float highestPitch;
    float turnSpeed;  // degrees for each unit of time
    float liftSpeed;
};

static inline const TurretSettings *getTurretSettings(const Weapon *weapon)
{
    return reinterpret_cast<const TurretSettings *>(weapon);
}

static const float DEGREES_TO_RADIANS = 0.0174532924f;

void Vehicle::setWeaponDestinationVector(const vector3df &destination, float elapsed, bool force)
{
    if (!exploded && !unknown_374 && !fireSwitch && turretWeapon
        && (!(getDriver() && getDriver()->unknown_960) || force)) {
        ISceneNode *const turret = turretWeapon->sceneNode.get();
        glitch::core::CMatrix4<float> transformation(turret->getAbsoluteTransformation());
        const glitch::core::quaternion turretRotation = turret->getRotation();
        vector3df direction(transformation[4], transformation[5], 0.0f);
        direction.normalize();
        vector3df target = destination;
        target.Z = 0.0f;
        target.normalize();
        const float step = elapsed * getTurretSettings(turretWeapon)->turnSpeed;
        const vector3df right(transformation[0], transformation[1], 0.0f);
        const bool left = right.dotProduct(target) < 0.0f;
        if (acos(clamp(direction.dotProduct(target) / (direction.getLength() * target.getLength()), -1.0f, 1.0f)) > step * DEGREES_TO_RADIANS) {
            target = direction;
            if (left)
                target.rotateXYBy(step, vector3df(0.0f, 0.0f, 0.0f));
            else
                target.rotateXYBy(-step, vector3df(0.0f, 0.0f, 0.0f));
        }
        glitch::core::quaternion change(0.0f, 0.0f, 0.0f, 1.0f);
        change.rotationFromTo(direction, target);
        change = turretRotation * change;

        const float blindAngle = getTurretSettings(turretWeapon)->blindAngle;
        if (blindAngle >= 0.0f && blindAngle < 180.0f) {
            vector3df angles(0.0f, 0.0f, 0.0f);
            change.toEulerDegree(angles);
            if (angles.Z > blindAngle && angles.Z < 360.0f - blindAngle) {
                vector3df limit(0.0f, 1.0f, 0.0f);
                if (left)
                    limit.rotateXYBy(blindAngle, vector3df(0.0f, 0.0f, 0.0f));
                else
                    limit.rotateXYBy(-blindAngle, vector3df(0.0f, 0.0f, 0.0f));
                limit.normalize();
                change.rotationFromTo(vector3df(0.0f, 1.0f, 0.0f), limit);
            }
        }
        turret->setRotation(change);
        {
            const glitch::core::quaternion newRotation = turret->getRotation();
            if (__builtin_abs((int)(turretRotation.Z - newRotation.Z)) > 0.01f)
                vehicleFlags |= VEHICLE_TURRET_SOUND;
            else
                vehicleFlags &= ~VEHICLE_TURRET_SOUND;
        }

        if (turretBarrel) {
            float lowest = getTurretSettings(turretWeapon)->lowestPitch * DEGREES_TO_RADIANS;
            const float highest = getTurretSettings(turretWeapon)->highestPitch * DEGREES_TO_RADIANS;
            if (lowest >= 0.0f && highest >= 0.0f && (lowest != 0.0f || highest != 0.0f)) {
                glitch::core::CMatrix4<float> barrelTransformation(turretBarrel->getAbsoluteTransformation());
                glitch::core::quaternion barrelChange(0.0f, 0.0f, 0.0f, 1.0f);
                const vector3df barrelDirection(barrelTransformation[4], barrelTransformation[5], barrelTransformation[6]);
                vector3df flat(barrelDirection.X, barrelDirection.Y, 0.0f);
                flat.normalize();
                float angle = acos(clamp(barrelDirection.dotProduct(flat), -1.0f, 1.0f));
                if (barrelDirection.Z < 0.0f)
                    angle = -angle;
                vector3df flatDestination(destination.X, destination.Y, 0.0f);
                flatDestination.normalize();
                float wanted = acos(clamp(destination.dotProduct(flatDestination), -1.0f, 1.0f));
                if (destination.Z < 0.0f)
                    wanted = -wanted;
                float offset = 0.0f;
                if (!(getDriver() && getDriver()->unknown_960))
                    offset = unknown_6ac;
                wanted -= offset;

                vector3df angles(0.0f, 0.0f, 0.0f);
                turretBarrel->getRotation().toEulerDegree(angles);
                angles *= DEGREES_TO_RADIANS;
                float pitch = angles.X;
                if (pitch > 3.14159274f)
                    pitch -= 6.28318548f;
                lowest = -lowest;
                const float range = highest - lowest;
                const float ratio = clamp((pitch - lowest) / range, 0.0f, 1.0f);
                const float low = angle - range * ratio;
                const float high = angle + (1.0f - ratio) * range;
                wanted = wanted < low ? low : wanted > high ? high : wanted;
                const float barrelStep = getTurretSettings(turretWeapon)->liftSpeed * DEGREES_TO_RADIANS * elapsed;
                float difference = wanted - angle;
                if (fabsf(difference) > barrelStep)
                    difference = difference > 0.0f ? barrelStep : -barrelStep;
                barrelChange.fromAngleAxis(difference, vector3df(1.0f, 0.0f, 0.0f));
                turretBarrel->setRotation(turretBarrel->getRotation() * barrelChange);
            }
        }
    }
}

void Vehicle::resetWeaponDestinationVector(float elapsed)
{
    const bool unused = !exploded && !unknown_374 && !fireSwitch && turretWeapon && !(getDriver() && getDriver()->unknown_960);
    if (unused) {
        ISceneNode *const turret = turretWeapon->sceneNode.get();
        const glitch::core::quaternion turretRotation = turret->getRotation();
        if (turretRotation.Z != 0.0f) {
            glitch::core::CMatrix4<float> transformation(turret->getRelativeTransformation());
            vector3df direction(transformation[4], transformation[5], 0.0f);
            direction.normalize();
            vector3df forward(0.0f, 1.0f, 0.0f);
            forward.normalize();
            vector3df target = forward;
            const float step = elapsed * getTurretSettings(turretWeapon)->turnSpeed;
            if (acos(clamp(direction.dotProduct(forward) / (direction.getLength() * forward.getLength()), -1.0f, 1.0f)) > step * DEGREES_TO_RADIANS) {
                target = direction;
                const vector3df right(transformation[0], transformation[1], 0.0f);
                if (right.dotProduct(forward) < 0.0f)
                    target.rotateXYBy(step, vector3df(0.0f, 0.0f, 0.0f));
                else
                    target.rotateXYBy(-step, vector3df(0.0f, 0.0f, 0.0f));
            }
            glitch::core::quaternion change(0.0f, 0.0f, 0.0f, 1.0f);
            change.rotationFromTo(direction, target);
            turret->setRotation(turretRotation * change);
        }

        if (turretBarrel) {
            const glitch::core::quaternion barrelRotation = turretBarrel->getRotation();
            if (barrelRotation.X != 0.0f) {
                glitch::core::CMatrix4<float> transformation(turretBarrel->getRelativeTransformation());
                const vector3df direction(transformation[4], transformation[5], transformation[6]);
                vector3df flat(direction.X, direction.Y, 0.0f);
                flat.normalize();
                float angle = acos(clamp(direction.dotProduct(flat), -1.0f, 1.0f));
                float next = angle - getTurretSettings(turretWeapon)->liftSpeed * DEGREES_TO_RADIANS * elapsed;
                if (next < 0.0f)
                    next = 0.0f;
                glitch::core::quaternion change(0.0f, 0.0f, 0.0f, 1.0f);
                if (next > 0.0f) {
                    if (direction.Z < 0.0f) {
                        angle = -angle;
                        next = -next;
                    }
                    change.fromAngleAxis(next - angle, vector3df(1.0f, 0.0f, 0.0f));
                }
                turretBarrel->setRotation(barrelRotation * change);
            }
        }
    }
}
