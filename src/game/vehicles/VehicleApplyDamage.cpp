// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::applyDamage and the names that it logs for the types of damage.

#define VEHICLE_CALLS_FACTIONS_MANAGER
#include "Vehicle.h"

// Name inferred: retail expanded it and has no symbol for it.
static inline const char *getDamageTypeName(int type)
{
    switch (type) {
    case 0:
        return "Bullet";
    case 1:
        return "Projectile";
    case 2:
        return "Melee";
    case 3:
        return "Slashing";
    case 4:
        return "Physical";
    case 5:
        return "Explosion";
    case 6:
        return "Fire";
    case 7:
        return "Drowning";
    case 8:
        return "Fall";
    case 9:
        return "Crushing";
    case 10:
        return "VehicleImpact";
    case 11:
        return "Rotor";
    case 12:
        return "Mortal";
    case 13:
        return "Percent";
    default:
        return "UNKNOWN";
    }
}

bool Vehicle::applyDamage(int amount, int type, LevelObject *attacker, int)
{
    if (isDead())
        return false;
    if (getDriver() && attacker && (attacker->attributes->flags & 2) && !static_cast<Character *>(attacker)->isPlayer()
        && FactionsManager::getInstance()->isFriendly(getDriver()->faction, static_cast<Character *>(attacker)->faction))
        return false;
    if (type == 15)
        return false;
    if (amount < 0) {
        amount = -amount;
        unknown_5e0 += amount;
    } else if (type == 14) {
        amount = unknown_5e0;
        unknown_5e0 = 0;
    }
    if (type == 13 && !attacker) {
        health = static_cast<int>(maxHealth * (amount / -100.0f + 1.0f));
    } else {
        Character *const driver = getDriver();
        setAttacked(true);
        damageOccupants(0, type, attacker);
        if (((driver ? driver->objectFlags8 : objectFlags8) & 4) || isPlayerInCar()) {
            if (!driver || !driver->unknown_9b1)
                health -= amount;
        }
        if (health <= 0 && Player::s_player == attacker)
            Player::s_player->onObjectKilled(this, 0);
    }
    switch (type) {
    case 5:
        if (isDead() && !destroyed)
            unknown_5ec = 5334;
        break;
    case 1:
        if (isDead() && !destroyed)
            unknown_5ec = 6000;
        break;
    }
    if (logDamage) {
        const char *const name = getDamageTypeName(type);
        glf::Console::Println("[%s] damage: %i (%s) health: %i/%i\n", getIdString().c_str(), amount, name, getHealth(),
                              getMaxHealth());
    }
    return true;
}
