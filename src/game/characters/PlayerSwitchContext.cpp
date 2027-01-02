// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Player::switchContext, adapted from gangstar-mv-decomp src/game/characters/Player.cpp.

#include "PlayerTypes.h"

// Matches in Player.cpp and emits no code here. It is the second caller of WantedLevelManager::expandedInstance(), without
// which GCC expands that call too early in switchContext.
// Stand-in for the definition in the same retail file: without used Player::switchContext does not match.
inline __attribute__((gnu_inline, used)) void Player::onObjectAttacked(LevelObject *object)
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
        const glitch::core::quaternion &current = sceneNode->getRotation();
        // GCC unrolls this loop completely, but still counts it when it estimates how often each block runs. Without a
        // loop in this function the address of the context's node gets r1 instead of r3. The bytes do not show which
        // values retail copied in a loop: the rotation, the position and their initialisation all match.
        for (int i = 0; i < 4; ++i)
            (&rotation.X)[i] = (&current.X)[i];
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
