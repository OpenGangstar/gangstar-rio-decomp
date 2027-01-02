// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class WeaponInfos;

extern bool gDebugSpritePlayerPosition;
extern bool gDebugSpriteFps;

class WeaponManager {
public:
    static WeaponManager *getInstance();
    bool areAmmoUnlimited(WeaponInfos &weapon) const;
};

// Partial layout.
class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x700];
    WeaponInfos *weapon;
    unsigned char unknown_704[0x2ad];
    bool invincible; // Name inferred.
    unsigned char unknown_9b2[0x25a];
    bool isRichAsCroesus; // Name inferred.
};

// A debug command that the player could buy; the names of the types are inferred.
class DevPayToCheat {
public:
    enum Type { GOD_MODE, INFINITE_AMMO, TYPE_2, TYPE_3, TYPE_4, TYPE_5, SHOW_FPS, SHOW_POSITION };

    bool isOn() const;

private:
    Type type;
};

// Commands that only do something once are never on.
bool DevPayToCheat::isOn() const
{
    switch (type) {
    case GOD_MODE:
        return Player::s_player->invincible;
    case INFINITE_AMMO:
        return WeaponManager::getInstance()->areAmmoUnlimited(*Player::s_player->weapon);
    case TYPE_2:
        return Player::s_player->isRichAsCroesus;
    default:
        return false;
    case SHOW_FPS:
        return gDebugSpriteFps;
    case SHOW_POSITION:
        return gDebugSpritePlayerPosition;
    }
}
