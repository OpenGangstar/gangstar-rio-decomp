// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=292
// LightZoneInfo::renameLight(). In retail it shares its file with the other light classes, and the inliner's limit
// for the whole file decides which calls of basic_string::assign() and _Rep::_M_dispose() become inline. This file
// holds only vector<GameString>::push_back() besides, so the limit is set to give the same choice.
#define LIGHT_ZONE_CALLS_GRAB
#include "LightZoneInfoLibrary.h"

// Stand-in for uses elsewhere in the retail file: without it LightZoneInfo::renameLight does not match.
template void std::vector<GameString>::push_back(const GameString &);

void LightZoneInfo::renameLight(int index, std::string name)
{
    GameString newName(name.c_str());
    if (newName.empty()) {
        glf::Console::Println("Light Name is empty, make sure to press \"enter\" on the name field before pressing the "
                              "rename button\n");
        return;
    }
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == newName) {
            glf::Console::Println("Light Name is a duplicate, Light not renamed!\n");
            return;
        }
    }
    lightNames[index] = newName;
}

