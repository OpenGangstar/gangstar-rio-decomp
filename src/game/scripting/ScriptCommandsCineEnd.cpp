// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// CineEnd::update(), with the control flow of CineFadeOut::update(): both ends of the fade set the final values.

#include "ScriptCommands.h"

namespace ScriptCommands {

bool CineEnd::update(int elapsed)
{
    if (ScriptManager::debugOn)
        glf::Console::Println("Script %i Executing CineEnd(%i): s_fadeTime: %i, s_fadeIntensity: %i\n", unknown_08,
            ScriptManager::s_fadeTime, ScriptManager::s_fadeIntensity);
    bool done = false;
    if (unknown_08 <= 0) {
        ScriptManager::s_fadeIntensity = 255;
        ScriptManager::s_fadeTime = -999;
        StoryManager::getInstance()->missionSkipFadeOut();
        done = true;
    } else {
        if (ScriptManager::s_fadeIntensity == -999) {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut fadeintensity init\n");
            ScriptManager::s_fadeIntensity = 0;
            ScriptManager::s_fadeTime = unknown_08;
        } else if (ScriptManager::s_fadeTime <= 0) {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut fadetime done\n");
            ScriptManager::s_fadeIntensity = 255;
            ScriptManager::s_fadeTime = -999;
            StoryManager::getInstance()->missionSkipFadeOut();
            done = true;
        } else {
            if (ScriptManager::debugOn)
                glf::Console::Println("\t\tFadeOut update\n");
            ScriptManager::s_fadeTime -= elapsed;
            ScriptManager::s_fadeIntensity = 255 - 255 * ScriptManager::s_fadeTime / unknown_08;
        }
    }
    if (done)
        ScriptManager::getInstance()->skipCinematic();
    return done;
}

}
