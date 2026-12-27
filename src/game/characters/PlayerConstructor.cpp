// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The constructor of Player, apart from Player.cpp because it needs the consumables and Box2D. The names of
// the state bits are not known.

#include "PlayerTypes.h"

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
};

class MedkitConsumable : public ConsumableItem {
public:
    MedkitConsumable(Player *player);

private:
    unsigned char unknown_04[20];
};

class BloodlustConsumable : public ConsumableItem {
public:
    BloodlustConsumable(Player *player);

private:
    unsigned char unknown_04[20];
};

class VoodooScrollConsumable : public ConsumableItem {
public:
    VoodooScrollConsumable(Player *player);

private:
    unsigned char unknown_04[20];
};

class DefenseConsumable : public ConsumableItem {
public:
    DefenseConsumable(Player *player);

private:
    unsigned char unknown_04[20];
};

class CharacterSFXManager {
public:
    CharacterSFXManager();
    int getSoundSet(const char *name) const;

    static CharacterSFXManager *getInstance()
    {
        if (!s_instance)
            s_instance = new ("../../sources/IO/Audio/CharacterSFXManager.h", 49, 1) CharacterSFXManager();
        return s_instance;
    }

private:
    static CharacterSFXManager *s_instance;

    unsigned char unknown_00[20];
};

#define PLAYER_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Player.cpp"

Player::Player(bool unknown)
    : Character(unknown), areInputsInside(false), unknown_b0d(false), isMeleeZoomed(false), nitros(0),
      bloodlustTimer(0), bloodlustEnding(false), lastKillTime(0), killStreakDelay(10000), killStreak(0),
      currentConsumable(0), unknown_b6e(false), unknown_b6f(false), unknown_b88(0.0f), lastUsedVehicle(0),
      closestShop(0), closestGameObject(0), unknown_b9c(true), unknown_b9d(false), destinationMoveX(0.0f),
      unknown_ba4(false), destinationCancelTime(0), savedWeapon(-1), unknown_bb0(false), customs(0),
      unknown_bec(0), unknown_c08(0.0f), isRichAsCroesus(false), unknown_c0d(false), cash(0),
      currentContext(CONTEXT_NONE), reputation(0), unknown_c48(0), distanceOnFoot(0), distanceByCar(0),
      distanceByChopper(0), distanceByBoat(0), driftDistance(0), jumpDistance(0), timeInCover(0), sprintTime(0),
      hasStoredPosition(false), storedTriangle(-1), followerCount(0), interaction(0), lvlupAnimation(0),
      switchWeaponLocked(false), lastRentMetatype(-1), unknown_ce4(-1), unknown_ce8(-1), safehouseCarPlace(0),
      safehouseBoatPlace(0), safehouseAirPlace(0), rentedVehicle(0), rentedCar(0), rentedBoat(0),
      rentedAircraft(0), oldLevelProgress(0), newLevelProgress(0)
{
    encode();
    unknown_b68[0] = false;
    unknown_b68[1] = false;
    unknown_b68[2] = false;
    unknown_b68[3] = false;
    unknown_b68[4] = false;
    unknown_b68[5] = false;
    consumables[0] = new (PLAYER_SOURCE, 1391, 1) MedkitConsumable(this);
    consumables[1] = new (PLAYER_SOURCE, 1392, 1) BloodlustConsumable(this);
    consumables[2] = new (PLAYER_SOURCE, 1393, 1) VoodooScrollConsumable(this);
    consumables[3] = new (PLAYER_SOURCE, 1394, 1) DefenseConsumable(this);
    customs.SetPlayer(this);
    weaponInfos = WeaponManager::getInstance()->grabWeaponInfos();
    s_player = this;
    Device *const device = Application::s_application->device;
    // Replaces the low eight bits of the state.
    const unsigned long long others = stateFlags >> 8;
    stateFlags = (others << 8) | 1;
    physicAttributes = new (PLAYER_SOURCE, 1406, 1) PhysicAttributes(1, 0, true);
    delockTarget();
    aimingTimer = 0;

    b2BodyDef definition;
    definition.type = 2;
    definition.zMin = 0.0f;
    definition.zMax = 1.85f;
    body = PhysicAttributes::s_world->CreateBody(&definition);
    physicAttributes->body = body;
    b2FixtureDef fixture;
    b2CircleShape circle;
    circle.radius = 0.3f;
    circle.zMin = 0.0f;
    circle.zMax = 1.85f;
    fixture.density = 1.0f;
    fixture.friction = 0.3f;
    fixture.filter.categoryBits = 2;
    fixture.filter.groupIndex = physicAttributes->collisionGroup + 1;
    fixture.shape = &circle;
    collisionFilter = fixture.filter;
    body->CreateFixture(&fixture);
    body->ResetMassData();
    b2MassData mass;
    mass.I = body->I
        + body->mass * (body->localCenter.x * body->localCenter.x + body->localCenter.y * body->localCenter.y);
    mass.center = body->localCenter;
    mass.mass = 0.0001f;
    body->SetMassData(&mass);

    createTime = device->timer->getRealTime();
    killStreakDelay = 10000;
    unknown_898 = 300;
    maxHealth = 300;
    health = 300;
    objectFlags = 3;
    unknown_6b0[0] = true;
    aiController->setBehavior(BehaviorManager::PLAYER);
    faction = 0;
    reinterpret_cast<int &>(unknown_8f0[12]) = CharacterSFXManager::getInstance()->getSoundSet("Angel");
}
