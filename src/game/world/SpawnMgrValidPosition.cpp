// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// SpawnMgr::GetValidPosition finds a position for a new object: the free spawn point nearest to the wanted place, or a random
// destination near it if canBeAnywhere is set. The names of the members of SpawnPointInfo are inferred.
#include "SpawnMgr.h"

// Names one triangle of the height map. All bits set means no triangle.
class TriangleUID {
public:
    TriangleUID() : value(-1) {}
    TriangleUID(const TriangleUID &other) : value(other.value) {}
    bool isValid() const { return value != -1; }

    int value;
};

// Gives access to the metatype of any object.
class SpawnedObject : public LevelObject {
public:
    static int getMetatype(const LevelObject *object) { return static_cast<const SpawnedObject *>(object)->metatype; }
};

// One place where a zone can spawn an object.
struct SpawnPointInfo {
    bool unknown_00;
    Vector3 position;
    glitch::core::quaternion rotation;
    LevelObject *object;
    TriangleUID triangle;
    int unknown_28;

    bool isFree() const
    {
        if (object) {
            if (SpawnedObject::getMetatype(object) == 437)
                return false;
            if (SpawnedObject::getMetatype(object) == 423)
                return false;
            if (SpawnedObject::getMetatype(object) == 425)
                return false;
        }
        return true;
    }
};

class Character {
public:
    static const glf::Rtti sRtti;
};

class Vehicle {
public:
    static const glf::Rtti sRtti;
};

class Boat {
public:
    static const glf::Rtti sRtti;
};

class Airplane {
public:
    static const glf::Rtti sRtti;
};

class Helicopter {
public:
    static const glf::Rtti sRtti;
};

// The search through the parents. Inferred: GCC expands it at each place.
static inline bool isKindOf(const glf::Rtti *type, const glf::Rtti *wanted)
{
    for (; type; type = type->parent)
        if (type == wanted)
            return true;
    return false;
}

template <class T> inline bool isA(const LevelObject *object)
{
    if (object && isKindOf(object->GetRtti(), &T::sRtti))
        return true;
    return false;
}

// Fitted: the compiler merges this null test with the loop's own. It lowers the estimate for the loop, which gives retail's
// registers in the search for Helicopter.
static inline bool isKindOfChecked(const glf::Rtti *type, const glf::Rtti *wanted)
{
    if (!type)
        return false;
    return isKindOf(type, wanted);
}

// Fitted: for Airplane the object is known, and the compiler removes the null test. A search of its own gives the call for
// Helicopter the estimate that puts "kind = 4" inside the search, as in retail.
template <class T> inline bool isACheckedKind(const LevelObject *object)
{
    if (object && isKindOfChecked(object->GetRtti(), &T::sRtti))
        return true;
    return false;
}

// Inferred: one search for Vehicle, Boat and Helicopter. With three callers GCC expands it late.
static inline bool hasType(const LevelObject *object, const glf::Rtti *wanted)
{
    if (!object)
        return false;
    return isKindOfChecked(object->GetRtti(), wanted);
}

// Stand-in: the explicit instance delays the inline expansion of getLengthSQ() until the branch estimates are made.
template float glitch::core::vector3d<float>::getLengthSQ() const;

bool SpawnMgr::GetValidPosition(Vector3 &position, glitch::core::quaternion &rotation, const Vector3 &center,
                                SpawnType::Enum type, const LevelObject *object, bool, bool canBeAnywhere)
{
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > visible;
    // Inferred; a local structure because the members of SpawnZone are private to others than SpawnMgr.
    struct ZoneAccess {
        static size_t getPointCount(const SpawnZone *zone) { return zone->lastInfo - zone->firstInfo; }

        static bool accepts(const SpawnZone *zone, int type, int kind)
        {
            if (type != zone->spawnType)
                return false;
            return kind == zone->unknown_8c;
        }
    };

    GetVisibleSpawnZones(visible);

    // The registers follow from the order of these assignments: the break after 3, the last else, and the conditional
    // expression with 1 in front of 0.
    int kind;
    // Fitted: a switch on a condition counts as a branch hint.
    switch (hasType(object, &Vehicle::sRtti)) {
    case true:
        if (hasType(object, &Boat::sRtti)) {
            kind = 2;
        } else if (isACheckedKind<Airplane>(object)) {
            kind = 3;
            break;
        } else if (hasType(object, &Helicopter::sRtti)) {
            kind = 4;
        } else {
            kind = 1;
        }
        break;
    default:
        kind = !isA<Character>(object) ? 1 : 0;
    }

    const float x = center.X, y = center.Y, z = center.Z;
    position.X = x;
    position.Y = y;
    position.Z = z;
    rotation.set(0.0f, 0.0f, 0.0f);

    const int wantedType = type;
    const SpawnPointInfo *best = 0;
    float bestDistance = 40000000.0f;
    bool found = false;
    for (size_t i = 0, count = visible.end().base() - visible.begin().base(); i < count; ++i) {
        SpawnZone *const zone = visible[i];
        if (ZoneAccess::accepts(zone, wantedType, kind)) {
            const size_t infoCount = ZoneAccess::getPointCount(zone);
            for (size_t j = 0; j < infoCount; ++j) {
                const SpawnPointInfo &info = zone->firstInfo[j];
                if (info.isFree()) {
                    const float distance = (info.position - center).getLengthSQ();
                    if (distance < bestDistance) {
                        bestDistance = distance;
                        best = &info;
                    }
                    if (distance < 5.0f) {
                        found = true;
                        break;
                    }
                }
            }
        }
        if (found)
            break;
    }
    if (best) {
        position = best->position;
        rotation = best->rotation;
        return true;
    }
    if (!canBeAnywhere)
        return false;

    float height;
    const TriangleUID triangle = PhysicAttributes::GetTriangleFromPos(center, height);
    if (!triangle.isValid())
        return false;
    TriangleUID destination;
    unsigned short flags = 1;
    if (isA<Boat>(object))
        flags = 6;
    else if (isACheckedKind<Vehicle>(object))
        flags = 0;
    position = PhysicAttributes::GetRandomDestination(flags, destination, center, 500.0f, 1500.0f, true);
    return true;
}
