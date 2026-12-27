// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Starts a random encounter script near the player from time to time. Members
// without a name in the binary are named after their use.

#include "../world/SpawnMgr.h"

extern "C" long lrand48();

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class Script {
public:
    enum eType { UNKNOWN_0 };

    void run();
    void update(int elapsed);

    unsigned char unknown_00[28];
    int state;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScript(int id, Script::eType type) const;
    const char *getScriptNameFromID(int id) const;
    void lockScript(Script *script);
};

class RandomEncountersTweaks {
public:
    virtual ~RandomEncountersTweaks();
};

extern RandomEncountersTweaks *gRandomEncountersTweaks;
extern bool gDebugRandomEncounter;
extern bool gDebugREMarker;

// One record of RandomEncounters.gmap.
struct RandomEncounter {
    int unknown_00;
    int unknown_04;
    int cars;
    int others;
    int people;
    int parentMarker;
    int spot;
    int script;
};

class RandomEncounterManager {
public:
    RandomEncounterManager();
    virtual ~RandomEncounterManager();

    void Start();
    void Stop(bool despawn);
    void update(int elapsed);
    void preSpawnEncounter();
    void spawnEncounter();
    void despawnEncounter();
    bool canSpawn(Vector3 position) const;
    int findRandomEncounter(LevelObject *spot) const;
    LevelObject *findRandomEncounterParentMarker(int metatype) const;
    LevelObject *findRandomEncounterSpot(Vector3 position, int metatype) const;
    LevelObject *findClosestRandomEncounterSpot(const Vector3 &position) const;
    LevelObject *findClosestRandomEncounterSpot(const Vector3 &position, int metatype) const;

private:
    int timer;
    int count;
    int lastParentMarker;
    bool isStopped;
    bool isReserved;
    std::vector<RandomEncounter, GameAllocator<RandomEncounter> > encounters;
    LevelObject *spot;
    LevelObject *parentMarker;
    RandomEncounter *encounter;
};

// Gives access to the protected members of any object.
class EncounterObject : public LevelObject {
public:
    static const EncounterObject *view(const LevelObject *object)
    {
        return static_cast<const EncounterObject *>(object);
    }
    using LevelObject::metatype;
    int getMetatype() const { return metatype; }
    int getType() const { return metatypeInfo->type; }
    const char *getName() const { return name.c_str(); }
    LevelObject *getNext() const { return reinterpret_cast<LevelObject *>(unknown_14); }
};

RandomEncounterManager::RandomEncounterManager()
    : timer(0), isStopped(false), isReserved(false), spot(0), parentMarker(0), encounter(0)
{
}

RandomEncounterManager::~RandomEncounterManager()
{
    delete gRandomEncountersTweaks;
    gRandomEncountersTweaks = 0;
}

void RandomEncounterManager::Start()
{
    isStopped = false;
}

void RandomEncounterManager::Stop(bool despawn)
{
    if (despawn)
        despawnEncounter();
    SpawnMgr::Get()->Reserve(0, 0, 0);
    isStopped = true;
}

void RandomEncounterManager::update(int elapsed)
{
    if (isStopped)
        return;
    timer -= elapsed;
    if (timer > 0) {
        if (isReserved && encounter && SpawnMgr::Get()->CanSpawnRandomEncounters())
            spawnEncounter();
    } else {
        if (encounter) {
            Script *script = ScriptManager::getInstance()->getScript(encounter->script, Script::UNKNOWN_0);
            if (script->state == 2)
                return;
        }
        despawnEncounter();
        preSpawnEncounter();
        timer = 20000;
    }
}

LevelObject *RandomEncounterManager::findRandomEncounterSpot(Vector3 position, int metatype) const
{
    return findClosestRandomEncounterSpot(position, metatype);
}

// Returns the index of the encounter that belongs to the spot, or -1.
int RandomEncounterManager::findRandomEncounter(LevelObject *spot) const
{
    const int metatype = EncounterObject::view(spot)->metatype;
    for (int i = 0; i < count; ++i) {
        if (encounters[i].spot == metatype)
            return i;
    }
    return -1;
}

LevelObject *RandomEncounterManager::findRandomEncounterParentMarker(int metatype) const
{
    if (gDebugREMarker)
        glf::Console::Println("SEARCHING FOR PARENT MARKER [%i]\n", metatype);
    for (const EncounterObject *marker = EncounterObject::view(GameObjectManager::sGom.GetFirst(3)); marker;
         marker = EncounterObject::view(marker->getNext())) {
        if (gDebugREMarker)
            glf::Console::Println("\t[%i %s]\n", marker->metatype, marker->getName());
        if (metatype == marker->getMetatype()) {
            if (gDebugREMarker)
                glf::Console::Println("SELECTED [%i %s]\n", metatype, marker->getName());
            return const_cast<EncounterObject *>(marker);
        }
    }
    if (gDebugREMarker)
        glf::Console::Println("NOT FOUND\n");
    return 0;
}

// Chooses the next encounter and reserves the objects that it needs.
void RandomEncounterManager::preSpawnEncounter()
{
    LevelObject *closest = findClosestRandomEncounterSpot(Player::s_player->GetPosition());
    RandomEncounter *next = 0;
    if (closest) {
        const int index = findRandomEncounter(closest);
        if (index != -1)
            next = &encounters[index];
    }
    if (next) {
        spot = closest;
        encounter = next;
        parentMarker = findRandomEncounterParentMarker(next->parentMarker);
    }
    if (!parentMarker) {
        despawnEncounter();
        return;
    }
    lastParentMarker = EncounterObject::view(parentMarker)->getMetatype();
    SpawnMgr::Get()->Reserve(encounter->cars, encounter->people, encounter->others);
    isReserved = true;
}

void RandomEncounterManager::spawnEncounter()
{
    Vector3 position = spot->GetPosition();
    glitch::core::quaternion rotation = spot->GetRotation();
    parentMarker->SetPosition(position);
    parentMarker->SetRotation(rotation);
    if (gDebugRandomEncounter)
        glf::Console::Println("Started random encounter [%s]\n",
                              ScriptManager::getInstance()->getScriptNameFromID(encounter->script));
    parentMarker->enable();
    Script *script = ScriptManager::getInstance()->getScript(encounter->script, Script::UNKNOWN_0);
    script->run();
    script->update(0);
    SpawnMgr::Get()->Reserve(0, 0, 0);
    isReserved = false;
}

void RandomEncounterManager::despawnEncounter()
{
    if (!spot)
        return;
    if (parentMarker) {
        if (gDebugRandomEncounter)
            glf::Console::Println("Stoped random encounter [%s]\n",
                                  ScriptManager::getInstance()->getScriptNameFromID(encounter->script));
        if (gDebugRandomEncounter)
            GameObjectManager::sGom.printAlias();
        ScriptManager::getInstance()->lockScript(
            ScriptManager::getInstance()->getScript(encounter->script, Script::UNKNOWN_0));
        GameObjectManager::sGom.disable(parentMarker, false);
        parentMarker = 0;
    }
    spot = 0;
    encounter = 0;
}

// Picks one of the reachable spots at random.
LevelObject *RandomEncounterManager::findClosestRandomEncounterSpot(const Vector3 &) const
{
    std::vector<LevelObject *, GameAllocator<LevelObject *> > spots;
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(3); object;
         object = EncounterObject::view(object)->getNext()) {
        if (EncounterObject::view(object)->getType() != 29)
            continue;
        if (EncounterObject::view(object)->metatype != lastParentMarker) {
            if (canSpawn(object->GetPosition()))
                spots.push_back(object);
        }
    }
    LevelObject *spot;
    switch (spots.size()) {
    case 0:
        spot = 0;
        break;
    default:
        spot = spots[lrand48() % spots.size()];
        break;
    }
    return spot;
}

extern "C" int abs(int value);

bool RandomEncounterManager::canSpawn(Vector3 position) const
{
    const Vector3 &inner = gSpawnMgr.GetInnerSpawnCenterCar();
    if (static_cast<float>(abs(static_cast<int>(inner.Z - position.Z))) >= 3000.0f)
        return false;
    position.Z = inner.Z;
    const Vector3 &outer = gSpawnMgr.GetOuterSpawnCenterCar();
    const float innerDistance = inner.getDistanceFromSQ(position);
    const float outerDistance = outer.getDistanceFromSQ(position);
    if (outerDistance > 36000000.0f)
        return false;
    return !(innerDistance < 12250000.0f);
}
