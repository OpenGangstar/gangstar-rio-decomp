// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted from gangstar-mv-decomp src/game/characters/Player.cpp.

#include "../../src/game/characters/PlayerTypes.h"

// NONMATCHING: switchContext: 7 of 253 words differ: the address of the context's node is computed in r1
// instead of r3, so that the calls of operator= use r1 directly. Without the second caller of
// WantedLevelManager::expandedInstance below, GCC expands it early and 26 words differ. A reference to the
// node before the test leaves 5 words, with the address made before the test instead of after it.
// The address (r3 in retail) is one pseudo whose only later uses are the sums passed in r1 and r0, so
// IRA prefers r1 for it. Ten forms of the access and 20 switched-off passes leave the same 7 words.
// Round 8: the 7 words were confirmed with a copy of the header; no new form was tried.
// Round 9 (1 attempt): an inline accessor for the node, called at each use, leaves the same 7 words.
// Round 10 (1 attempt): the empty node tested first, as in gangstar-mv-decomp, leaves the same 7 words.
// Round 12 (1 attempt): 48 forms with reference parameters, local references, get() and other index types
// leave the same 7 words, so the spelling of the access is not the cause.
// Round 13 (2 attempts): a real second caller in place of "used" (Player::MoveTo also gives 7 words, but then no
// longer matches itself); 48 forms of the getter, the address and the copy of the animation: 7 words, or 5 with the
// address made before the test. In that form the base and the address are alive together, which takes r1 from
// the base. So retail still had the address as a value of its own in the register allocator, where GCC's combine
// pass joins it with the move to r1 here.
// Round 14 (1 attempt): 38 forms: the test and the two branches with the early address and the array access mixed,
// and helpers for the test, the assignments and the element, expanded early or late. 7 words, or 5 as before.
// In the dumps the first scheduling pass puts "r1 = address + 4" in front of "r0 = this + 36", because the address
// dies there. So r1 is still free when the address is allocated, and the branch with 85% of the frequency prefers
// it. For r3, retail must have set the other argument first in both branches, or used the address once more.
// Round 16 (1 attempt): 19 forms: the smart pointer's test as a pointer to member, operator== and "empty" helpers, a
// named bool, and the address or index declared first and assigned in the test. 7 words, or 5 with the address as
// before.
// Round 19 (1 attempt): 31 forms: operator= only declared, with a body out of line, and with boost's copy and swap
// (GCC then expands one or both calls, also with an extern template of the class); each with assignment helpers, a
// class derived from the pointer, and a const copy of the context. 7 words, 5 with the derived class, or more.
// Round 20: matched in src/game/characters/PlayerSwitchContext.cpp. A loop that GCC unrolls completely lowers the estimate of
// how often this block runs, and the address then gets r3. The form below is the earlier one with 7 words.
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

// Matches in src/game/characters/Player.cpp; here it is the second caller of expandedInstance().
void Player::onObjectAttacked(LevelObject *object)
{
    if (!WantedLevelManager::expandedInstance()->isAffected(*object))
        return;
    if (!object->isHuman())
        return;
    const ObjectInfo &info = GameObjectManager::sGom.infos[object->metatype];
    if (!info.unknown_24.empty() && info.unknown_24[0] >= 0)
        WantedLevelManager::getInstance()->incrementMayhemPoints(7);
    else
        WantedLevelManager::getInstance()->incrementMayhemPoints(5);
}
