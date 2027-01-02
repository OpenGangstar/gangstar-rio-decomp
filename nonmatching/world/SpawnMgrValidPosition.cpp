// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// 0x4c494c: 1332 bytes, retail 1340. The calls, the constants and the conditions equal retail.
// Retail leaves the loop over the points by falling out of the test of the distance, with the
// counter at the top of the loop, where GCC falls out of the counter; the order of the blocks that
// find the kind and the registers follow from that.
//
// Round 8, 6 attempts. The first scheduling pass (-fdump-rtl-sched1) moves the two increments of the inner
// loop from its last block up to its first one, because it schedules the whole loop as one region. In retail
// they stay in the last block, which stands in front of the loop. That fits a loop of more than 10 blocks
// (--param max-sched-region-blocks), where this source gives 8, or a last block that is rarely reached.
// Without effect: continue instead of a nested if, an int or an uncounted limit. Farther away: "continue"
// before "goto found" (it does fall out of the test of the distance, 1292 bytes), a flag in both loop
// conditions or with break (1328, 1300, 1324), the search as a helper that returns the point (1296, 1276).
// Round 11, 3 attempts: separate returns in isFree() (1316 bytes); the search as a member that is expanded late
// (1296 and 1300); one search of 12 with four forms of "continue" and three of isFree() (1292 to 1316).
// "continue" turns off the loop-exit prediction of its block, so the test of 5.0 gets 50% instead of 4.5% and
// falls out of the loop as in retail. The increments still move up. One possible reason: GCC moves them when the
// last block is likely enough (--param min-spec-prob, 40%), and here it has 75%. Even a certain exit would leave
// about 51%, because points that are not free reach it too.
// Round 13, 1 attempt: 48 forms of isFree() (one metatype, "used", a second helper), a named result, "continue" and
// the test of the zone: 1292 to 1304 bytes, none closer.
// Round 14, 6 attempts (about 200 forms). Most of the 36 missing bytes were in the type tests: retail keeps the first
// comparison of each search in front of its loop, where GCC had merged the one of Airplane with its loop again.
// - A test for null inside isKindOf() corrects the weights: 1304 to 1332 bytes, 269 to 296 of 335 instructions in
//   retail's order. The caller still tests the object first for the kind; without that test 1328 bytes, and farther.
// - Without effect: the kind as nested else, as a conditional expression or as a function; three forms of isFree(),
//   three of the test of the zone. Farther: isKindOf() that returns a pointer, or its search as a second function;
//   the search of the points as a function that is expanded late.
// - Not the cause: blocks that GCC takes for cold (--param hot-bb-frequency-fraction gives 1308 bytes at most).
// Round 17, 3 attempts (74 compiles, 12 of them failed), none closer.
// - Without effect: indices declared before their loops, the test of the zone as two nested ifs. isFree() written in
//   place gives 1328 bytes, three nested ifs 1380, and both are farther.
// - "extern template" keeps a helper from being expanded early. For the vector operators and size() it changes nothing;
//   for isKindOf() GCC then no longer expands it at all, whatever the growth limit (up to 400).
// Table now (retail's instructions, ours, same shape, exact): kind 56, 55, 55, 46; copy of the centre 21, 25, 16, 5;
// loop over the zones 33, 23, 23, 5; loop over the points 38, 38, 33, 25; result 31, 36, 27, 20; other kinds
// 63, 60, 57, 46; the rest 19, 19, 19, 15 and 74, 77, 66, 56. The first cause is still the loop over the points:
// retail keeps the counters' steps in its last block and its constants in registers that are set before the loops.
// Round 21, 2 attempts (41 compiles), none nearer. No effect: bools for the test of 5.0, for the nearest point and for
// isFree(), and two separate guards for the zone. Farther: one bool for the guard of the zone (1324 bytes), and breaks
// with a second test in the outer loop in place of goto (1332 to 1416). One of these has 1340 bytes, but by chance: it
// tests 5.0 only for a nearer point, and retail tests it for each free point.
//
// SpawnMgr::GetValidPosition. The names of the members of SpawnPointInfo are inferred.

#include "../../src/game/world/SpawnMgr.h"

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
        return !object || (SpawnedObject::getMetatype(object) != 437 && SpawnedObject::getMetatype(object) != 423 && SpawnedObject::getMetatype(object) != 425);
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

template <class T> inline bool isKindOf(const LevelObject *object)
{
    if (!object)
        return false;
    for (const glf::Rtti *type = object->GetRtti(); type; type = type->parent)
        if (type == &T::sRtti)
            return true;
    return false;
}

bool SpawnMgr::GetValidPosition(Vector3 &position, glitch::core::quaternion &rotation, const Vector3 &center,
                                SpawnType::Enum type, const LevelObject *object, bool, bool canBeAnywhere)
{
    std::vector<SpawnZone *, GameAllocator<SpawnZone *> > visible;
    GetVisibleSpawnZones(visible);

    int kind = 1;
    if (object && isKindOf<Vehicle>(object)) {
        if (isKindOf<Boat>(object))
            kind = 2;
        else if (isKindOf<Airplane>(object))
            kind = 3;
        else if (isKindOf<Helicopter>(object))
            kind = 4;
    } else if (object && isKindOf<Character>(object)) {
        kind = 0;
    }

    const float x = center.X, y = center.Y, z = center.Z;
    position.X = x;
    position.Y = y;
    position.Z = z;
    rotation.set(0.0f, 0.0f, 0.0f);

    const SpawnPointInfo *best = 0;
    float bestDistance = 40000000.0f;
    for (size_t i = 0, count = visible.size(); i < count; ++i) {
        SpawnZone *const zone = visible[i];
        if (zone->spawnType != type || zone->unknown_8c != kind)
            continue;
        const size_t infoCount = zone->lastInfo - zone->firstInfo;
        for (size_t j = 0; j < infoCount; ++j) {
            const SpawnPointInfo &info = zone->firstInfo[j];
            if (info.isFree()) {
                const float distance = (info.position - center).getLengthSQ();
                if (distance < bestDistance) {
                    bestDistance = distance;
                    best = &info;
                }
                if (distance < 5.0f)
                    goto found;
            }
        }
    }
found:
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
    if (isKindOf<Boat>(object))
        flags = 6;
    else if (isKindOf<Vehicle>(object))
        flags = 0;
    position = PhysicAttributes::GetRandomDestination(flags, destination, center, 500.0f, 1500.0f, true);
    return true;
}
