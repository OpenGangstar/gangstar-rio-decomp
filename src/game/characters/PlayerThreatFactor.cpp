// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include "PlayerTypes.h"

class ThreateningObject : public LevelObject {
public:
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual int getThreat(); // name inferred
};

// The test of Character::isDown.
inline bool isDown(const Player *player)
{
    return player->animator.isCurrentMainAnimation(-1) || player->animator.isCurrentMainAnimation(65);
}

float Player::getThreatFactor(LevelObject *object)
{
    if (object->isHuman()) {
        Player *other = static_cast<Player *>(object);
        bool friendly = FactionsManager::getInstance()->isFriendly(faction, other->faction);
        float factor = 1.0f;
        if (object == getTarget() && !friendly && !isDown(other) && !other->isKnockedOut())
            factor = 1.5f;
        if (other->isInsideVehicle())
            factor *= 0.5f;
        if (other->faction == 2)
            return 2.0f;
        if (this == other->getTarget())
            factor *= 1.8f;
        if (isDown(other))
            factor *= 0.099999994f; // one step below 0.1f, as in Character::getThreatFactor
        if (other->isKnockedOut())
            factor *= 0.0f;
        if (other->faction == 1 || friendly)
            factor *= 0.0f;
        else
            factor *= 1.5f;
        return factor - FactionsManager::getInstance()->getReputationLevel(faction, other->faction);
    }
    float threat = 1.0f;
    if (object->info->flags & 8)
        threat = static_cast<ThreateningObject *>(object)->getThreat() * 0.01f;
    else if (object->info->isVehicle)
        threat = 0.0f;
    return threat;
}
