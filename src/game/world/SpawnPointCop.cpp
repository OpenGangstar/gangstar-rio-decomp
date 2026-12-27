// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// SpawnPoint::SpawnCop, apart from SpawnPoint.cpp because it expands the growth of a list in line.

#include "SpawnMgr.h"

namespace __gnu_cxx {
template <typename Iterator, typename Container>
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}
}

// Other functions of the retail unit grow such lists too. With a copy of its own for insertGrown GCC
// allocates the registers of SpawnCop as in retail.
template void std::_Vector_base<Metatype::Enum, GameAllocator<Metatype::Enum> >::insertGrown(
    Metatype::Enum *const &position, const Metatype::Enum &value, size_t length, size_t before);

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

// std::iter_swap
inline void swapElements(MetatypeList::iterator left, MetatypeList::iterator right)
{
    const Metatype::Enum value = *left;
    *left = *right;
    *right = value;
}

// std::random_shuffle
inline void shuffle(MetatypeList::iterator first, MetatypeList::iterator last)
{
    if (first == last)
        return;
    for (MetatypeList::iterator i = first + 1; i != last; ++i) {
        swapElements(i, first + lrand48() % ((i.base() - first.base()) + 1));
    }
}

// Creates a cop that fits the ground of a place.
LevelObject *SpawnPoint::SpawnCop(const SpawnPointInfo &info, int level)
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
            return 0;
        shuffle(allowed.begin(), allowed.end());
        LevelObject *object = 0;
        for (int i = 0; i < allowed.size() && !object; ++i)
            object = getSpawnObject(allowed[i]);
        if (object)
            return object;
    }
    return 0;
}
