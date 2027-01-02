// FLAGS: -fno-strict-aliasing -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it NativeSelectWeaponEquipItem() has 304 bytes in place of 328.

namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return m_env->m_stack[m_firstArg - index]; }

    ASValue *m_result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *m_env;
    int m_argCount;
    int m_firstArg;
};

}

class WeaponInfos;

class Weapon {
public:
    bool isLocked() const;

    unsigned char unknown_00[80];
    int m_type; // name inferred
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

    Weapon *getWeaponInList(int index, WeaponInfos &weapons);

private:
    int unknown_00;
};

class Player {
public:
    void addWeapon(int index, bool equip);

    static Player *s_player;

    unsigned char unknown_000[1792];
    WeaponInfos *m_weapons;
};

struct MenuPlayerHolder {
    unsigned char unknown_00[12];
    Player *m_player;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[28];
    MenuPlayerHolder *unknown_1c;
};

void NativeSelectWeaponEquipItem(const gameswf::FunctionCall &call)
{
    int index = (int)call.arg(0).toNumber();
    Player *player = Player::s_player;
    Player *menuPlayer = MenuMgr::getInstance()->unknown_1c->m_player;
    if (index == 0)
        index = 1;

    Weapon *weapon = WeaponManager::getInstance()->getWeaponInList(index, *player->m_weapons);
    if (!weapon || weapon->isLocked())
        return;

    // Weapon types 326, 268 and 248 are not equipped at once.
    bool equip;
    if (weapon->m_type == 326)
        equip = false;
    else if (weapon->m_type == 268)
        equip = false;
    else
        equip = weapon->m_type != 248;
    player->addWeapon(index, equip);
    menuPlayer->addWeapon(index, true);
}
