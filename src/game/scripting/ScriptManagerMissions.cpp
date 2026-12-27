// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The story scripts that can start a mission.
#include "ScriptManager.h"

int ScriptManager::getAvailableMissionScripts(ScriptList &list, bool includeCurrent) const
{
    Mission *mission = StoryManager::getInstance()->getMission();
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        if (scripts[Script::STORY][i]->state != Script::RUNNING)
            continue;
        IScriptCommand *command = scripts[Script::STORY][i]->peekCommand(0);
        int id = scripts[Script::STORY][i]->getMissionID();
        if ((id != -1 && id != mission->getCurrentMission() && command && (command->getType() == 207 || command->getType() == 190)) || (includeCurrent && id != -1 && id == mission->getCurrentMission()))
            list.push_back(scripts[Script::STORY][i]);
    }
    return list.size();
}

int ScriptManager::getMissionScripts(ScriptList &list) const
{
    Mission *mission = StoryManager::getInstance()->getMission();
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        IScriptCommand *command = scripts[Script::STORY][i]->peekCommand(0);
        int id = scripts[Script::STORY][i]->getMissionID();
        // Retail compares the identifier with the result of the validity test.
        bool hasMission = id != -1;
        if ((id != hasMission && command && (command->getType() == 207 || command->getType() == 190))
            || (id != -1 && id == mission->getCurrentMission()))
            list.push_back(scripts[Script::STORY][i]);
    }
    return list.size();
}
