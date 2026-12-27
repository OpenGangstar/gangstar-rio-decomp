// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Ends the current cutscene at once.
#include "ScriptManager.h"

void ScriptManager::skipCutscene()
{
    if (areBlockingCommandsSkipped())
        return;
    glf::Console::Println("Skipping cutscene...\n");
    if (cinematicNode) {
        cinematicController->setCurrentTime(cinematicController->getEndTime());
        for (int i = 0; i < cinematicScriptIndex; ++i)
            getInstance()->getScript(cinematicScripts[i], Script::STORY)->rewind(-1, false);
        skipBlockingCommands();
        cutsceneSkipped = true;
        glf::Console::Println("Skipping cutscene...1\n");
        for (int i = 0; (unsigned int)i < cinematicScripts.size(); ++i) {
            Script *script = getInstance()->getScript(cinematicScripts[i], Script::STORY);
            if (script) {
                script->run();
                script->update(0);
            }
            glf::Console::Println("Skipping cutscene...1 - %d\n", i);
        }
    } else if (!cutsceneSkipped && state == STATE_2) {
        playSound(SoundManager::getInstance(), "sfx_menu_cutscene_skip", false);
        rewindToCineStart();
        skipBlockingCommands();
        cutsceneSkipped = true;
        StoryManager::getInstance()->getMission()->update(0);
        GS3DStuff::streamingInit();
        glf::Console::Println("Skipping cutscene...2\n");
    }
    glf::Console::Println("Skipping cutscene... DONE\n");
}
