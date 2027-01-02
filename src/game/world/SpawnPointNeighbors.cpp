// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 6 of the 75 words of SpawnPoint::hasCloseNeighbors() differ.
// Separate from SpawnPoint.cpp: the register choice of retail needs the additional flag here.
// Adapted in part from the matched Miami Vindication SpawnPoint.cpp.

#include "SpawnMgr.h"

inline const LevelObject *SpawnPoint::getDriver(const LevelObject *object)
{
    if (object && view(object)->metatypeInfo->isVehicle)
        return reinterpret_cast<const VehicleSeats *>(object)->getDriver();
    return 0;
}

bool SpawnPoint::hasCloseNeighbors(const LevelObject *object) const
{
    LevelObject *other = GameObjectManager::sGom.GetFirst(0);
    const LevelObject *driver = getDriver(object);
    for (; other; other = getNext(other)) {
        if (view(other)->metatypeInfo->type != 11 && (view(other)->flags & FLAG_ENABLED) && other != object
            && other != driver) {
            Vector3 otherPosition = other->GetPosition();
            Vector3 center = GetPosition();
            otherPosition.Z = 0.0f;
            center.Z = 0.0f;
            if ((otherPosition - center).getLengthSQ() < 250000.0f)
                return true;
        }
    }
    return false;
}
