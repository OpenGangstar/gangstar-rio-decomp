// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ObjectEnable::revert() alone: retail keeps the object in r5 and the base of the global offset table in r4, which
// needs the door test as a helper function. GCC then holds the object of the test in a variable of its own.

#include "ScriptCommands.h"

namespace ScriptCommands {

// Inferred helper: doors have only a flag to clear.
static inline bool disableDoor(LevelObject *object)
{
    if (object && object->type->kind == TypeInfo::KIND_DOOR) {
        static_cast<Door *>(object)->unknown_e4 = false;
        return true;
    }
    return false;
}
void ObjectEnable::revert()
{
    LevelObject *object = script->findObject(unknown_10);
    if (disableDoor(object))
        return;
    GameObjectManager::sGom.RequestOwnership(object, 0);
    if (object->type->vehicle && !object->isDead() && Player::s_player->getVehicle() == object
        && Player::s_player->isInVehicle()) {
        if (Player::s_player->seat == 0) {
            object->flags |= LevelObject::FLAG_RELEASED;
        } else {
            Player::s_player->moveOutOfVehicle();
            GameObjectManager::sGom.disable(object, false);
        }
        return;
    }
    GameObjectManager::sGom.disable(object, false);
    if (object->isCharacter())
        static_cast<Character *>(object)->unknown_774 = false;
}

}
