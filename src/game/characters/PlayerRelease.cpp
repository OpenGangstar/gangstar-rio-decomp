// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-guess-branch-probability
// Separate from Player.cpp: the additional flag only reproduces the register choice of retail.

#include "PlayerTypes.h"

void Player::Release()
{
    clean();
    cleanPhysic();
    glitch::scene::ISceneNode *root = World::sWorld.GetObjectRoot();
    if (currentContext) {
        glitch::scene::ISceneNode *node = contextNodes[0].px;
        if (node)
            node->remove();
        node = contextAnimations[0].node;
        if (node)
            root->removeChild(node);
    }
    delete physicAttributes;
    physicAttributes = 0;
    DestroyBody(PhysicAttributes::s_world, body, true);
    for (int i = 0; i < 4; ++i) {
        delete consumables[i];
        consumables[i] = 0;
    }
    Character::Release();
}
