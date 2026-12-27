// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Retail calls most singleton accessors here and expands only the one of AnimationManager.
#define SINGLETONS_OUT_OF_LINE
#include "CharacterInternal.h"

inline AnimationManager *AnimationManager::getInstance()
{
    if (!s_animMgr) {
        s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager;
        s_animMgr->init();
    }
    return s_animMgr;
}

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordFallToDeath();

private:
    unsigned char unknown_00[4]; // Uncertain size.
};

// The names of the damage types are not known. A negative amount only adds to fallHealth.
int Character::applyDamage(int damage, int type, LevelObject *source, int unknown)
{
    if ((!isPlayer() && Player::s_player == source && !(objectFlags & 4)) || health <= 0)
        return 0;
    if (source && source->isHuman() && !static_cast<Character *>(source)->isPlayer()
        && FactionsManager::getInstance()->isFriendly(faction, static_cast<Character *>(source)->faction))
        return 0;

    bool keepsHealth;
    int total;
    if (damage < 0) {
        keepsHealth = true;
        total = damageAbsorbtion(-damage);
        fallHealth += total;
    } else {
        keepsHealth = false;
        total = damageAbsorbtion(damage);
    }
    AnimationManager::getInstance()->switchAnimation(animations, 64, animations, 87);
    if (type != 14 && type != 12)
        unknown_6fc = unknown;

    int drained = 0;
    switch (type) {
    case 0:
    case 1:
        total = damageArmor(total) - (int)(damage * unknown_608 * 0.01);
        setAttacked(source, true);
        if (isInAVehicle())
            break;
        playSFX(20);
        if (!isFallenDown && !unknown_554 && !isInAVehicle()) {
            setAction(71, 75);
            isMeleeFlinching = !isCurrentPlayer();
        }
        break;
    case 2:
        total -= (int)(total * unknown_604);
        if (unknown_77e)
            meleeKicked();
        else if (unknown_8e0)
            meleeFlinch(static_cast<Character *>(source));
        setAttacked(source, true);
        if (faction != 6 && !isCurrentPlayer() && health - total <= getMaxHealth() * 0.2f && !knockedOut) {
            knockOut();
            if (health - total <= 0)
                health = total + 1;
        }
        break;
    case 3:
        total -= (int)(total * unknown_604);
        if (unknown_77e)
            meleeKicked();
        else if (unknown_8e0)
            meleeFlinch(static_cast<Character *>(source));
        setAttacked(source, true);
        break;
    case 4:
        total -= (int)(total * unknown_604);
        break;
    case 5:
        damageArmor(total);
        setAttacked(source, true);
        break;
    case 6:
        total = getOverTimeDamage(200, (int)(getMaxHealth() * 5 * 0.01f), true);
        break;
    case 7:
        total = getOverTimeDamage(100, 1, false);
        if (total > 0)
            shout(52);
        break;
    case 8:
        total = health;
        if (isPlayer() && !ScriptManager::getInstance()->isInCinematic())
            AchievementManager::getInstance()->recordFallToDeath();
        break;
    case 9:
        total = getOverTimeDamage(1000, 10, false);
        break;
    case 10:
        setAttacked(source, true);
        if (isInDeepWater()) {
            if (isCurrentPlayer())
                setAnimationSet(71, 220, 1.0f, 125.0f);
            else
                setAction(71, 220);
            setAnimationToMonitor(71, true);
            isMeleeFlinching = true;
        }
        break;
    case 11:
        if (!hasState(0x40000ULL))
            total = health;
        break;
    case 12:
        total = health;
        break;
    case 13:
        total = (int)(health * total / 100.0f);
        break;
    case 14:
        if (fallHealth > 0 && attacker == Player::s_player)
            Player::s_player->meleeZoom();
        total = fallHealth;
        fallHealth = 0;
        break;
    case 15:
        drained = total;
        break;
    case 16:
        turnIntoZombie(static_cast<Character *>(source));
        break;
    case 17:
        if (!source || !source->isHuman())
            return 0;
        total = health * 2;
        fallHealth += total;
        if (unknown_77e)
            meleeKicked();
        else if (unknown_8e0)
            meleeFlinch(static_cast<Character *>(source));
        setAttacked(source, true);
        break;
    }

    if (source)
        attacker = source;
    if ((Player::s_player == attacker || attacker == Player::s_player->getVehicle()) && unknown_8f5)
        unknown_8f4 = true;
    if (!unknown_9b1) {
        if (source && drained > 0 && source->isHuman())
            static_cast<Character *>(source)->addHealth(drained, false);
        if (type == 5 && getHealth() <= total) {
            hide(false);
            triggerBloodExplosion();
        }
        if (!keepsHealth && total >= 0)
            health -= total;
    }
    if (unknown_739) {
        // The arguments of a debug message that retail compiled out.
        getHealth();
        getMaxHealth();
    }
    return 1;
}
