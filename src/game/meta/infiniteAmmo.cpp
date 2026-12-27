// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class WeaponInfos;

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void unlimitedAmmo(WeaponInfos &weapon, bool unlimited);
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x700];
    WeaponInfos *weapon;
};

// Debug command: toggles unlimited ammunition for the current weapon.
void infiniteAmmo(bool enabled)
{
    WeaponManager::getInstance()->unlimitedAmmo(*Player::s_player->weapon, enabled);
}
