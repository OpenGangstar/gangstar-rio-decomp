// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Loading of the scripts and of the cinematic timelines.
// loadScripts follows gangstar-mv-decomp src/game/scripting/ScriptManager.cpp.
// Retail guards the stack buffers of loadCinematicScript, hence -fstack-protector.
#include "ScriptManager.h"

extern int IsFlyBefore;
extern bool gIsStreamingEnabled;
extern bool gIsControllingTime;
extern bool isFlagPowerAOnScriptManager;

namespace glf {
class SimpleButton { public: bool IsDown() const; };
class Keyboard { public: unsigned char unknown_00[258]; SimpleButton button; };
class InputManager { public: Keyboard *GetKeyboard(unsigned int index); };
class App { public: static App *GetInstance(); InputManager *GetInputMgr(); bool isXperia() const; };
}

void ScriptManager::loadScripts()
{
    if (!loadScriptFile("./allscripts_pyarray.bin", Script::STORY))
        glf::Console::Println("ScriptManager: Failed to load Story Scripts");
    if (!loadScriptFile("./AIScripts_pyarray.bin", Script::AI))
        glf::Console::Println("ScriptManager: Failed to load AI Scripts");
    if (!loadScriptFile("./timelines_pyarray.bin", Script::TIMELINE))
        glf::Console::Println("ScriptManager: Failed to load Timelines Scripts");

    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open("./UnlockedScripts_pyarray.bin");
    int unused = 0;
    stream->read(reinterpret_cast<unsigned char *>(&unused), sizeof(int));
    readValue(stream, alwaysUnlockedScriptCount);
    if (alwaysUnlockedScriptCount) {
        glf::Console::Println("Always Unlocked Scripts: %i\n", alwaysUnlockedScriptCount);
        alwaysUnlockedScripts = new (SCRIPT_MANAGER_FILE, 832, 2) int[alwaysUnlockedScriptCount];
        for (int i = 0; i < alwaysUnlockedScriptCount; ++i) {
            stream->read(reinterpret_cast<unsigned char *>(&alwaysUnlockedScripts[i]), sizeof(int));
            FromLittleEndian(alwaysUnlockedScripts[i]);
            glf::Console::Println("%i- %s\n", i, scriptNames[alwaysUnlockedScripts[i]].c_str());
        }
    }
    readValue(stream, storyScriptCount);
    if (storyScriptCount) {
        glf::Console::Println("Unlocked Scripts: %i\n", storyScriptCount);
        storyScripts = new (SCRIPT_MANAGER_FILE, 847, 2) int[storyScriptCount];
        for (int i = 0; i < storyScriptCount; ++i) {
            stream->read(reinterpret_cast<unsigned char *>(&storyScripts[i]), sizeof(int));
            FromLittleEndian(storyScripts[i]);
            glf::Console::Println("%i- %s\n", i, scriptNames[storyScripts[i]].c_str());
        }
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}

bool ScriptManager::loadCinematicScript(const char *filename)
{
    cinematicScriptFrames.clear();
    cinematicScripts.clear();
    ResStream buffer(filename, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    if (buffer.IsOpen()) {
    cinematicScriptFrames.resize(stream.ReadInt());
    for (int i = 0; (unsigned int)i < cinematicScriptFrames.size(); ++i)
        cinematicScriptFrames[i] = stream.ReadInt();
    cinematicScripts.resize(stream.ReadInt());
    for (int i = 0; (unsigned int)i < cinematicScripts.size(); ++i)
        cinematicScripts[i] = stream.ReadInt();
    stream.Close();
    buffer.Close();
        return true;
    }
    glf::Console::Println("{push:red}timeline %s does not exist!!!{pop}", filename);
    return false;
}
