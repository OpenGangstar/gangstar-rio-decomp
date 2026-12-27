// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

class ShopItemManager {
public:
    void UnlockAllWeapons();
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17aec];
    ShopItemManager *shopItemManager;
};

class WeaponInfos;

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void unlockAllWeapons(WeaponInfos &infos);
};

// Partial layout.
class Player {
public:
    static Player *s_player;

    unsigned char unknown_00[0x700];
    WeaponInfos *weaponInfos;
};

void buyUnlockWeapons(bool)
{
    Application::s_application->shopItemManager->UnlockAllWeapons();
    WeaponManager::getInstance()->unlockAllWeapons(*Player::s_player->weaponInfos);
}
