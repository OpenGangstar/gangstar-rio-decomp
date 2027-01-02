// FLAGS: -O3 -fno-strict-aliasing
#include "CharacterInternal.h"

// The names of the helpers are inferred.
static inline LevelObject *getLastVehicle(const Character *character)
{
    return character->lastVehicle;
}

// GameObjectManager::isCop() in another form. Fitted: begin and end are read as an array of two pointers. GCC then moves only the address
// of the group in front of the later test, as in retail.
static inline bool isCopKind(int metatype)
{
    const GameObjectManager::Group &group = GameObjectManager::sGom.groups[metatype];
    int *const *const range = &group.begin;
    const int value = range[0] == range[1] ? -1 : *range[0];
    return value >= 0;
}

static inline bool isNearer(const Vehicle *closest, float distance, float closestDistance)
{
    if (!closest)
        return true;
    return distance < closestDistance;
}

static inline bool isHit(const b2Fixture *fixture, const Vehicle *vehicle)
{
    return fixture && fixture->body->cover->object == vehicle;
}

// The nearest vehicle that this character could take, if nothing stands between them. The separate tests of the kind of vehicle and of the
// reasons to leave out an occupied one are needed for the same estimates.
Vehicle *Character::getClosestVehicleFrom(bool unoccupied) const
{
    const Vector3 position = GetPosition();
    Vehicle *closest = 0;
    float closestDistance;
    for (LevelObject *object = manager->GetFirst(0); object; object = object->next) {
        // Fitted: the test of this pointer, which GCC removes, stands in for the two conditions in front of it. It sets the estimates of the
        // blocks behind it, and with them the order in which the values get their registers.
        Vehicle *candidate = 0;
        if (object->isVehicle() && !object->isDead())
            candidate = static_cast<Vehicle *>(object);
        if (!candidate)
            continue;
        if (!candidate->field_184 || candidate->isDead())
            continue;
        if (candidate->isActor()) {
            if (candidate != getLastVehicle(this))
                continue;
        }
        if (candidate->info->type == 7)
            continue;
        if (candidate->info->type == 6)
            continue;
        const bool occupied = (candidate->doorCount > 0 && candidate->doors[0].user)
            || (candidate->taggedBy && isCopKind(candidate->taggedBy->metatype));
        if (occupied) {
            if (isCopKind(metatype))
                continue;
            if (unoccupied)
                continue;
            if (candidate->getDriver() == Player::s_player)
                continue;
        }
        if (isCopKind(metatype) && !isCopKind(candidate->metatype))
            continue;
        const float distance = candidate->GetPosition().getDistanceFromSQ(position);
        if (isNearer(closest, distance, closestDistance)) {
            closest = candidate;
            closestDistance = distance;
        }
    }
    if (!closest)
        return 0;
    Vector3 start = GetPosition();
    Vector3 end = closest->GetPosition();
    start.Z += 50.0f;
    end.Z += 50.0f;
    b2Fixture *fixture = 0;
    const_cast<Character *>(this)->TestRay(start, difference(end, start), false, false, false, true, 0, 0, &fixture, 0);
    if (isHit(fixture, closest))
        return closest;
    return 0;
}
