// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Names inferred. "used" makes GCC expand isAtTheWheel only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used Character::setDestination has 816 bytes in place of 812.
__attribute__((used)) inline bool isAtTheWheel(const Character *character)
{
    return character->hasState(Character::STATE_IN_VEHICLE) && character->hasState(Character::STATE_DRIVING);
}

inline Vector3 copiedDifference(const Vector3 &left, const Vector3 &right)
{
    Vector3 result(left);
    result.X -= right.X;
    result.Y -= right.Y;
    result.Z -= right.Z;
    return result;
}

inline void setZero(b2Vec2 &vector)
{
    vector.y = 0.0f;
    vector.x = 0.0f;
}

void Character::setDestination(const Vector3 &position, int radius, bool findPath, bool toTriangle, bool unknown)
{
    if (g_disablePathFinding)
        findPath = false;
    b2Fixture *fixture = 0;
    if (findPath
        && (toTriangle
            || (!TestRay(translated(GetPosition(), Vector3(0.0f, 0.0f, 50.0f)), copiedDifference(position, GetPosition()), false, false, true, true, 0, 0,
                    &fixture, 0)
                && fixture && fixture->body->type == 0))) {
        PhysicAttributes *attributes = physicAttributes;
        const bool driving = isAtTheWheel(this);
        if (attributes->ComputeShortestPath(0, driving, 0, driving ? static_cast<LevelObject *>(getVehicle()) : this, 0,
                toTriangle ? 0 : &position, 0, toTriangle ? &destinationTriangle : 0, unknown, false, -1)) {
            unknown_af5 = false;
        } else {
            destinationSet = false;
            unknown_af5 = true;
        }
        destination = physicAttributes->pathDestination;
    } else {
        destination = position;
        physicAttributes->pathDestination = position;
        physicAttributes->unknown_85 = true;
        physicAttributes->unknown_58 = 1;
        if (!fixture) {
            physicAttributes->unknown_30.clear();
            physicAttributes->unknown_3c.clear();
            physicAttributes->unknown_54 = -1;
            physicAttributes->unknown_5c = 0;
            physicAttributes->unknown_60 = 0.0f;
            physicAttributes->unknown_64 = false;
            physicAttributes->unknown_65 = false;
            physicAttributes->unknown_66 = false;
            setZero(physicAttributes->unknown_68);
            setZero(physicAttributes->unknown_70);
            physicAttributes->unknown_84 = false;
        }
    }
    destinationRadius = radius;
    hasDestination(true);
}
