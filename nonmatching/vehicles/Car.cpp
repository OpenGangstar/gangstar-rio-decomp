// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished parts of src/game/vehicles/Car.cpp, which holds the declarations.
#include "../../src/game/vehicles/Car.cpp"

// Car::ResetBodyPosition at 0x4dfdc0: 608 bytes, retail 612. Retail stores the X offset
// of each front wheel before it loads Y from the node position.
void Car::ResetBodyPosition()
{
    if (!isEnabled())
        return;
    vector3df rotation;
    GetRotation().toEulerDegree(rotation);
    body->SetTransformZ(GetPosition().Z / 100.0f, &sceneNode->getAbsoluteTransformation().getUp().X);
    body->SetTransform(b2Vec2(GetPosition().X / 100.0f, GetPosition().Y / 100.0f), rotation.Z * 0.017453292f);
    resetPreviousPos();
    VehicleWheel *const wheel = wheels;
    if (wheel[0].node) {
        VehicleWheel &frontLeft = wheel[0];
        VehicleWheel &frontRight = wheel[1];
        VehicleWheel &rearLeft = wheel[2];
        VehicleWheel &rearRight = wheel[3];
        const vector3df front = frontLeft.node->getPosition();
        frontLeft.offset = vector3df(front.X, front.Y, 0.0f);
        frontRight.offset = vector3df(-front.X, front.Y, 0.0f);
        const vector3df rear = wheels[2].node->getPosition();
        rearLeft.offset = vector3df(rear.X, rear.Y, 0.0f);
        rearRight.offset = vector3df(-rear.X, rear.Y, 0.0f);
        bodyOffset = (frontLeft.offset + frontRight.offset + rearLeft.offset + rearRight.offset) * 0.25f;
    }
    resetDistance = 1000.0f;
}
