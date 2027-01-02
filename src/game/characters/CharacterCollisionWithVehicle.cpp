// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=2000
//
// The last parameter is a fitted stand-in and only the matching bytes support it. Every tested value from 1540 to
// 100000 gives the same code. It lowers GCC's limit for unlikely calls, so that the call of isMotorbike() (estimated
// frequency 0.065 of the function, default limit 0.100) is expanded as in retail. Retail's file probably had at least
// eight calls of the helper: GCC then keeps it until it has estimated the branches, and expands the last calls whatever
// their frequency, because the helper disappears with them. A scratch file with eight calls, three of them made
// up, matched without the parameter and without "used".
//
// Forms that decide the block order:
// - The call of isMotorbike() makes the missing driver less unlikely (0.30, not 0.15).
// - The driver is kept in a local, and isMotorbike() returns the value of its second comparison.
// - getDriverOf() tests for "no seats" first. Vehicle::getDriver() gives the two successors of the last test in the other
//   order, and with them two blocks of equal frequency: a slow hit on an ordinary character, and the first direction.
#include "CharacterInternal.h"

// Name inferred. "used" is a stand-in for the other callers in retail's file: GCC expands this only after it has
// estimated the branches. CharacterStartThrownOutVehicle.cpp has the same helper with one condition.
__attribute__((used)) inline bool isMotorbike(const LevelObject *object)
{
    bool result = GameObjectManager::sGom.groups[object->metatype].kind == 5;
    if (!result)
        result = object->metatype == 5;
    return result;
}

// Name inferred.
inline LevelObject *getDriverOf(const Vehicle *vehicle)
{
    if (vehicle->doorCount <= 0)
        return 0;
    return vehicle->doors[0].user;
}

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordRanOverPed();

private:
    unsigned char unknown_00[4]; // Uncertain size.
};

void Character::collisionWithVehicle(Vehicle *other, Vector3 velocity)
{
    if (!unknown_775 || hasState(STATE_EJECTED) || collidingVehicle || unknown_88c || hasState(STATE_ENTERING_VEHICLE)
        || hasState(STATE_EXITING_VEHICLE) || unknown_778)
        return;
    if (!(other->getSpeed() > 18.0f))
        return;
    const float speed = velocity.getLength() / 1000.0f * 3600.0f;
    if (speed > 18.0f) {
        int damage = 0;
        bool hard = false;
        if (speed < 50.0f) {
            if (isPlayer())
                damage = (int)(getMaxHealth() / 3.0f * 0.29999998f);
            else
                damage = (int)(getMaxHealth() * 0.29999998f);
            hard = false;
        } else if (speed >= 50.0f) {
            if (isPlayer())
                damage = (int)(getMaxHealth() / 3.0f);
            else
                damage = (int)(float)getMaxHealth();
            hard = true;
        }
        if (!isInDeepWater()) {
            int start = 31;
            int down = 33;
            int fly = 32;
            float best = 0.0f;
            float alignment = GetFront().dotProduct(-velocity);
            if (alignment > best) {
                start = hard ? 25 : 26;
                down = hard ? 29 : 30;
                fly = hard ? 27 : 28;
                unknown_890 = hard ? 4 : 3;
                best = alignment;
            }
            alignment = GetRight().dotProduct(-velocity);
            if (best < alignment) {
                start = 34;
                down = 36;
                fly = 35;
                unknown_890 = hard ? 8 : 7;
                best = alignment;
            }
            alignment = GetFront().dotProduct(velocity);
            if (best < alignment) {
                start = 31;
                down = 33;
                fly = 32;
                unknown_890 = hard ? 2 : 1;
                best = alignment;
            }
            alignment = GetRight().dotProduct(velocity);
            if (best < alignment) {
                start = 37;
                down = 39;
                fly = 38;
                unknown_890 = hard ? 6 : 5;
            }
            setAction(70, start);
            setAction(65, down);
            setAction(67, fly);
            pendingAnimation.clip.speed = hard ? 1.5f : 1.0f;
            fallDown();
            aimingTimer = 0;
            unknown_6ea = false;
        }
        collidingVehicle = other;
        LevelObject *driver = getDriverOf(other);
        if (driver) {
            if (isMotorbike(other))
                ((Character *)driver)->shout(8);
            else
                ((Character *)driver)->shout(7);
        }
        applyDamage(damage, 10, getDriverOf(other), -1);
        if (!isCurrentPlayer()) {
            stopShooting();
            if (health <= 0 && other->doorCount > 0 && other->doors[0].user == Player::s_player)
                AchievementManager::getInstance()->recordRanOverPed();
        } else {
            if (!isInDeepWater())
                Player::s_player->stopShooting();
        }
        playSFX(19);
    }
}
