// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "GameObjectManager.h"

extern "C" long lrand48();

namespace std {

// Retail calls the shared copy.
template <>
size_t vector<int>::size() const;

}

namespace glitch {
namespace collada {
class CColladaFactory;
}
}

class Behavior;

class AIController {
public:
    void setBehavior(const Behavior *behavior);
};

class BehaviorManager {
public:
    static const Behavior *CHARACTER;
};

// The virtual functions follow the retail vtable; return types that are not used are assumed.
class Character : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual void getAttacker() const;
    virtual void updatePhysic(int);
    virtual bool updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;
    virtual void isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool);
    virtual void leaveCover(bool);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual int getWeapon() const;
    virtual void debug();
    virtual void damageArmor(int);
    virtual void damageAbsorbtion(int);
    virtual void notifyAttacked(LevelObject *);
    virtual void addHealth(int, bool);
    virtual AIController *getAIController() const;
    virtual void hasGun() const;
    virtual void isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float, float);
    virtual void isTargetable();
    virtual void canDetect(LevelObject *);
    virtual void getThreatFactor(LevelObject *);
    virtual void openVehicleDoor(Vehicle *);
    virtual void closeVehicleDoor(Vehicle *);
    virtual void forceVehicleDoor(Vehicle *, int);
    virtual void startEnterVehicle(Vehicle *, int);
    virtual void endEnterVehicle(Vehicle *, int);
    virtual void startExitVehicle(Vehicle *);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle *);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle *);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle *, int);
    virtual void endThrowOutOfVehicle(Vehicle *, int);
    virtual void startPushOutOfVehicle(Vehicle *, int);
    virtual void endPushOutOfVehicle(Vehicle *, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle *, bool);

    void removeCollisions(bool unknown);

    unsigned char unknown_54[2148];
    unsigned long long stateFlags;
};

class NPC : public Character {
};

// Passengers of a vehicle.
struct SeatList {
    int count;
    unsigned char unknown_04[8];
    LevelObject **occupants;
};

class Vehicle : public LevelObject {
public:
    void removeCollisions();

    // Seats a character, or frees the seat when there is none.
    void setOccupant(int seat, LevelObject *occupant)
    {
        if (seats.count > seat) {
            const bool wasShown = !occupant && seats.occupants[seat]->highlight != -1
                && seats.occupants[seat]->highlight == highlight;
            if (wasShown)
                showHighlight(-1);
            seats.occupants[seat] = occupant;
        }
    }

    unsigned char unknown_54[560];
    std::vector<int> driverMetatypes; // Name inferred.
    unsigned char unknown_290[1344];
    SeatList seats;
};

class TrainCar : public Vehicle {
public:
    void removeCollisions();
};

class Lock {
public:
    static Lock *getInstance();
    void setTarget(LevelObject *target, bool unknown);
    LevelObject *getTarget() const { return target; }

    int unknown_00;
    LevelObject *target;
};

class MiniMap {
public:
    void deregisterForMapTracking(LevelObject *object);
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    unsigned char unknown_00[200];
    MiniMap *miniMap;
};

static inline bool isTrainCar(const LevelObject *object)
{
    const int metatype = object->metatype;
    if (metatype == 505)
        return true;
    if (metatype == 214)
        return true;
    if (metatype == 344)
        return true;
    if (metatype == 236)
        return true;
    if (metatype == 77)
        return true;
    return false;
}

// Removes an object from the world, but keeps it in the last list until purge().
void GameObjectManager::delayedDelete(LevelObject *object)
{
    if (object == Lock::getInstance()->getTarget())
        Lock::getInstance()->setTarget(0, true);
    if (object->sceneNode)
        object->hide(true);
    if (isTrainCar(object))
        static_cast<TrainCar *>(object)->removeCollisions();
    if (object->metatypeInfo->isVehicle)
        static_cast<Vehicle *>(object)->removeCollisions();
    else if (object->metatypeInfo->hasFlag(MetatypeInfo::FLAG_CHARACTER))
        static_cast<Character *>(object)->removeCollisions(false);
    object->flags &= ~LevelObject::FLAG_ON_MAP;
    MiniMap *miniMap = CHudManager::getInstance()->miniMap;
    if (miniMap)
        miniMap->deregisterForMapTracking(object);
    object->notifyLevelObjectOfDespawn();
    Remove(object);
    Add(object, LIST_PURGED);
}

// Seats an NPC in a vehicle. Without an NPC one is created, from the metatypes of the vehicle
// when none is given.
Character *GameObjectManager::spawnNPCInVehicle(Vehicle *vehicle, int metatype, NPC *npc)
{
    Character *character = npc;
    if (!character) {
        if (metatype == -1)
            metatype = vehicle->driverMetatypes[lrand48() % vehicle->driverMetatypes.size()];
        character = static_cast<Character *>(SpawnGameObject(metatype));
    }
    vehicle->setOccupant(0, character);
    character->SetPosition(vehicle->GetPosition());
    character->OnSpawn();
    character->SetPosition(vehicle->GetPosition());
    vehicle->setOccupant(0, 0);
    const PhysicBody *source = vehicle->physics->body;
    PhysicBody *body = character->physics->body;
    body->unknown_58 = source->unknown_58;
    body->unknown_5a = source->unknown_5a;
    character->getAIController()->setBehavior(BehaviorManager::CHARACTER);
    character->moveToVehicle(vehicle, true);
    character->stateFlags |= 0x800000;
    return character;
}
