// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GSWeaponShopMenu::dtor, apart from GSWeaponShopMenu.cpp because the event tracker needs the
// strings of the standard library. The class views are partial.

#include "../app/GSMainTracking.h"

class StateMachine;

class StateBase {
public:
    virtual ~StateBase();

    int unknown_04;
};

class Weapon {
public:
    unsigned char unknown_00[80];
    int metatype;
};

// The weapons that the player carries, one for each slot.
struct Inventory {
    unsigned char unknown_00[176];
    Weapon *weapons[6];
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int level; // inferred: the event reports it plus one
    unsigned char unknown_680[128];
    Inventory *inventory;
};

class ShopItem {
public:
    unsigned char unknown_00[24];
    int unknown_18;
};

class ShopItemManager {
public:
    ShopItem *getShopItemByName(int name);
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[97004];
    ShopItemManager *shopItemManager;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }
    int getStringIdFromMetatype(int metatype);

private:
    int unknown_00;
};

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(const char *name, float fadeOut);
    vox::EmitterHandle playMenuSound(const char *name, bool looping); // not named in retail
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void resume();
};

class DayTime {
public:
    static DayTime *Get();

    unsigned char unknown_00[16];
    long long time;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

class GSWeaponShopMenu : public StateBase {
public:
    virtual ~GSWeaponShopMenu();
    virtual void dtor(const StateMachine *machine);
    void exitShop();

private:
    int unknown_08;
    bool isWeaponShop;
    long long savedTime;
    void *shop;
    Weapon *savedWeapons[6];
};

// Other functions of the retail unit fill this queue too. With a copy of its own for push GCC orders the
// spill slots of dtor as in retail.
template void std::queue<glot::CollectedEvent *>::push(glot::CollectedEvent *const &value);

// Reports every weapon that was changed in the shop, then leaves it and saves the game.
void GSWeaponShopMenu::dtor(const StateMachine *)
{
    for (int slot = 0; slot < 6; ++slot) {
        Weapon *const weapon = Player::s_player->inventory->weapons[slot];
        if (savedWeapons[slot] != weapon) {
            glot::TrackingManager::GetInstance()->AddEvent(20975, glot::eventPriorityNormal,
                Application::GetInstance()->shopItemManager->getShopItemByName(
                    WeaponManager::getInstance()->getStringIdFromMetatype(weapon->metatype))->unknown_18,
                Player::s_player->level + 1);
        }
    }
    exitShop();
    ScriptManager::getInstance()->resume();
    DayTime::Get()->time = savedTime;
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
    SoundManager::getInstance()->stop("shop", 0.0f);
    SoundManager::getInstance()->playMenuSound("menu_back", false);
}
