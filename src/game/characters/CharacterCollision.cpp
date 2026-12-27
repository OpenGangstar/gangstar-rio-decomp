// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character::collisionWithTrainCar: injures a character that a moving train hits.
#include "CharacterInternal.h"

class EngineCar {
public:
    bool isMoving();
    float getLastKnownSpeed() const;
};

class TrainCar : public LevelObject {
public:
    EngineCar *getMasterTrainCar();
};

void Character::collisionWithTrainCar(TrainCar *car, Vector3 velocity)
{
    if (!unknown_775)
        return;
    if (hasState(STATE_EJECTED) || collidingVehicle || unknown_88c || hasState(STATE_ENTERING_VEHICLE)
        || hasState(STATE_EXITING_VEHICLE) || unknown_778)
        return;
    EngineCar *engine = car->getMasterTrainCar();
    if (!engine || !engine->isMoving())
        return;
    float speed = velocity.getLength() / 1000.0f * 3600.0f;
    speed += engine->getLastKnownSpeed() * 100.0f;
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
        unknown_88c = car;
        applyDamage(damage, 10, 0, -1);
        if (!isCurrentPlayer()) {
            stopShooting();
        } else {
            if (!isInDeepWater())
                Player::s_player->stopShooting();
            playSFX(19);
        }
    }
}
