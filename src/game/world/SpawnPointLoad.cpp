// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// SpawnPoint::Load, apart from the rest of the class because it needs the level record.

#include "SpawnMgr.h"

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
inline int compare(const char *left, const char *right, size_t length)
{
    return memcmp(left, right, length);
}

inline size_t findText(const GameString &string, const char *text, size_t position, size_t length)
{
    const size_t size = string.size();
    const char *const data = string.c_str();
    if (length <= size) {
        for (; position <= size - length; ++position)
            if (data[position] == text[0] && compare(data + position + 1, text + 1, length - 1) == 0)
                return position;
    }
    return static_cast<size_t>(-1);
}

// Kept with "used": retail weighs the search as a function of its own, which puts the loop in line.
// Stand-in for callers elsewhere in the retail file: without used SpawnPoint::Load does not match.
static inline __attribute__((used)) bool contains(const GameString &string, const char *text)
{
    return findText(string, text, 0, __builtin_strlen(text)) != static_cast<size_t>(-1);
}

void SpawnPoint::Load(const Structs::SpawnPoint &data)
{
    SetPosition(Vector3(data.position[0], data.position[1], data.position[2]));
    SetRotation(glitch::core::quaternion(data.rotation[1] / 2147483647.0, data.rotation[2] / 2147483647.0,
                                         data.rotation[3] / 2147483647.0, data.rotation[0] / 2147483647.0));
    setSpawnType(data.spawnType, data.unknown_74);
    // One variable holds the requested and then the accepted metatype; two exchange r7, r8 and r9.
    int index = manager->GetMetatypeFromName(data.metatypeName.c_str());
    setMetatype(index);
    index = metatype;
    if (!gSpawnMgr.spawns[index].constants) {
        gSpawnMgr.spawns[index].isParked = contains(data.metatypeName, "Parked");
        gSpawnMgr.spawns[index].constants = info->constants;
        gSpawnMgr.spawns[index].metatypes.resize(data.metatypes.size());
        for (size_t i = 0; i < gSpawnMgr.spawns[index].metatypes.size(); ++i)
            gSpawnMgr.spawns[index].metatypes[i] = data.metatypes[i];
        gSpawnMgr.spawns[index].type = getGameObjectType();
    }
}
