// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "GameObject.h"
#include "GameObjectType.h"

typedef glitch::core::vector3d<float> Vector3;

extern "C" double cos(double value);
extern "C" double sin(double value);
extern "C" long lrand48();

inline Vector3 operator+(const Vector3 &first, const Vector3 &second)
{
    Vector3 result(first);
    result.X += second.X;
    result.Y += second.Y;
    result.Z += second.Z;
    return result;
}

// The engine has this as a member of vector3d.
inline void rotateXYBy(Vector3 &vector, double degrees, const Vector3 &center)
{
    degrees *= 0.017453292519943295;
    const float cosine = static_cast<float>(cos(degrees));
    const float sine = static_cast<float>(sin(degrees));
    vector.X -= center.X;
    vector.Y -= center.Y;
    vector = Vector3(vector.X * cosine - vector.Y * sine, vector.X * sine + vector.Y * cosine, vector.Z);
    vector.X += center.X;
    vector.Y += center.Y;
}

namespace Structs {

struct VendingMachine : GameObject {
};

}

class InGameTextLayout {
public:
    void showTutorial(int titleId, int textId, int unknown);
    void closeTutorial();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    void taggedKilled();
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int flags; // The first bit allows tutorials; meaning inferred.
};

class Character : public LevelObject {
public:
    bool isPlayer() const;
};

class Player : public Character {
public:
    int getCash();
    void subCash(int amount);
    void setClosestGameObject(GameObject *object);

    static Player *s_player;
};

namespace vox {

class EmitterHandle {
public:
    virtual ~EmitterHandle();

private:
    long long identifier;
    int unknown_10[6]; // size inferred from the caller's frame
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name, const Vector3 &position, int unknown_3, bool unknown_4, float unknown_5);
};

class Item {
public:
    static void drop(int metatype, Vector3 position, int amount, bool unknown);
};

// Name inferred: a random point in front of an object. Taking both vectors by value gives the retail stack frame.
inline Vector3 getPointInCone(Vector3 position, Vector3 direction, int spread, int offset, int distance)
{
    rotateXYBy(direction, lrand48() % spread - offset, Vector3(0.0f, 0.0f, 0.0f));
    return position + direction * (lrand48() % distance + 100);
}

// Sells drinks; its stock comes back one drink at a time.
class VendingMachine : public GameObject {
public:
    VendingMachine(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual ~VendingMachine() {}
    virtual void Update(int elapsed);
    virtual void clean();
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);
    virtual void repair(bool force);
    virtual void OnEvent(GameObject::Event event, void *source);

    static VendingMachine *New(bool unknown);
    static VendingMachine *NewAndLoad(DataStream &stream, bool unknown);
    static VendingMachine *NewAndLoad(const Structs::VendingMachine &data, bool unknown);
    void RechargeDrinks();

    // Both names are inferred; two inlined levels reproduce the order of the temporaries in the retail frame.
    Vector3 getRandomFrontPoint(int spread, int offset, int distance) const
    {
        return getPointInCone(GetPosition(), GetFront(), spread, offset, distance);
    }
    Vector3 getDropPosition(int spread, int offset, int distance) const
    {
        return getRandomFrontPoint(spread, offset, distance);
    }

    static const glf::Rtti sRtti;
    static bool s_vendingMachineTutorial;

private:
    // Names inferred from their use in Update and from the initial values.
    int price;
    int unknown_10c;
    int unknown_110;
    int drinks;
    int maximumDrinks;
    int rechargeDelay;
    int rechargeTimer;
    bool tutorialVisible;
    static GameObjectType::Enum sType;
};

const glf::Rtti *VendingMachine::GetRtti() const
{
    return &sRtti;
}

VendingMachine *VendingMachine::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) VendingMachine(unknown);
}

VendingMachine *VendingMachine::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::VendingMachine data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

VendingMachine *VendingMachine::NewAndLoad(const Structs::VendingMachine &data, bool unknown)
{
    VendingMachine *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

VendingMachine::VendingMachine(bool unknown)
    : GameObject(unknown), price(20), unknown_10c(1), unknown_110(2), drinks(5), maximumDrinks(5),
      rechargeDelay(15000), tutorialVisible(false)
{
}

void VendingMachine::Update(int elapsed)
{
    GameObject::Update(elapsed);
    if (destroyed)
        return;
    if (drinks < maximumDrinks) {
        rechargeTimer -= elapsed;
        if (rechargeTimer < 0) {
            rechargeTimer = 0;
            ++drinks;
            if (drinks < maximumDrinks)
                rechargeTimer = rechargeDelay;
        }
    }
    Vector3 position;
    position = GetPosition();
    if ((position - Player::s_player->GetPosition()).getLengthSQ() < 62500.0f) {
        Player::s_player->setClosestGameObject(this);
        if ((StoryManager::getInstance()->flags & 1) && !s_vendingMachineTutorial
            && !ScriptManager::getInstance()->isInCinematic()) {
            s_vendingMachineTutorial = true;
            tutorialVisible = true;
            if (MenuMgr::getInstance()->textLayout)
                MenuMgr::getInstance()->textLayout->showTutorial(12600, 12601, 0);
        }
    } else if (tutorialVisible) {
        if (MenuMgr::getInstance()->textLayout)
            MenuMgr::getInstance()->textLayout->closeTutorial();
        tutorialVisible = false;
    }
}

// The names of both metatypes and of the amount are inferred.
enum { DROPPED_CASH = 320, DROPPED_DRINK = 206, DRINK_AMOUNT = 20 };

// Sells a drink to the player, or scatters cash and drinks when the machine is destroyed.
void VendingMachine::OnEvent(GameObject::Event event, void *source)
{
    switch (event) {
    case EVENT_DESTROYED: {
        if (animation) {
            animation->setLoop(false);
            animation->setClip("explosion");
        }
        SoundManager::getInstance()->play("vending_machine_destroyed", GetPosition(), 0, true, 0.0f);
        if (objectFlags & OBJECT_TAGGED_FOR_KILL) {
            tagForKill(false, true);
            ScriptManager::getInstance()->taggedKilled();
        }
        const int cashCount = lrand48() % unknown_110;
        for (int i = 0; i <= cashCount; ++i) {
            Item::drop(DROPPED_CASH, getDropPosition(90, 45, 200), -1, true);
        }
        const int drinkCount = lrand48() % unknown_10c;
        for (int i = 0; i <= drinkCount; ++i) {
            Item::drop(DROPPED_DRINK, getDropPosition(90, 45, 200), DRINK_AMOUNT, true);
        }
        break;
    }
    case EVENT_USED: {
        Player *player = static_cast<Player *>(source);
        if (player->isPlayer() && drinks > 0) {
            if (player->getCash() > price) {
                SoundManager::getInstance()->play("sfx_vending_machine", GetPosition(), 0, true, 0.0f);
                Item::drop(DROPPED_DRINK, getDropPosition(120, 60, 150), DRINK_AMOUNT, true);
                rechargeTimer = rechargeDelay;
            }
            player->subCash(price);
            --drinks;
        }
        break;
    }
    }
}

void VendingMachine::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    GameObject::Load(data, factory);
    price = data.unknown_64;
    unknown_10c = data.unknown_94[2];
    unknown_110 = data.unknown_94[1];
    maximumDrinks = data.unknown_94[0];
    drinks = maximumDrinks;
    rechargeDelay = data.unknown_94[3] * 1000;
    rechargeTimer = 0;
}

void VendingMachine::clean()
{
    GameObject::clean();
}

void VendingMachine::repair(bool force)
{
    GameObject::repair(force);
}

void VendingMachine::RechargeDrinks()
{
    drinks = 5;
}

GameObjectType::Enum VendingMachine::sType = GameObjectType::VENDING_MACHINE;
