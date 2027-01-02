// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0
// The inlining limit is fitted and stands for the size of retail's larger source file: without it
// ScriptCommands::ActorDriveBad::revert() has 476 bytes in place of 400.
//
// Script commands in which the retail compiler expanded ScriptManager::getInstance(),
// which ScriptCommands.cpp calls out of line. The retail build compiled all the
// commands together and reached its limit for inlining part of the way through.
#include "ScriptCommands.h"

inline ScriptManager *ScriptManager::getInstance()
{
    static ScriptManager s_scriptManager;
    return &s_scriptManager;
}

namespace ScriptCommands {

void ActorDriveBad::revert()
{
    CHudManager::displayOnMinimap(target, false, true);
    MenuMgr::getInstance()->trackingSpots.remove(target);
    CHudManager::getInstance()->showSpyGauge(false);
    rewindScripts();
}

void ActorDriveWell::revert()
{
    for (int i = 0; i < unknown_08; i++) {
        if (ScriptManager::getInstance()->getScript(unknown_0c[i], Script::TYPE_MISSION)->state == Script::STATE_FINISHED)
            ScriptManager::getInstance()->getScript(unknown_0c[i], Script::TYPE_MISSION)->rewind(-1, false);
    }
}

}
