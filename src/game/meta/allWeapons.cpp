// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class WeaponInfos;

class ShopItemManager {
public:
    void UnlockAllWeapons();
    void BuyAllWeapons();
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17aec];
    ShopItemManager *shopItemManager;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void unlockAllWeapons(WeaponInfos &weapon);
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x700];
    WeaponInfos *weapon;
};

class GSCashShopMenu {
public:
    void askForClosing();

    unsigned char unknown_00[0x11];
    bool unknown_11;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State>
    State *getStateT();
};

// Debug command: unlocks and buys every weapon, then closes the cash shop.
void allWeapons(bool)
{
    Application::s_application->shopItemManager->UnlockAllWeapons();
    Application::s_application->shopItemManager->BuyAllWeapons();
    WeaponManager::getInstance()->unlockAllWeapons(*Player::s_player->weapon);
    StateMachine::getInstance()->getStateT<GSCashShopMenu>()->askForClosing();
    StateMachine::getInstance()->getStateT<GSCashShopMenu>()->unknown_11 = true;
}
