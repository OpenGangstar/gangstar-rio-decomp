// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

void Character::lean(float turn, float pitch)
{
    if (isPlayer()) {
        static float previousTurn;
        static float previousPitch;
        smooth(turn, previousTurn, 2.5f);
        previousTurn = turn;
        smooth(pitch, previousPitch, 2.0f);
        previousPitch = pitch;
    }
    if (!vehicle || isCurrentMainAnimation(178) || isCurrentMainAnimation(205) || isCurrentMainAnimation(204))
        return;
    if (target)
        return;
    int first;
    int second;
    int third;
    int fourth;
    int fifth;
    // The hint moves the test for a boat out of line, as in retail.
    if (GameObjectManager::sGom.groups[vehicle->metatype].kind == 5 || __builtin_expect(vehicle->metatype == 5, false)
        || GameObjectManager::isBoat(vehicle->metatype)) {
        first = AnimationManager::getInstance()->getAnimationID(animations, 194);
        second = AnimationManager::getInstance()->getAnimationID(animations, 209);
        third = AnimationManager::getInstance()->getAnimationID(animations, 210);
        fourth = AnimationManager::getInstance()->getAnimationID(animations, 192);
        fifth = AnimationManager::getInstance()->getAnimationID(animations, 193);
        if (vehicle->metatype == 5)
            pitch = 0.0f;
    } else {
        first = AnimationManager::getInstance()->getAnimationID(animations, 177);
        second = AnimationManager::getInstance()->getAnimationID(animations, 209);
        third = AnimationManager::getInstance()->getAnimationID(animations, 210);
        fourth = 0;
        fifth = 0;
        pitch = 0.0f;
    }
    if (first == -1 || second == -1 || third == -1 || fourth == -1 || fifth == -1)
        return;
    animatorTree->setBlend2Weights(first, second, third, fourth, fifth, turn, pitch);
}
