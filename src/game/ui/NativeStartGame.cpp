// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size, const char *file, int line, int category);
void operator delete(void *memory) throw();

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace gameswf {
class FunctionCall;
}

extern int iWidth;
extern int iHeight;
extern bool g_Loading;
extern int g_trakingRespectLevel;

class Application {
public:
    void cleanAllReleasedGamePadBtns();
    void GetScreenDimensions(int &width, int &height) const;

    static Application *s_application;
};

class GameDataFilesMgr {
public:
    unsigned char unknown_00[20];
    bool unknown_14;
};

namespace glf {
template <class T>
class Singleton {
public:
    static T *GetInstance();
};
}

class Player {
public:
    void resetConsumables();

    static Player *s_player;
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void gameLoad(bool unknown);
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void stopLowFpsMusic();
};

class GS3DStuff {
public:
    static void SwitchLocation(int location);
    static void streamingInit();
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

// File-local in retail at 0x5b3340, so its real name is unknown.
void trackEvent(glot::TrackingManager *manager, int event, int value);

class InGameTextLayout {
public:
    InGameTextLayout();

private:
    unsigned char unknown_00[44];
};

class UnderlayLayout {
public:
    UnderlayLayout();

private:
    unsigned char unknown_00[12];
};

// The file name and lines are those retail passes to the allocator.
#define NATIVE_MENU_MGR_HEADER "../../sources_spec/game/menus/NativeMenuMgr.h"

class MenuMgr {
public:
    static MenuMgr *getInstance();
    // The names of both functions are inferred.
    void createInGameTextLayout()
    {
        if (!inGameText)
            inGameText = new (NATIVE_MENU_MGR_HEADER, 1040, 1) InGameTextLayout();
    }
    void createUnderlayLayout()
    {
        if (!underlay)
            underlay = new (NATIVE_MENU_MGR_HEADER, 1022, 1) UnderlayLayout();
    }

    int unknown_00;
    InGameTextLayout *inGameText;
    int unknown_08;
    UnderlayLayout *underlay;
    unsigned char unknown_10[164];
    bool unknown_b4;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void showLoading();
};

void NativeStartGame(const gameswf::FunctionCall &)
{
    Application::s_application->cleanAllReleasedGamePadBtns();
    Application::s_application->GetScreenDimensions(iWidth, iHeight);
    if (!glf::Singleton<GameDataFilesMgr>::GetInstance()->unknown_14) {
        g_Loading = true;
        Player::s_player->resetConsumables();
        StateMachine::s_isInMainMenu = false;
        StoryManager::getInstance()->gameLoad(true);
        SoundManager::getInstance()->stopLowFpsMusic();
        GS3DStuff::SwitchLocation(2);
        GS3DStuff::streamingInit();
        trackEvent(glot::TrackingManager::GetInstance(), 8939, g_trakingRespectLevel);
        MenuMgr::getInstance()->createInGameTextLayout();
        MenuMgr::getInstance()->createUnderlayLayout();
        MenuMgr::getInstance()->unknown_b4 = true;
        ScriptManager::getInstance()->showLoading();
    }
}
