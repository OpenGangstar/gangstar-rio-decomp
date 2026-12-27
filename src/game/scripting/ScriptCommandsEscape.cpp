// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Script commands in which the retail compiler expanded MenuMgr::getInstance(),
// which ScriptCommands.cpp calls out of line. The retail build compiled all the
// commands together and reached its limit for inlining part of the way through.
#include "ScriptCommands.h"

inline MenuMgr *MenuMgr::getInstance()
{
    static MenuMgr mgr;
    return &mgr;
}

namespace ScriptCommands {

void StoryWaitEscape::clean()
{
    const EscapeTarget *target = StoryManager::getInstance()->getEscapeList().start;
    const EscapeTarget *last = StoryManager::getInstance()->getEscapeList().finish;
    for (; target != last; ++target) {
        LevelObject *object = target->object;
        object->showHighlight(-1);
        CHudManager::displayOnMinimap(object, false, true);
        MenuMgr::getInstance()->trackingSpots.remove(object);
    }
    StoryManager::getInstance()->clearEscapeList();
}

}
