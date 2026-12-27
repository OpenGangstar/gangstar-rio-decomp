// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Preferences::LoadBasicPreferences reads the first settings of the file, which are needed before the
// managers exist. Its structure follows Preferences::LoadAndApply of gangstar-mv-decomp.

#include "Preferences.h"

bool Preferences::LoadBasicPreferences()
{
    FileStream file(GetDefaultFilename(), 129);
    if (!file.IsValid()) {
        g_firstUpdateLaunch = 1;
        return false;
    }
    DataStream data(file, DataStream::NATIVE_ENDIAN);
    SetDataStream(&data);
    glf::Console::Println("Preferences::LoadBasicPreferences\n");
    bool loaded = false;
    if (file.Size() > 0) {
        Block next;
        BlockInt block;
        BlockString text;
        loaded = true;
        bool finished = false;
        while (!finished && loaded && PeekBlock(next)) {
            switch (next.id) {
            case BLOCK_VERSION: {
                glf::Console::Println("\t[GAMEVERSION: ");
                BlockInt version;
                loaded = ReadBlock(version);
                if (loaded) {
                    const unsigned int value = version.value;
                    g_minor = (value >> 16) & 0xff;
                    glf::Console::Println("version %d.%d.%d.%d", value >> 24, (value >> 16) & 0xff, (value >> 8) & 0xff,
                                          value & 0xff);
                    glf::Console::Println(" %i", version.value);
                }
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_LANGUAGE:
                glf::Console::Println("\t[LANGUAGE: ");
                loaded = ReadBlock(block);
                if (loaded) {
                    if (gLang != NO_LANGUAGE)
                        block.value = gLang;
                    Application *const application = Application::s_application;
                    glf::AndroidgetLangIngame(block.value);
                    application->stringManager->loadPack(block.value);
                    application->stringManager->switchPack(block.value);
                    glf::Console::Println(" %i", block.value);
                }
                glf::Console::Println("]\n");
                break;
            case BLOCK_SFX_VOLUME:
                glf::Console::Println("\t[VOLUMESFX: ");
                loaded = ReadBlock(block);
                if (loaded) {
                    SoundManager::getInstance()->setSfxVolume(static_cast<float>(block.value) * 0.01);
                    SoundManager::getInstance()->setSfxOptionVolume(static_cast<float>(block.value) * 0.01);
                    glf::Console::Println(" %i", block.value);
                }
                glf::Console::Println("]\n");
                break;
            case BLOCK_VFX_VOLUME:
                glf::Console::Println("\t[VOLUMEVFX: ");
                loaded = ReadBlock(block);
                if (loaded) {
                    SoundManager::getInstance()->setVfxVolume(static_cast<float>(block.value) * 0.01);
                    SoundManager::getInstance()->setVfxOptionVolume(static_cast<float>(block.value) * 0.01);
                    glf::Console::Println(" %i", block.value);
                }
                glf::Console::Println("]\n");
                break;
            case BLOCK_MUSIC_VOLUME:
                glf::Console::Println("\t[VOLUMEMUSIC: ");
                loaded = ReadBlock(block);
                if (loaded) {
                    SoundManager::getInstance()->setMusicVolume(static_cast<float>(block.value) * 0.01);
                    SoundManager::getInstance()->setMusicOptionVolume(static_cast<float>(block.value) * 0.01);
                    glf::Console::Println(" %i", block.value);
                }
                glf::Console::Println("]\n");
                break;
            case BLOCK_ORIENTATION:
                glf::Console::Println("\t[VOLUMEMUSIC: ");
                loaded = ReadBlock(block);
                if (loaded) {
                    unsigned int orientation = block.value;
                    if (orientation > Application::ORIENTATION_LAST)
                        orientation = Application::ORIENTATION_DEFAULT;
                    Application::s_application->SetOrientationSetting(
                        static_cast<Application::OrientationSetting>(orientation));
                    glf::Console::Println(" %i", block.value);
                }
                glf::Console::Println("]\n");
                break;
            case BLOCK_5:
                glf::Console::Println("\t[END_BASIC_PREFERENCES: ");
                loaded = ReadBlock(block);
                if (loaded)
                    glf::Console::Println("%i", block.value);
                glf::Console::Println("]\n");
                finished = true; break;
            }
        }
    }
    SetDataStream(0);
    file.Close();
    return loaded;
}
