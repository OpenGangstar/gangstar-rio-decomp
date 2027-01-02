// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Name inferred. GCC expands this static function late, because it is called once.
static bool isSubAnimationBusy(Character *character)
{
    if (character->subAnimation.clip.fallback >= 0 && !character->subAnimation.clip.loop) {
        if (!character->isSubAnimationEnded()) {
            if ((character->stateFlags & Character::STATE_IDLE) == 0)
                return true;
            if (!ScriptManager::getInstance()->isInCinematic())
                return true;
        }
        return character->subAnimation.clip.action == 150 || character->subAnimation.clip.action == 1
            || character->subAnimation.clip.action == 144;
    }
    return false;
}

// Name inferred. "used" makes GCC expand it only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used 60 of the 80 words of Character::updateSubAnimation differ.
__attribute__((used)) inline AnimationManager *getAnimationManager()
{
    return AnimationManager::getInstance();
}

void Character::updateSubAnimation()
{
    if (AnimationManager::isFullAnimation(mainAnimation.clip.id))
        return;
    getAnimationManager();
    if (isSubAnimationBusy(this))
        return;
    int action;
    if (mainAnimation.clip.action == 146)
        action = 149;
    else if (mainAnimation.clip.action == 7)
        action = 149;
    else if (mainAnimation.clip.action == 212)
        action = 219;
    else if (mainAnimation.clip.action == 9)
        action = 10;
    else
        action = 89;
    setAnimation(action, 1.0f, 125, onAnimationEnd, false);
}
