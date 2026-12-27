// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-copy-prop
// NONMATCHING: CreateAllSpawnInstances: 1376 of 1384 bytes, first difference in the first growth
// of a list: after the copy of the elements before the new one, retail continues with the end of
// that copy (add r7, r2, r3), this version with the position. The usual flags give that, but place
// the increment of the outer loop last and assign other registers. Tried: orders of the stores,
// types of the counters, nested conditions, forms of the copy loops, expected branches, 26 flags.
// SpawnMgr::CreateAllSpawnInstances, apart from SpawnMgr.cpp because it expands the growth of
// the library's vector in line. The class views are partial.
#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

namespace Metatype {
enum Enum { UNKNOWN_0 };
}

typedef std::vector<Metatype::Enum> MetatypeList;

// Retail calls this member.
namespace std {
template <> size_t MetatypeList::_M_check_len(size_t count, const char *message) const;
}

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    int unknown_14;
    unsigned long long typeFlags;
    bool isVehicle;
    MetatypeList variants;
    signed char unknown_30[2];
    unsigned char unknown_32;
    unsigned char unknown_33[5];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    int getMetatypeCount() const { return metatypes.size(); }
    const MetatypeInfo &getMetatype(int metatype) const { return metatypes[metatype]; }

    unsigned char unknown_00[16];
    std::vector<MetatypeInfo> metatypes;
};

struct MetatypeSpawns {
    int metatype;
    int unknown_04;
    unsigned char unknown_08[28];
    int type;
    int unknown_28;
    int unknown_2c;
    bool hasVariants;
    int vehicleCount;
};

class SpawnMgr {
public:
    void CreateAllSpawnInstances();

    MetatypeList copCars[6];
    MetatypeList cops[6];
    void *chasedVehicle;
    int unknown_94;
    int forceRespawnTimer;
    bool isSpawning;
    bool isPaused;
    MetatypeSpawns spawns[1024];
};

void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint) { return CustomAlloc(size, file, line, hint); }

class SpawnZoneTweaker {
public:
    SpawnZoneTweaker(SpawnMgr *manager);

    unsigned char unknown_00[96];
};

static SpawnZoneTweaker *sTweaker;

void SpawnMgr::CreateAllSpawnInstances()
{
    for (int i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i) {
        const MetatypeInfo &info = GameObjectManager::sGom.getMetatype(i);
        spawns[i].unknown_04 = info.unknown_32;
        spawns[i].type = info.type;
        spawns[i].metatype = i;
        spawns[i].hasVariants = false;
        if (info.variants.size() == 0)
            continue;
        spawns[i].hasVariants = true;
        if (GameObjectManager::sGom.getMetatype(i).isVehicle) {
            for (int j = 0; j < info.variants.size(); ++j)
                copCars[info.variants[j]].push_back(static_cast<Metatype::Enum>(i));
        } else if (GameObjectManager::sGom.getMetatype(i).typeFlags & 2) {
            for (int j = 0; j < info.variants.size(); ++j)
                cops[info.variants[j]].push_back(static_cast<Metatype::Enum>(i));
        }
    }
    if (!sTweaker)
        sTweaker = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 352, 1)
            SpawnZoneTweaker(this);
}
