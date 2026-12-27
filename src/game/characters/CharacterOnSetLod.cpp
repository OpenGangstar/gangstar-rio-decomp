// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Shows the mesh for a level of detail, or the nearest lower level that is loaded.
#include "CharacterInternal.h"

unsigned char Character::onSetLod(unsigned char newLod)
{
    for (int i = 0; i < 6; ++i) {
        if (skinMeshes[i].node.get())
            skinMeshes[i].node->setVisible(false);
    }
    int shown = newLod;
    glitch::scene::ISceneNode *node;
    do {
        node = skinMeshes[shown].node.get();
    } while (!node && --shown >= 0);
    node->setVisible(true);
    const int count = newLod + 1;
    int i = 0;
    do {
        node = skinMeshes[newLod - i].node.get();
    } while (!node && ++i != count);
    if (node)
        return newLod - i;
    return 255;
}
