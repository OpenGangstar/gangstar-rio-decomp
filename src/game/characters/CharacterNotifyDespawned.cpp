// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-ch -fno-tree-dominator-opts
// Both added flags are fitted: they keep the second test for the end of tokenHolders in front of the loop.
// Only the matching bytes support them.
#include "CharacterInternal.h"

// Name inferred.
static inline bool isSame(const LevelObject *left, const LevelObject *right)
{
    return left == right;
}

void Character::notifyDespawned(LevelObject *object)
{
    if (attacker == object)
        attacker = 0;
    if (lastVehicle == object)
        lastVehicle = 0;
    if (unknown_964 == object)
        unknown_964 = 0;
    if (unknown_6f0 == object)
        unknown_6f0 = 0;
    if (unknown_6f4 == object)
        unknown_6f4 = 0;
    if (unknown_834 == object)
        unknown_834 = 0;
    if (followTarget == object)
        setFollowTarget(0);
    if (aiDestination == object)
        aiSetDestination(0);
    if (isSame(object, collidingVehicle))
        collidingVehicle = 0;
    if (isSame(object, unknown_88c))
        unknown_88c = 0;
    if (isSame(object, target))
        target = 0;
    if (object == getVehicle()) {
        if (getVehicle()) {
            if (vehicleFlags & 2) {
                moveToVehicle(getVehicle(), true);
            } else if (vehicleFlags & 4) {
                moveOutOfVehicle();
                if (!isActor())
                    hide(true);
            }
        }
        if (isInAVehicle()) {
            moveOutOfVehicle();
            if (!isActor())
                hide(true);
        }
        setVehicle(0);
    }
    if (unknown_76c == object) {
        unknown_aaf = false;
        unknown_76c = 0;
    }
    if (unknown_770 == object)
        unknown_770 = 0;
    if (taggedVehicle == object)
        setTaggedVehicle(0);
    if (aiVehicle == object) {
        if (object) {
            if (vehicleFlags & 2)
                moveToVehicle(static_cast<Vehicle *>(object), true);
            else if (vehicleFlags & 4)
                moveOutOfVehicle();
        }
        aiSetVehicle(0);
    }
    if (coverFixture && coverFixture->body == object->getBody())
        coverFixture = 0;
    if (combatToken == object)
        resetCombatToken();
    if (!tokenHolders.empty()) {
        for (Character **holder = tokenHolders.begin(); holder != tokenHolders.end(); ++holder) {
            if (isSame(object, *holder)) {
                tokenHolders.erase(holder);
                return;
            }
        }
    }
}
