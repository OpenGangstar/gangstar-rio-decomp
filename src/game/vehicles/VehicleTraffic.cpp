// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// These functions match with the default inlining limits. Vehicle.cpp needs
// lower limits, which give a different register allocation here.

#include "Vehicle.h"

bool Vehicle::canPlayNPCEngineSound() const
{
    if (Player::s_player != getDriver())
        return true;
    return npcEngineSoundCount <= 3;
}

void Vehicle::clearChase()
{
    stopSiren();
    const PhysicInfo &info = *physics->info;
    const TriangleUID triangle = info.triangle;
    if (triangle.getLayer().hasIntersections)
        setTargetSpeed(getSpawnInitialSpeed(info.material, triangle.getTriangle().wrongWay.secondLaneCount, (int)maxSpeed), false);
    else
        setTargetSpeed(getSpawnInitialSpeed(info.material, 1, (int)maxSpeed), false);
    vehicleFlags &= ~0x5000;
}

int Vehicle::getNearestDoor(Character *character) const
{
    vector3df point = character->GetPosition();
    point.Z = 0.0f;
    int nearest = -1;
    float distance = 0.0f;
    for (int i = 0; i < doorCount; ++i) {
        if (!doors[i].dummy)
            continue;
        if (character->isCurrentPlayer() && !(i == 0 || i == 1))
            continue;
        const vector3df position = doors[i].dummy->getAbsolutePosition();
        const float candidate = (vector3df(position.X, position.Y, 0.0f) - point).getLengthSQ();
        if (nearest == -1 || candidate < distance) {
            nearest = i;
            distance = candidate;
        }
    }
    return nearest;
}
