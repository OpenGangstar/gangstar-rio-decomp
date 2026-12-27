// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=118
// Places every actor where its cinematic double stands once a cinematic ends.
// The two inlining limits and the explicit instantiations stand for the rest of the retail source file:
// they leave one release of a node pointer as a call. They are a means to reproduce the bytes,
// not evidence of the retail command line.
#include "ScriptManager.h"

template boost::intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

void ScriptManager::swapNodesWithObjects()
{
    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
    for (int list = 0; list < 3; ++list) {
        LevelObject *next = GameObjectManager::sGom.GetFirst(list);
        while (next) {
            LevelObject *object = next;
            next = next->next;
            if (object->isActor()
                && ((object->type->flags & LevelObject::FLAG_CHARACTER) || object->type->unknown_20)
                && strcmp(object->name.c_str(), "") != 0) {
                node = cinematicNode->getSceneNodeFromName(object->name.c_str());
                swapNodeWithObject(node, object);
            }
        }
    }
    Player *player = Player::s_player;
    node = cinematicNode->getSceneNodeFromName(player->name.c_str());
    if (node)
        swapNodeWithObject(node, player);
    while (!hiddenObjects.empty()) {
        hiddenObjects.front()->slot_e0(false);
        hiddenObjects.pop_front();
    }
    Vehicle *vehicle = player->getVehicle();
    if (vehicle)
        vehicle->slot_118();
}
