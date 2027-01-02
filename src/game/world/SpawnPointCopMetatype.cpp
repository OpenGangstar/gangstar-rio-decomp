// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-ccp
// -fno-tree-ccp is fitted and stands for something in retail's source that is not known: without it 132 of the 231
// words of SpawnPoint::GetCopMetatype() differ.

#include "SpawnMgr.h"

extern "C" long lrand48();

// The place where a cop appears. Partial layout, as in SpawnZone.cpp.
struct SpawnPointInfo {
    unsigned char unknown_00[36];
    unsigned int unknown_24 : 1;
    unsigned int triangle : 15;
    unsigned int mesh : 3;
    unsigned int room : 13;
};

struct PhysicRoom {
    unsigned char unknown_00[6];
    unsigned char waterMeshes[2]; // Name inferred: only boats appear on these meshes.
    unsigned char unknown_08[28];
};

class PhysicMgr {
public:
    bool isOnWater(const SpawnPointInfo &info) const
    {
        const PhysicRoom &room = rooms[info.room];
        return info.mesh == room.waterMeshes[0] || info.mesh == room.waterMeshes[1];
    }

private:
    unsigned char unknown_00[12];
    PhysicRoom *rooms;
};

extern PhysicMgr gPhysicMgr;

enum { TYPE_BOAT = 6, TYPE_HELICOPTER = 7 }; // Names inferred from their use.

typedef std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > MetatypeList;

template <class T> inline bool sameAt(T *const &a, T *const &b)
{
    return a == b;
}

// std::random_shuffle
typedef Metatype::Enum *Cursor;
inline void shuffle(Cursor first, Cursor last)
{
    if (sameAt(first, last))
        return;
    Cursor i = first;
    const Cursor &end = last;
    while (++i, !sameAt(i, end)) {
        Cursor const other = first + lrand48() % ((i - first) + 1);
        const Metatype::Enum value = *i;
        *i = *other;
        *other = value;
    }
}
// Picks a random type of cop that fits the ground of a place.
int SpawnPoint::GetCopMetatype(const SpawnPointInfo &info, int level)
{
    for (int tries = level; tries >= 0; --tries) {
        const MetatypeList &cops = gSpawnMgr.GetCopMetatypeArray(static_cast<SpawnType::Enum>(spawnType), level);
        const int count = cops.size();
        const bool isOnWater = gPhysicMgr.isOnWater(info);
        MetatypeList allowed;
        for (int i = 0; i < count; ++i) {
            const Metatype::Enum metatype = cops[i];
            if (GameObjectManager::sGom.getType(metatype) == TYPE_HELICOPTER || GameObjectManager::isAirplane(metatype))
                continue;
            if (GameObjectManager::sGom.getType(metatype) == TYPE_BOAT) {
                if (!isOnWater)
                    continue;
            } else if (isOnWater) {
                continue;
            }
            allowed.append(metatype);
        }
        if (!allowed.size())
            continue;
        shuffle(&*allowed.begin(), &*allowed.end());
        return allowed[0];
    }
    return -1;
}
