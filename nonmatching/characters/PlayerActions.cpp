// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted from gangstar-mv-decomp src/game/characters/Player.cpp.

#include "../../src/game/characters/PlayerTypes.h"

// NONMATCHING: switchContext: 26 of 253 words differ. With __attribute__((used)) on
// WantedLevelManager::expandedInstance in PlayerTypes.h only 7 words differ: the address of the context's
// node is computed in r1 instead of r3, so that the calls of operator= use r1 directly. A reference to the
// node before the test leaves 5 words, with the address made before the test instead of after it.
// The address (r3 in retail) is one pseudo whose only later uses are the sums passed in r1 and r0, so
// IRA prefers r1 for it. Ten forms of the access and 20 switched-off passes leave the same 7 words.
// Round 8: the 7 words were confirmed with a copy of the header; no new form was tried.
// Round 9 (1 attempt): an inline accessor for the node, called at each use, leaves the same 7 words.
// Round 10 (1 attempt): the empty node tested first, as in gangstar-mv-decomp, leaves the same 7 words.
// Round 12 (1 attempt): 48 forms with reference parameters, local references, get() and other index types
// leave the same 7 words, so the spelling of the access is not the cause.
void Player::switchContext(eContext context, bool save)
{
    const eContext previous = currentContext;
    if (previous == context)
        return;
    if (StoryManager::getInstance()->mission->getState() != 5) {
        ScriptManager::getInstance()->freezeRunningScripts(0, currentContext, -1);
        currentContext = context;
        ScriptManager::getInstance()->unlockFrozenScripts();
    }
    currentContext = context;

    Vector3 position;
    glitch::core::quaternion rotation;
    if (sceneNode.px) {
        position = sceneNode->getPosition();
        rotation = sceneNode->getRotation();
    }
    WantedLevelManager::expandedInstance()->resetWantedLevel();

    if (contextNodes[currentContext].px) {
        sceneNode = contextNodes[currentContext];
        animationInfo = contextAnimations[currentContext];
    } else {
        contextNodes[currentContext] = sceneNode;
        bindAnimation(animationInfo, 0, true);
        contextAnimations[currentContext] = animationInfo;
    }
    sceneNode->setRotation(rotation);
    sceneNode->setPosition(position);

    delete body->userInfo;
    b2Body *const owned = body;
    owned->userInfo = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Player.cpp", 1629, 1)
        Box2DUserInfo(this, 0.0f, 0.0f);
    setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    resetCollisions();
    CHudManager::getInstance()->showCash(currentContext == CONTEXT_DEFAULT);
    if (save && previous != CONTEXT_NONE) {
        SaveGame game;
        game.SampleAndSave(SaveGame::GetDefaultFilename());
    }
}
