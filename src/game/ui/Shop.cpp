// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/ui/Shop.cpp.
// Shop::trigger is in ShopTrigger.cpp.

#include "../characters/Transformation.h"
#include "../world/GameObjectType.h"

typedef glitch::core::vector3d<float> Vec3;

namespace Structs {

struct Checkpoint : Marker {
    int unknown_64;
    int unknown_68;
    bool unknown_6c;
    bool unknown_6d;
    int radius;
    int unknown_74;
    bool unknown_78;
};

// Shops store a script number where other checkpoints have an unknown value.
struct CheckpointShop : Checkpoint {
    int getScriptId() const { return unknown_74; }
};

}

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool unknown);
    void deregisterForMapTracking(LevelObject* object);
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager* getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    unsigned char unknown_00[200];
    MiniMap* miniMap; // +200
};

class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ISceneNode* getCamera() const;
};

class GameObjectManager {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void Remove(LevelObject* object);

    void Add(LevelObject* object, int layer);
    template <class T>
    static LevelObject* NewAndLoad(DataStream& stream, bool unknown);
};

class Checkpoint : public Transformation {
public:
    Checkpoint(bool unknown);
    virtual const glf::Rtti* GetRtti() const;
    virtual glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters, bool unknown);
    virtual void enable();
    virtual ~Checkpoint() {}
    virtual void SetPosition(const Vec3& value);
    virtual bool isDead() const;
    virtual void Update(int elapsed);
    virtual void show();
    virtual void hide();

    void Load(const Structs::Checkpoint& data);

protected:
    int radius; // +136
    unsigned char unknown_8c[12];
};

class Shop : public Checkpoint {
public:
    enum { CarRental = 148, CarRepair = 150, Weapons = 151 };

    Shop(bool unknown);
    virtual const glf::Rtti* GetRtti() const;
    virtual ~Shop() {}
    virtual void Release();
    virtual void Update(int elapsed);

    static Shop* New(bool unknown);
    static LevelObject* NewAndLoad(DataStream& stream, bool unknown);
    static LevelObject* NewAndLoad(const Structs::CheckpointShop& data, bool unknown);
    static void resetAchievementCounters();

    void Load(const Structs::CheckpointShop& data);
    void lock();
    void unlock();
    bool unlocked() const;
    void trigger(bool enabled);
    bool triggered() const;
    int getId();

    static const glf::Rtti sRtti;
    static int s_numShopRental;

private:
    int shopId;         // +152
    int scriptId;       // +156
    bool triggerActive; // +160
    static GameObjectType::Enum sType;
};

class Vehicle : public LevelObject {
};

#define UNKNOWN_SLOT(n) virtual void unknown_slot_##n()

class Player : public LevelObject {
public:
    UNKNOWN_SLOT(260); UNKNOWN_SLOT(264); UNKNOWN_SLOT(268); UNKNOWN_SLOT(272); UNKNOWN_SLOT(276);
    UNKNOWN_SLOT(280); UNKNOWN_SLOT(284); UNKNOWN_SLOT(288); UNKNOWN_SLOT(292); UNKNOWN_SLOT(296);
    UNKNOWN_SLOT(300); UNKNOWN_SLOT(304); UNKNOWN_SLOT(308); UNKNOWN_SLOT(312); UNKNOWN_SLOT(316);
    virtual Vehicle* getVehicle(); // slot 320

    void setClosestShop(Shop* shop);
    bool hasState(unsigned long long state) const { return (stateFlags & state) == state; }

    static Player* s_player;

    unsigned char unknown_6c[2232 - 108];
    unsigned long long stateFlags; // +2232
    unsigned char unknown_8c0[2960 - 2240];
    Shop* closestShop; // +2960
};

const glf::Rtti* Shop::GetRtti() const
{
    return &sRtti;
}

Shop* Shop::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) Shop(unknown);
}

LevelObject* Shop::NewAndLoad(DataStream& stream, bool unknown)
{
    return GameObjectManager::NewAndLoad<Shop>(stream, unknown);
}

LevelObject* Shop::NewAndLoad(const Structs::CheckpointShop& data, bool unknown)
{
    Shop* shop = New(unknown);
    shop->Load(data);
    shop->WarmUp();
    return shop;
}

Shop::Shop(bool unknown) : Checkpoint(unknown), triggerActive(false)
{
}

void Shop::Release()
{
    MiniMap* map = CHudManager::getInstance()->miniMap;
    if (map)
        map->deregisterForMapTracking(this);
    LevelObject::Release();
}

void Shop::Load(const Structs::CheckpointShop& data)
{
    Checkpoint::Load(data);
    radius = data.radius;

    MiniMap* map = CHudManager::getInstance()->miniMap;
    if (map)
        map->registerForMapTracking(this, false);
    scriptId = data.getScriptId();
}

void Shop::resetAchievementCounters()
{
    s_numShopRental = 0;
}

void Shop::lock()
{
    MiniMap* map = CHudManager::getInstance()->miniMap;
    if (map)
        map->deregisterForMapTracking(this);
    disable();
}

// Shops far from the camera move to the deferred object list instead of being enabled.
void Shop::unlock()
{
    const Vec3 position = GetPosition();
    const float distanceSquared =
        (position - CameraManager::getInstance()->getCamera()->getPosition()).getLengthSQ();

    if (distanceSquared > 400000000.0f) {
        flags |= FLAG_ENABLED;
        // The object's manager is at +12.
        GameObjectManager*& manager = *reinterpret_cast<GameObjectManager**>(unknown_0c);
        manager->Remove(this);
        manager->Add(this, 1);
    } else {
        enable();
    }

    MiniMap* map = CHudManager::getInstance()->miniMap;
    if (map)
        map->registerForMapTracking(this, false);
}

bool Shop::unlocked() const
{
    return flags & FLAG_ENABLED;
}

bool Shop::triggered() const
{
    return triggerActive;
}

// Repair shops trigger while the player's car is within the radius; the other shops
// register as the player's closest shop.
void Shop::Update(int elapsed)
{
    Checkpoint::Update(elapsed);
    if (!(flags & FLAG_VISIBLE))
        return;

    switch (metatype) {
    case CarRepair:
        // The meaning of the two flags is not known.
        if (Player::s_player->hasState(0x100) && Player::s_player->hasState(0x800000)) {
            Vehicle* car = Player::s_player->getVehicle();
            if (car) {
                const int distanceSquared = static_cast<int>((car->GetPosition() - GetPosition()).getLengthSQ());
                if (distanceSquared < radius * radius) {
                    if (!triggerActive)
                        trigger(true);
                } else if (triggerActive) {
                    trigger(false);
                }
            }
        }
        break;
    default:
        if (static_cast<Checkpoint*>(this) != Player::s_player->closestShop) {
            float closest = static_cast<float>(radius * radius);
            if (Player::s_player->closestShop)
                closest = (Player::s_player->closestShop->GetPosition() - Player::s_player->GetPosition())
                              .getLengthSQ();
            if (closest > (GetPosition() - Player::s_player->GetPosition()).getLengthSQ())
                Player::s_player->setClosestShop(this);
        }
    }
}

int Shop::getId()
{
    return shopId;
}

GameObjectType::Enum Shop::sType = GameObjectType::SHOP;
