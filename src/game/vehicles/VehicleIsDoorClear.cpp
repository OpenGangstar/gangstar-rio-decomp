// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "Vehicle.h"

// Subtracts member by member; operator- would make GCC compute the members in another order.
static inline vector3df difference(const vector3df &left, const vector3df &right)
{
    vector3df result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

bool Vehicle::isDoorClear(int door, const Character *character, b2Fixture **fixture, bool fromCharacter) const
{
    if (door < 0 || door >= doorCount)
        return false;
    const vector3df position = GetPosition();
    const vector3df start = position + vector3df(0.0f, 0.0f, 50.0f);
    ISceneNode *const dummy = doors[door].dummy;
    if (!dummy)
        return false;
    Vehicle *const vehicle = const_cast<Vehicle *>(this);
    const bool hit = vehicle->TestRay(start, dummy->getAbsolutePosition() - position, false, false, false, true, 0, 0, fixture, 0);
    bool clear = true;
    if (fromCharacter && hit) {
        b2Fixture *other = 0;
        const vector3df characterPosition = character->GetPosition();
        const vector3df characterStart = characterPosition + vector3df(0.0f, 0.0f, 50.0f);
        clear = vehicle->TestRay(characterStart, difference(dummy->getAbsolutePosition(), character->GetPosition()), false, false, true, true,
                                 0, 0, &other, 0);
        if (!clear && other && other->GetBody()->type != b2_staticBody)
            clear = true;
    }
    if (*fixture) {
        b2Body *const body = (*fixture)->GetBody();
        if (!body)
            return false;
        return body == character->getBody();
    }
    return hit ? clear : false;
}
