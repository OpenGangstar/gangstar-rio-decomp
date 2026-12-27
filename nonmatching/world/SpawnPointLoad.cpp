// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: SpawnPoint::Load: 1492 bytes, retail 1472: retail places the search for
// "Parked" before the rest and keeps the scaled metatype in r7 and r8 throughout.

#include "../../src/game/world/SpawnMgr.h"

extern "C" int memcmp(const void *left, const void *right, size_t size);

namespace Structs {
struct SpawnPoint {
    int unknown_00;
    GameString metatypeName;
    unsigned char unknown_08[56];
    int position[3];
    int unknown_4c;
    int rotation[4]; // W, X, Y, Z as fractions of the largest integer.
    unsigned char unknown_60[8];
    std::vector<Metatype::Enum, GameAllocator<Metatype::Enum> > metatypes;
    int unknown_74;
    int spawnType;
};
}

// basic_string::find of libstdc++, which LevelObject.h leaves out.
inline size_t findText(const GameString &string, const char *text, size_t position, size_t length)
{
    const size_t size = string.size();
    const char *const data = string.c_str();
    if (length <= size) {
        for (; position <= size - length; ++position)
            if (data[position] == text[0] && memcmp(data + position + 1, text + 1, length - 1) == 0)
                return position;
    }
    return static_cast<size_t>(-1);
}

void SpawnPoint::Load(const Structs::SpawnPoint &data)
{
    SetPosition(Vector3(data.position[0], data.position[1], data.position[2]));
    SetRotation(glitch::core::quaternion(data.rotation[1] / 2147483647.0, data.rotation[2] / 2147483647.0,
                                         data.rotation[3] / 2147483647.0, data.rotation[0] / 2147483647.0));
    setSpawnType(data.spawnType, data.unknown_74);
    setMetatype(manager->GetMetatypeFromName(data.metatypeName.c_str()));
    const int index = metatype;
    if (!gSpawnMgr.spawns[index].constants) {
        gSpawnMgr.spawns[index].isParked = findText(data.metatypeName, "Parked", 0, 6) != static_cast<size_t>(-1);
        gSpawnMgr.spawns[index].constants = info->constants;
        gSpawnMgr.spawns[index].metatypes.resize(data.metatypes.size());
        for (size_t i = 0; i < gSpawnMgr.spawns[index].metatypes.size(); ++i)
            gSpawnMgr.spawns[index].metatypes[i] = data.metatypes[i];
        gSpawnMgr.spawns[index].type = getGameObjectType();
    }
}
