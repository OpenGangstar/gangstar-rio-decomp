// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::streamingUpdate, after gangstar-mv-decomp, src/game/rendering/GS3DStuff.cpp. The class views are partial; unknown slots follow the retail vtables.
// The use of __builtin_expect in operator-> only reproduces the order in which retail places the rare blocks.
extern "C" {
int strcmp(const char *left, const char *right);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

namespace glf {
class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

int AndroidGetWifiState();
void AndroidOpenWelcomScreen(const char *language);
}

namespace glitch {
class IReferenceCountedBase {
public:
    int references;
};

// Unnamed in retail: changes a counter and returns its new value.
int raiseReferences(const IReferenceCountedBase *object, int amount);

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object) { raiseReferences(object, 1); }
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        if (__builtin_expect(!px, 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d &other) const;
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};
}

namespace scene {
enum E_NODE_FLAGS { ENF_VISIBLE = 0x18 };

class ISceneNode : virtual public IReferenceCounted {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    core::vector3d<float> getAbsolutePosition() const;
    bool isVisible() const { return (flags & ENF_VISIBLE) == ENF_VISIBLE; }

    unsigned char unknownData_04[244];
    unsigned int flags;
};

class ICameraSceneNode : public ISceneNode {
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class SceneManager {
public:
    unsigned char unknown_00[216];
    boost::intrusive_ptr<glitch::scene::ICameraSceneNode> activeCamera;
};

struct Device {
    unsigned char unknown_00[24];
    SceneManager *sceneManager;
};

class StringManager {
public:
    const char *getCurrentPackString() const;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;
    static int g_numLaunch;
    static bool s_reviewPopup_update;
    static bool s_reviewPopup_launching;

    unsigned char unknown_00[96956];
    Device *device;
    unsigned char unknown_17ac0[40];
    StringManager *stringManager;
};

class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual vector3df getPosition() const;
    unsigned char unknownData_04[32];
    glitch::scene::ISceneNode *sceneNode;
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void enterMode(int mode, LevelObject *target, float duration, int unknown);
    void update(float elapsed);
};

class World {
public:
    void UpdateStreaming(vector3df &position, float radius, float farRadius);

    static World sWorld;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void showLoading();
    void hideLoading();
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void activateScreen();
    void unlock();
};

class InGameTextLayout {
public:
    void clearAllText();
};

class MainMenuLayout {
public:
    void showReviewPopup2();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    void *unknown_00;
    InGameTextLayout *inGameText;
    void *unknown_08[2];
    MainMenuLayout *mainMenu;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State>
    bool isState();

    static bool s_isInMainMenu;
};

// The settings for the speed of the phone, as far as they are used here.
struct PhonePerf {
    unsigned char unknown_00[212];
    int streamingRadius;     // The meaning of the two radii is inferred.
    unsigned char unknown_d8[12];
    int farStreamingRadius;
};

extern PhonePerf *gPhonePerf;
extern const char *checkname;
extern bool g_Loading;
extern bool gEnableEnvironment;
extern bool gFromContinueGame;
extern int gIsReallyDoneLoopCount;
extern vector3df gLastStreamedPos;
extern int g_trakingRespectLevel;
extern bool s_isInSplashScreen;
extern bool is_show_review;

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
    static void streamingUpdate(int elapsed);

    static int s_streamingState;
    static int s_streamingTimer;
    static int s_streamingDuration;
    static int s_streamingElapsed;
    static bool s_skipFadeIn;
};

// File-local in retail: how often the state for streaming ran, and how often in a row everything was loaded.
static int s_streamingFrames;
static int s_streamingDoneFrames;

// Whether the world has been loading for so long that the loading screen has to be shown again. Inferred; the two
// returns give the call its place in front of the failed assertions.
static inline bool isStreamingSlow(int elapsed)
{
    if (elapsed >= 2000)
        return true;
    return false;
}

void GS3DStuff::streamingUpdate(int elapsed)
{
    s_streamingTimer -= elapsed;
    switch (s_streamingState) {
    case 1:
        if (s_streamingTimer <= 0) {
            s_streamingTimer = 0;
            s_streamingState = 0;
            s_streamingElapsed = 0;
            s_streamingDuration = 1;
        }
        break;
    case 3:
        if (s_streamingTimer < 0) {
            s_streamingFrames = 0;
            s_streamingState = 2;
            s_streamingElapsed = 0;
            s_streamingDoneFrames = 0;
        }
        break;
    case 2: {
        ++s_streamingFrames;
        if (strcmp(checkname, "CloseInGameMenu") != 0)
            ScriptManager::getInstance()->showLoading();
        const bool allDone = IsAllStreamingDone();
        g_Loading = true;
        bool ready = false;
        if (allDone)
            ready = ++s_streamingDoneFrames > 4;
        else
            s_streamingDoneFrames = 0;
        glf::Thread::Sleep(10);

        boost::intrusive_ptr<glitch::scene::ICameraSceneNode> camera =
            Application::GetInstance()->device->sceneManager->activeCamera;
        vector3df position = camera->getAbsolutePosition();
        if (ready) {
            const bool playing = StateMachine::getInstance()->isState<GS3DStuff>();
            if (gFromContinueGame && playing && gIsReallyDoneLoopCount < 5) {
                ++gIsReallyDoneLoopCount;
                vector3df last = gLastStreamedPos;
                const vector3df current = Player::s_player->getPosition();
                position.X = current.X;
                position.Y = current.Y;
                position.Z = 0;
                last.Z = 0;
                if ((position - last).getLengthSQ() > 2250000.0f) {
                    // The camera has to follow the player before the world around it can load.
                    const bool visible = Player::s_player->sceneNode->isVisible();
                    Player::s_player->sceneNode->setVisible(true);
                    CameraManager::getInstance()->enterMode(0, Player::s_player, 0, 0);
                    CameraManager::getInstance()->update(1000);
                    World::sWorld.UpdateStreaming(position, gPhonePerf->streamingRadius,
                                                  gPhonePerf->farStreamingRadius);
                    Player::s_player->sceneNode->setVisible(visible);
                    s_streamingDoneFrames = 0;
                    ready = false;
                }
            }
        }
        if (!ready) {
            s_streamingFrames = 0;
            Application::GetInstance()->device->sceneManager->activeCamera->unknown_13c();
            if (gEnableEnvironment)
                World::sWorld.UpdateStreaming(position, gPhonePerf->streamingRadius, gPhonePerf->farStreamingRadius);
            s_streamingElapsed += elapsed;
            if (isStreamingSlow(s_streamingElapsed))
                ScriptManager::getInstance()->showLoading();
        } else {
            gFromContinueGame = false;
            gIsReallyDoneLoopCount = 0;
            g_Loading = false;
            if (s_skipFadeIn) {
                s_skipFadeIn = false;
                s_streamingState = 0;
            } else {
                s_streamingState = 1;
                s_streamingDuration = s_streamingTimer = 500;
            }
            ScriptManager::getInstance()->hideLoading();
            CHudManager::getInstance()->activateScreen();
            CHudManager::getInstance()->unlock();
            if (g_trakingRespectLevel && StateMachine::s_isInMainMenu && !s_isInSplashScreen
                && glf::AndroidGetWifiState() == 1) {
                glf::AndroidOpenWelcomScreen(Application::GetInstance()->stringManager->getCurrentPackString());
                s_isInSplashScreen = true;
            }
            if (Application::g_numLaunch > 2 && !Application::s_reviewPopup_update && is_show_review) {
                MenuMgr::getInstance()->inGameText->clearAllText();
                MenuMgr::getInstance()->mainMenu->showReviewPopup2();
                is_show_review = false;
                Application::s_reviewPopup_launching = true;
            }
        }
        break;
    }
    }
}
