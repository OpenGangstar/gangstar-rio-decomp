// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-fre
// Places a level object where its cinematic double stands.
// Without the flag -fno-tree-fre, GCC exchanges the operands of one comparison in std::find.
// The flag is a means to reproduce the bytes, not evidence of the retail command line.
#include "ScriptManager.h"

void ScriptManager::swapNodeWithObject(boost::intrusive_ptr<glitch::scene::ISceneNode> node, LevelObject *object)
{
    if (node) {
        if (node->isVisible() && node->parent->isVisible()) {
            node->updateAbsolutePosition(false);
            GameObjectManager::sGom.enable(object);
            object->slot_88(cinematicObject);
            object->setPosition(node->getAbsolutePosition());
            object->setRotation(glitch::core::quaternion(node->getAbsoluteRotation()));
        } else if (std::find(hiddenObjects.begin(), hiddenObjects.end(), object) != hiddenObjects.end()) {
            GameObjectManager::sGom.disable(object, false);
        }
        hiddenObjects.remove(object);
    }
}
