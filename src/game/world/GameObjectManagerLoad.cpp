// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Loading of game objects. Adapted in part from gangstar-mv-decomp
// src/game/world/GameObjectManager.cpp, which follows gangstar-wch-decomp.

#include "GameObjectManager.h"

extern "C" size_t strlen(const char *text);
extern "C" int memcmp(const void *a, const void *b, size_t count);

namespace std {

template <class T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

}

// Inlined comparison of a game string with a C string.
static inline bool operator==(const String &text, const char *other)
{
    const size_t size = text.size();
    const size_t otherSize = strlen(other);
    const int order = memcmp(text.c_str(), other, std::min(size, otherSize));
    return (order ? order : int(size - otherSize)) == 0;
}

static inline bool operator==(const String &text, const String &other)
{
    const size_t size = text.size();
    const size_t otherSize = other.size();
    const int order = memcmp(text.c_str(), other.c_str(), std::min(size, otherSize));
    return (order ? order : int(size - otherSize)) == 0;
}

extern int gNumGameObjects;

namespace {

enum SpawnRecordType {
    SPAWN_POINT_RECORD = 14,
    SPAWN_ZONE_RECORD = 15
};

}

LevelObject *GameObjectManager::CreateGameObjectFromMetatype(int metatype)
{
    BufferStream buffer(1, metatypes[metatype].size, metatypes[metatype].data);
    DataStream stream(buffer, DataStream::LittleEndian);
    return LoadGameObject(stream);
}

void GameObjectManager::LoadSpawnPoints(const char *filename)
{
    ResStream buffer(filename, 1);
    if (buffer.isOpen) {
        DataStream stream(buffer, DataStream::LittleEndian);
        const int count = stream.ReadInt();
        for (int i = 0; i < count; ++i) {
            const int size = stream.ReadInt();
            const int end = stream.Tell() + size;
            const int type = stream.Peek4();
            if (type == SPAWN_POINT_RECORD || type == SPAWN_ZONE_RECORD)
                LoadGameObject(stream);
            if (stream.Tell() != end)
                stream.Seek(end, 0);
        }
    }
}

// Loads the objects of a level; the spawn points are left to LoadSpawnPoints().
void GameObjectManager::Load(const String &filename)
{
    ResStream buffer(filename.c_str(), 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    const int count = stream.ReadInt();
    gNumGameObjects += count;
    for (int i = 0; i < count; ++i) {
        const int size = stream.ReadInt();
        const int end = stream.Tell() + size;
        const int type = stream.Peek4();
        if (type == SPAWN_POINT_RECORD || type == SPAWN_ZONE_RECORD) {
            if (stream.Tell() != end)
                stream.Seek(end, 0);
        } else {
            LevelObject *object = LoadGameObject(stream);
            if (stream.Tell() != end)
                stream.Seek(end, 0);
            if (object) {
                unsigned int mask = 1;
                if ((object->flags & mask) == mask || (object->flags & 2))
                    Add(object, object->getFrameActions());
                else
                    Add(object, 2);
            }
        }
    }
    ConnectTeleportNodes();
}

class SpawnZone {
public:
    char unknown_00[188];
    String name;
};

class SpawnMgr {
public:
    static SpawnMgr *Get();
    void GetAllSpawnZones(std::vector<SpawnZone *> &zones);
};

// Looks for an object by name in every list, then by alias, then among the spawn zones.
LevelObject *GameObjectManager::GetGameObjectByName(const char *name, bool replace) const
{
    for (int i = 0; i < LIST_COUNT; ++i) {
        LevelObject *object = lists[i].GetGameObjectByName(name, true, replace);
        if (object)
            return object;
    }
    for (int i = 0; i < aliases.size(); ++i)
        if (aliases[i].name.compare(name) == 0)
            return aliases[i].object;
    std::vector<SpawnZone *> zones;
    SpawnMgr::Get()->GetAllSpawnZones(zones);
    const size_t count = zones.size();
    for (int i = 0; i < count; ++i)
        if (zones[i]->name == name)
            return reinterpret_cast<LevelObject *>(zones[i]);
    return 0;
}

// Returns the index of the detail profile with this name, or 255.
unsigned char GameObjectManager::GetLodProfileFromName(const String &name) const
{
    for (size_t i = 0; i < lodProfiles.size(); ++i)
        if (name == lodProfiles[i].name)
            return i;
    return 255;
}
