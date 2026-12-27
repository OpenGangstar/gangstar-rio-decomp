// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted in part from gangstar-mv-decomp src/game/world/GameObjectManager.cpp, which follows
// gangstar-wch-decomp.

#include "GameObjectManager.h"

extern "C" int strncasecmp(const char *a, const char *b, size_t count);

namespace std {

// Retail calls the shared copy.
template <>
void vector<GameObjectManager::LevelObjectListenerInfo>::resize(size_t count,
                                                                GameObjectManager::LevelObjectListenerInfo value);

}

extern bool gDebugLevelObjectEnableAndDisable;
extern bool gDebugRemoveAndDestroy;

class Teleport {
public:
    static void PairUpTeleports();
};

class Player {
public:
    static LevelObject *s_player;
};

class SpawnPoint {
public:
    static void releaseSpawnObject(LevelObject *object);
};

class NPCRoundRobinManager {
public:
    static NPCRoundRobinManager *getInstance();
    void AddObject(Character *character);
    void Remove(Character *character);
};

// Constructors of each object type, filled in by Register().
struct ObjectFactory {
    GameObjectType::Enum type;
    const char *name;
    NewFunction create;
    NewAndLoadFunction load;
};

ObjectFactory gRegLevelObjects[50];
int gNumLevelObjectsRegistered;

void GameObjectManager::Register(GameObjectType::Enum type, const char *name, NewFunction create,
                                 NewAndLoadFunction load)
{
    gRegLevelObjects[gNumLevelObjectsRegistered].load = load;
    gRegLevelObjects[gNumLevelObjectsRegistered].create = create;
    gRegLevelObjects[gNumLevelObjectsRegistered].name = name;
gRegLevelObjects[gNumLevelObjectsRegistered].type = type;
    ++gNumLevelObjectsRegistered;
}

void GameObjectManager::addToGrid(LevelObject *object)
{
    if (!object)
        return;
    Cell *oldCell = object->cell;
    const vector3df position = object->GetPosition();
    const int row = (position.Y - gridArea.top) / (gridArea.bottom - gridArea.top);
    const int column = (position.X - gridArea.left) / (gridArea.right - gridArea.left);
    Cell *cell = &grid[row][column];
    if (oldCell != cell) {
        if (oldCell)
            oldCell->remove(object);
        object->cell = cell;
    }
}

void GameObjectManager::removeFromGrid(LevelObject *object)
{
    if (object->cell) {
        object->cell->remove(object);
        object->cell = 0;
    }
}

void GameObjectManager::Update()
{
}

void GameObjectManager::freeHighlights()
{
}

GameObjectManager::GameObjectManager() : clearing(false)
{
}

bool GameObjectManager::isCritter(LevelObject *object)
{
    return object && isCritter(object->metatype);
}

bool GameObjectManager::isCritter(int)
{
    return false;
}

bool GameObjectManager::isAirplane(int metatype)
{
    return sGom.metatypes[metatype].type == GameObjectType::AIRPLANE;
}

bool GameObjectManager::isJetpack(int metatype)
{
    return sGom.metatypes[metatype].type == GameObjectType::JETPACK;
}

bool GameObjectManager::isProjectile(const LevelObject *object)
{
    return sGom.metatypes[object->metatype].type == GameObjectType::PROJECTILE;
}

void GameObjectManager::ConnectTeleportNodes()
{
    Teleport::PairUpTeleports();
}

LevelObject *GameObjectManager::SpawnGameObject(int metatype)
{
    LevelObject *object = CreateGameObjectFromMetatype(metatype);
    Add(object, object->getFrameActions());
    String().swap(object->name);
    return object;
}

LevelObject *GameObjectManager::Remove(LevelObject *object)
{
    if (object->objectList) {
        NPCRoundRobinManager::getInstance()->Remove(reinterpret_cast<Character *>(object));
        return object->objectList->Remove(object);
    }
    return 0;
}

LevelObject *GameObjectManager::RemoveAndDestroy(LevelObject *object)
{
    if (!object)
        return 0;
    if (gDebugRemoveAndDestroy)
        glf::Console::Println("RemoveAndDestroy [id: %i] [metatype: %s] [name: %s] [alias: %s]\n", 0,
                              metatypes[object->metatype].name, object->name.c_str(), GetAlias(object));
    if (object->metatypeInfo->hasFlag(MetatypeInfo::FLAG_CHARACTER)) {
        if (object->objectList && object->objectList->GetObjectFrameAction() == 0)
            NPCRoundRobinManager::getInstance()->Remove(reinterpret_cast<Character *>(object));
    }
    return object->objectList->RemoveAndDestroy(object);
}

GameObjectList *GameObjectManager::getObjectList(int list)
{
    return &lists[list];
}

void GameObjectManager::Add(LevelObject *object, int list)
{
    lists[list].Add(object, false);
    if (object->metatypeInfo->hasFlag(MetatypeInfo::FLAG_CHARACTER) && list == 0)
        NPCRoundRobinManager::getInstance()->AddObject(reinterpret_cast<Character *>(object));
}

void GameObjectManager::Add(LevelObject *object)
{
    Add(object, object->getFrameActions());
}

LevelObject *GameObjectManager::GetFirst(int list) const
{
    return lists[list].GetFirst();
}

void GameObjectManager::Clear()
{
    clearing = true;
    lists[0].Clear();
    lists[1].Clear();
    lists[2].Clear();
    lists[3].Clear();
    lists[4].Clear();
    clearing = false;
}

NPC *GameObjectManager::spawnNPC(int metatype, int unknown, vector3df position, TriangleUID)
{
    NPC *npc = spawnNPC(metatype, unknown, -1);
    LevelObject *object = reinterpret_cast<LevelObject *>(npc);
    object->OnSpawn();
    object->SetPosition(position);
    const aabbox3df *box;
    PhysicAttributes *physics = object->physics;
    const vector3df start = object->GetPosition();
    box = &object->getBoundingBox();
    physics->Init(start, box->MaxEdge.Z - box->MinEdge.Z);
    object->SetPosition(position);
    return npc;
}

void GameObjectManager::testGameObjects(int list, bool (*condition)(LevelObject *),
                                        void (*action)(LevelObject *))
{
    LevelObject *next = sGom.GetFirst(list);
    while (next) {
        LevelObject *object = next;
        next = object->next;
        if (condition(object))
            action(object);
    }
}

bool GameObjectManager::HasAlias(const LevelObject *object) const
{
    for (std::vector<Alias>::const_iterator it = aliases.begin(); it != aliases.end(); ++it)
        if ((*it).object == object)
            return true;
    return false;
}

void GameObjectManager::printAlias() const
{
    glf::Console::Println("Alias:");
    for (std::vector<Alias>::const_iterator it = aliases.begin(); it != aliases.end(); ++it)
        glf::Console::Println("\t[%s] assigned to [id: %i] [metatype: %s] [name: %s]\n", (*it).name.c_str(), 0,
                              metatypes[(*it).object->metatype].name, (*it).object->name.c_str());
}

const char *GameObjectManager::GetAlias(const LevelObject *object) const
{
    for (std::vector<Alias>::const_iterator it = aliases.begin(); it != aliases.end(); ++it)
        if ((*it).object == object)
            return (*it).name.c_str();
    return 0;
}

void GameObjectManager::RequestOwnership(LevelObject *object, LevelObjectOwner *owner)
{
    object->owner = owner;
}

void GameObjectManager::ReleaseOwnedObjects(LevelObjectOwner *owner)
{
    for (int i = 0; i < LIST_COUNT; ++i)
        for (LevelObject *object = GetFirst(i); object; object = object->next)
            if (object->owner == owner)
                object->owner = 0;
}

bool GameObjectManager::HasOwner(LevelObject *object)
{
    return object->owner != 0;
}

void GameObjectManager::RemoveAllInteractions()
{
    interactions.clear();
}

const std::vector<Interaction> &GameObjectManager::GetInteractions() const
{
    return interactions;
}

void GameObjectManager::enable(LevelObject *object)
{
    object->enable();
    object->flags &= ~LevelObject::FLAG_UNKNOWN_800;
    object->onSetLod(0);
    if (gDebugLevelObjectEnableAndDisable)
        glf::Console::Println("ENABLED [id: %i] [metatype: %s] [name: %s] [alias: %s]\n", 0,
                              metatypes[object->metatype].name, object->name.c_str(), GetAlias(object));
}

LevelObject *GameObjectManager::disable(LevelObject *object, bool purging)
{
    const bool valid = object && Player::s_player != object;
    if (valid) {
        LevelObject *next = object->next;
        size_t i = 0;
        while (i < listeners.size()) {
            if (listeners[i].object == object && (listeners[i].events & LISTEN_DISABLE)) {
                listeners[i].listener->onEvent(LISTEN_DISABLE, object);
                removeListenerIdx(i);
            } else if (reinterpret_cast<IEventTarget *>(listeners[i].listener) == object) {
                removeListenerIdx(i);
            } else {
                ++i;
            }
        }
        SetInteraction(object, -1, -1, -1, -1, -1.0f);
        if (gDebugLevelObjectEnableAndDisable)
            glf::Console::Println("DISABLED [id: %i] [metatype: %s] [name: %s] [alias: %s]\n", 0,
                                  metatypes[object->metatype].name, object->name.c_str(), GetAlias(object));
        if (!purging && !clearing)
            delayedDelete(object);
        else
            removeFromGame(object);
        return next;
    }
    return 0;
}

// Deletes the objects that delayedDelete() moved to the last list.
void GameObjectManager::purge()
{
    LevelObject *next = GetFirst(LIST_PURGED);
    while (next) {
        LevelObject *object = next;
        next = object->next;
        if (object->canDelete())
            removeFromGame(object);
    }
}

LevelObject *GameObjectManager::removeFromGame(LevelObject *object)
{
    if (!clearing)
        object->notifyLevelObjectOfDespawn();
    LevelObject *next = object->next;
    RemoveAlias(object);
    SetInteraction(object, -1, -1, -1, -1, -1.0f);
    if (object->isActor()) {
        if (object->flags & LevelObject::FLAG_SPAWNED) {
            SpawnPoint::releaseSpawnObject(object);
            object->disable();
            RemoveAndDestroy(object);
        } else {
            object->disable();
        }
    } else if (object->flags & LevelObject::FLAG_SPAWN_POINT) {
        SpawnPoint::releaseSpawnObject(object);
        Remove(object);
    } else {
        object->OnDespawn();
        RemoveAndDestroy(object);
    }
    return next;
}

void GameObjectManager::removeListenerIdx(int index)
{
    const int count = listeners.size();
    if (count > 0) {
        listeners[index] = listeners[count - 1];
        listeners.resize(count - 1);
    }
}

GameObjectManager::LevelObjectListenerInfo *GameObjectManager::findListener(const LevelObjectListener *listener,
                                                                            const LevelObject *object)
{
    for (int i = 0; i < listeners.size(); ++i)
        if (listeners[i].listener == listener && listeners[i].object == object)
            return &listeners[i];
    return 0;
}

bool GameObjectManager::isBeingPurged(const LevelObject *object) const
{
    return object->objectList == &lists[LIST_PURGED];
}

// Removes an object from play and returns the next object to visit.
LevelObject *GameObjectManager::despawn(LevelObject *object)
{
    if (HasOwner(object))
        return object->next;
    if (object->isActor()) {
        LevelObject *next = object->next;
        if (object->flags & LevelObject::FLAG_SPAWNED) {
            object->notifyLevelObjectOfDespawn();
            SpawnPoint::releaseSpawnObject(object);
            disable(object, false);
            RemoveAndDestroy(object);
        } else {
            disable(object, false);
        }
        return next;
    }
    object->OnDespawn();
    LevelObject *next;
    if ((object->flags & LevelObject::FLAG_SPAWN_POINT)
        && (object->metatypeInfo->type == 10 || object->metatypeInfo->isVehicle)) {
        SpawnPoint::releaseSpawnObject(object);
        next = Remove(object);
    } else {
        next = RemoveAndDestroy(object);
    }
    return next;
}

void GameObjectManager::Print()
{
    for (int i = 0; i < LIST_COUNT; ++i) {
        glf::Console::Println("\n\nLIST %i\n\n", i);
        lists[i].Print();
    }
}
