// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Preferences::SampleAndSave writes the current settings to a file, adapted from gangstar-mv-decomp
// src/game/persistence/Preferences.cpp.

#include "Preferences.h"

bool Preferences::SampleAndSave(const char *path)
{
    FileStream file(path, 178);
    if (!file.IsValid())
        return false;
    DataStream data(file, DataStream::NATIVE_ENDIAN);
    SetDataStream(&data);
    BlockInt block;
    CHudManager::getInstance();
    block.id = BLOCK_VERSION;
    block.value = 0x01010530;
    WriteBlock(block);
    block.id = BLOCK_LANGUAGE;
    block.value = Application::s_application->stringManager->language;
    WriteBlock(block);
    block.id = BLOCK_SFX_VOLUME;
    block.value = static_cast<int>(SoundManager::getInstance()->getSfxOptionVolume() * 100.0f);
    WriteBlock(block);
    block.id = BLOCK_VFX_VOLUME;
    block.value = static_cast<int>(SoundManager::getInstance()->getVfxOptionVolume() * 100.0f);
    WriteBlock(block);
    block.id = BLOCK_MUSIC_VOLUME;
    block.value = static_cast<int>(SoundManager::getInstance()->getMusicOptionVolume() * 100.0f);
    WriteBlock(block);
    block.id = BLOCK_ORIENTATION;
    block.value = Application::s_application->GetOrientationSetting();
    WriteBlock(block);
    block.id = BLOCK_5;
    WriteBlock(block);
    MenuMgr *const menus = MenuMgr::getInstance();
    block.id = BLOCK_6;
    block.value = menus->unknown_5c;
    WriteBlock(block);
    {
        BlockFloat floatBlock;
        floatBlock.id = BLOCK_7;
        floatBlock.value = menus->unknown_60;
        WriteBlock(floatBlock);
    }
    BlockInt leanCenter;
    leanCenter.id = BLOCK_LEAN_CENTER;
    leanCenter.value = Vehicle::accelerometerLeanCenter;
    WriteBlock(leanCenter);
    {
        BlockString playlist;
        playlist.id = BLOCK_PLAYLIST;
        char name[128];
        SoundManager::getInstance()->getPlaylistName(SoundManager::getInstance()->getPlaylist(), name);
        playlist.value = name;
        WriteBlock(playlist);
    }
    BlockInt achievement;
    achievement.id = BLOCK_ACHIEVEMENT;
    const int count = AchievementManager::s_achievementCount;
    for (int i = 0; i < count; ++i) {
        if (AchievementManager::getInstance()->getAchievementFromID(i)->flags & Achievement::UNLOCKED) {
            achievement.value = i;
            WriteBlock(achievement);
        }
    }
    BlockBool menuBlock;
    menuBlock.id = BLOCK_11;
    menuBlock.value = MenuMgr::getInstance()->unknown_ca;
    WriteBlock(menuBlock);
    menuBlock.id = BLOCK_12;
    menuBlock.value = MenuMgr::getInstance()->unknown_cb;
    WriteBlock(menuBlock);
    menuBlock.id = BLOCK_13;
    menuBlock.value = MenuMgr::getInstance()->unknown_cc;
    WriteBlock(menuBlock);
    BlockBool1 story;
    story.id = BLOCK_STORY;
    story.value = StoryManager::getInstance()->flags & 1;
    WriteBlock(story);
    BlockInt firstLaunch;
    firstLaunch.id = BLOCK_FIRST_LAUNCH;
    firstLaunch.value = g_firstUpdateLaunch;
    WriteBlock(firstLaunch);
    BlockBool review;
    review.id = BLOCK_REVIEW;
    review.value = Application::s_reviewPopup_update | StoryManager::s_reviewPopup;
    WriteBlock(review);
    BlockInt launches;
    launches.id = BLOCK_LAUNCH_COUNT;
    launches.value = Application::g_numLaunch;
    WriteBlock(launches);
    block.id = BLOCK_END;
    WriteBlock(block);
    SetDataStream(0);
    file.Close();
    return true;
}
