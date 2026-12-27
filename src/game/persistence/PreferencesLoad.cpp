// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Preferences::LoadAndApply reads the settings file and applies its blocks. Its structure follows
// gangstar-mv-decomp src/game/persistence/Preferences.cpp.

#include "Preferences.h"

bool Preferences::LoadAndApply(bool loadBasic)
{
    if (loadBasic) {
        if (!LoadBasicPreferences())
            return false;
    }
    FileStream file(GetDefaultFilename(), 129);
    if (!file.IsValid()) {
        g_firstUpdateLaunch = 1;
        return false;
    }
    DataStream data(file, DataStream::NATIVE_ENDIAN);
    SetDataStream(&data);
    glf::Console::Println("Preferences::LoadAndApply(%i)\n", loadBasic);
    CHudManager::getInstance();
    glf::Console::Println("Preferences::LoadAndApply ");
    bool loaded = false;
    if (file.Size() > 0) {
        Block next;
        BlockInt block;
        BlockString playlist;
        loaded = true;
        bool finished = false;
        while (!finished && loaded && PeekBlock(next)) {
            switch (next.id) {
            case BLOCK_VERSION:
                glf::Console::Println("\t[GAMEVERSION: ");
                loaded = ReadBlock(block);
                if (loaded) {
                    const unsigned int version = block.value;
                    sprintf(g_versionLastPlayed, "%d.%d.%d%c", version >> 24, (version >> 16) & 0xff, (version >> 8) & 0xff,
                            version & 0xff);
                    glf::Console::Println("%i %s", block.value, g_versionLastPlayed);
                }
                glf::Console::Println("]\n");
                break;
            case BLOCK_LANGUAGE:
                glf::Console::Println("\t[LANGUAGE: ");
                loaded = ReadBlock(block);
                if (loaded)
                    glf::Console::Println("%i", block.value);
                glf::Console::Println("]\n");
                break;
            case BLOCK_SFX_VOLUME:
                glf::Console::Println("\t[VOLUMESFX: ");
                loaded = ReadBlock(block);
                if (loaded)
                    glf::Console::Println("%i", block.value);
                glf::Console::Println("]\n");
                break;
            case BLOCK_VFX_VOLUME:
                glf::Console::Println("\t[VOLUMEVFX: ");
                loaded = ReadBlock(block);
                if (loaded)
                    glf::Console::Println("%i", block.value);
                glf::Console::Println("]\n");
                break;
            case BLOCK_MUSIC_VOLUME:
                glf::Console::Println("\t[VOLUMEMUSIC: ");
                loaded = ReadBlock(block);
                if (loaded)
                    glf::Console::Println("%i", block.value);
                glf::Console::Println("]\n");
                break;
            case BLOCK_ORIENTATION:
                glf::Console::Println("\t[ORIENTATION: ");
                loaded = ReadBlock(block);
                if (loaded)
                    glf::Console::Println("%i", block.value);
                glf::Console::Println("]\n");
                break;
            case BLOCK_5:
                glf::Console::Println("\t[END_BASIC_PREFERENCES: ");
                loaded = ReadBlock(block);
                if (loaded)
                    glf::Console::Println("%i", block.value);
                glf::Console::Println("]\n");
                break;
            case BLOCK_6: {
                glf::Console::Println("\t[CONTROLSCHEME: ");
                BlockInt value;
                loaded = ReadBlock(value);
                if (loaded) {
                    MenuMgr *const menus = MenuMgr::getInstance();
                    menus->unknown_5c = value.value;
                    switch (menus->unknown_5c) {
                    case 0:
                        CHudManager::getInstance()->setSteeringMode(menus->unknown_3c);
                        CHudManager::getInstance()->setThrottleMode(menus->unknown_54);
                        break;
                    case 1:
                        CHudManager::getInstance()->setSteeringMode(menus->unknown_3c);
                        CHudManager::getInstance()->setThrottleMode(menus->unknown_4c);
                        break;
                    case 2:
                        CHudManager::getInstance()->setSteeringMode(menus->unknown_44);
                        CHudManager::getInstance()->setThrottleMode(menus->unknown_54);
                        break;
                    case 3:
                        CHudManager::getInstance()->setSteeringMode(menus->unknown_44);
                        CHudManager::getInstance()->setThrottleMode(menus->unknown_4c);
                        break;
                    case 4:
                        CHudManager::getInstance()->setSteeringMode(menus->unknown_34);
                        CHudManager::getInstance()->setThrottleMode(menus->unknown_4c);
                        break;
                    case 5:
                        CHudManager::getInstance()->setSteeringMode(menus->unknown_34);
                        CHudManager::getInstance()->setThrottleMode(menus->unknown_54);
                        break;
                    default:
                        menus->unknown_5c = -1;
                        break;
                    }
                    glf::Console::Println("%i", value.value);
                }
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_7: {
                glf::Console::Println("\t[CONTROLSENSIVITY: ");
                BlockFloat value;
                loaded = ReadBlock(value);
                if (loaded) {
                    MenuMgr::getInstance()->unknown_60 = value.value;
                    glf::Console::Println("%f", value.value);
                }
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_STORY: {
                glf::Console::Println("\t[SHOWTUTORIALS: ");
                BlockBool value;
                loaded = ReadBlock(value);
                if (loaded) {
                    StoryManager *const story = StoryManager::getInstance();
                    if (value.value)
                        story->flags |= 1;
                    else
                        story->flags &= ~1u;
                    glf::Console::Println("%i", value.value);
                }
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_PLAYLIST:
                glf::Console::Println("\t[PLAYLIST: ");
                loaded = ReadBlock(playlist);
                if (loaded) {
                    const int index = SoundManager::getInstance()->getPlaylistIndexFromString(playlist.value.c_str());
                    SoundManager::getInstance()->setPlaylist(index);
                    glf::Console::Println("%s", playlist.value.c_str());
                }
                glf::Console::Println("]\n");
                break;
            case BLOCK_ACHIEVEMENT: {
                glf::Console::Println("\t[ACHIEVEMENT: ");
                BlockInt value;
                loaded = ReadBlock(value);
                if (loaded) {
                    AchievementManager::getInstance()->completeAchievement(value.value, false);
                    glf::Console::Println("%i", value.value);
                }
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_11: {
                glf::Console::Println("\t[WHEELIESTOPPIES: ");
                BlockBool value;
                loaded = ReadBlock(value);
                if (loaded) {
                    MenuMgr::getInstance()->unknown_ca = value.value;
                    glf::Console::Println("%i", value.value);
                }
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_12: {
                glf::Console::Println("\t[AUTOGPS: ");
                BlockBool value;
                loaded = ReadBlock(value);
                if (loaded) {
                    MenuMgr *const menus = MenuMgr::getInstance();
                    menus->unknown_cb = value.value;
                    if (menus->unknown_cb)
                        GPSManager::getInstance()->showMissionGPS(true);
                    else
                        GPSManager::getInstance()->hideMissionGPS(true);
                    glf::Console::Println("%i", value.value);
                }
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_13:
                if (g_minor) {
                    glf::Console::Println("\t[PUSHNOTIFICATION: ");
                    BlockBool value;
                    loaded = ReadBlock(value);
                    if (loaded) {
                        MenuMgr::getInstance()->unknown_cc = value.value;
                        glf::Console::Println("%i", value.value);
                    }
                    glf::Console::Println("]\n");
                    break;
                }
                // Retail falls through to the calibration block.
            case BLOCK_LEAN_CENTER: {
                glf::Console::Println("\t[CALIBRATION: ");
                BlockInt value;
                loaded = ReadBlock(value);
                if (loaded)
                    glf::Console::Println("%i", value.value);
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_15:
            case BLOCK_16:
            case BLOCK_17: {
                glf::Console::Println("\t[SESSIONTIME/CASH/RESPECTLEVEL: ");
                BlockInt value;
                loaded = ReadBlock(value);
                if (loaded)
                    glf::Console::Println("%i", value.value);
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_FIRST_LAUNCH: {
                glf::Console::Println("\t[FIRSTUPDATELAUNCH: ");
                BlockInt value;
                loaded = ReadBlock(value);
                if (loaded) {
                    g_firstUpdateLaunch = value.value;
                    glf::Console::Println("%i", value.value);
                }
                glf::Console::Println("]\n");
                break;
            }
            case BLOCK_REVIEW: {
                BlockBool value;
                loaded = ReadBlock(value);
                if (loaded)
                    Application::s_reviewPopup_update = value.value;
                break;
            }
            case BLOCK_LAUNCH_COUNT: {
                BlockInt value;
                loaded = ReadBlock(value);
                if (loaded)
                    Application::g_numLaunch = value.value;
                break;
            }
            case BLOCK_END:
                glf::Console::Println("\t[END_OF_PREFERENCES]\n");
                finished = true;
                break;
            default:
                glf::Console::Println("\t[UNKNOWN: ");
                loaded = ReadBlock(block);
                if (loaded)
                    glf::Console::Println("%i", block.value);
                glf::Console::Println("]\n");
                break;
            }
        }
        while (AchievementManager::getInstance()->hasNewCompletedAchievements())
            AchievementManager::getInstance()->popCompletedAchievement();
    }
    SetDataStream(0);
    file.Close();
glf::Console::Println(loaded ? "OK\n" : "FAILED\n");
    return loaded;
}
