// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::UpdateAfterMovie. Member names are inferred from their use and unknown_
// members are named after their offset.

extern "C" char *strstr(const char *text, const char *part);
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace boost {

template <class T>
class intrusive_ptr {
public:
    T *get() const { return px; }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glf {

enum Orientation {
    ORIENTATION_UNKNOWN = 0
};

class EventManager {
public:
    void DispatchEvents();
};

class App {
public:
    virtual ~App();

    static App *GetInstance();
    EventManager *GetEventMgr();
    Orientation GetOrientation() const;
    void Update();

private:
    unsigned char unknown_00004[96916];
};

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

int GetMilliseconds();
void AndroidSetNoSwapFrames(int frames);

}

namespace glitch {

class ITimer {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual unsigned int getTime();
};

class IDevice {
public:
    void run();

    ITimer *getTimer() const { return m_timer; }

private:
    unsigned char unknown_00[28];
    ITimer *m_timer;
};

}

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    void Update(int elapsed);
};
}

class StateBase;

class StateMachine {
public:
    template <class T>
    T *getStateT();
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void resumeAllSounds();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInBdaeCinematic() const;
};

class InGameAppStore {
public:
    void Update(int elapsed);
};

class GS3DStuff {
public:
    static int GetCurrentOrientation();
};

extern bool g_deviceDidRegisterForNotification;
extern bool gIsSuspended;
extern bool g_updateVehicleMaterials;
extern bool g_updateVehicleMaterialsNow;
extern bool gIsAdreno;
extern int gMainThreadSleepEveryFrame;
extern int gTimerNumFrames;
extern int gTimer;
extern int gUpdateTime;
extern int gDrawTime;
extern int g_frameLimiter;
extern int g_fixedTimeStep;
extern float gAvgUpdate;
extern float gAvgDraw;
extern float gAddSleepTime;

void SendAppleUserInfo();
bool paintIGP();
bool releaseIGP();
bool isInGLLive();
void UpdateMemValues();
void setPromptOrientation(bool flipped);
const char *AndroidGetDeviceModel();

// Unnamed in retail.
static unsigned int s_firstUpdateTime;
static float s_frameTime;
static float s_measuredTime;
static unsigned int s_measuredFrames;

class Application : public glf::App {
public:
    void UpdateAfterMovie();
    void UpdateKeys();
    void OnOrientationChanged(glf::Orientation orientation);
    void _Update(int elapsed);
    void _Draw();

    // Inline in retail; the name is not known.
    static void updateSleepTimer(int elapsed)
    {
        if (g_sleepTimer != 0) {
            g_sleepTimer += elapsed;
            if (g_sleepTimer > 4000) {
                g_sleepTimer = 0;
                gIsSuspended = true;
            }
        }
    }

    static bool s_isInIGP;
    static bool s_isIGPFinishedRelease;
    static int g_sleepTimer;

private:
    unsigned char unknown_17a98[36];
    boost::intrusive_ptr<glitch::IDevice> m_device;
    unsigned char unknown_17ac0[36];
    StateMachine *m_stateMachine;
    unsigned char unknown_17ae8[16];
    bool m_wasInGLLive;
    InGameAppStore *m_appStore;
    unsigned char unknown_17b00[8];
    unsigned int m_lastUpdateTime;
    unsigned char unknown_17b0c[16];
    glf::Orientation m_orientation;
    unsigned char unknown_17b20[44];
    int m_elapsed;
    int m_realElapsed;
};

// Retail has this operator as a separate function too, so GCC inlined it late.
// Stand-in for instances elsewhere in the retail code: without it Application::UpdateAfterMovie does not match.
extern template glitch::IDevice *boost::intrusive_ptr<glitch::IDevice>::operator->() const;

// Runs one frame once no movie is playing: advertisement and online pages first, then the
// update and the drawing, with the elapsed time adjusted for slow tablets.
void Application::UpdateAfterMovie()
{
    glf::GetMilliseconds();
    if (g_deviceDidRegisterForNotification) {
        SendAppleUserInfo();
        g_deviceDidRegisterForNotification = false;
    }

    SoundManager *sounds = SoundManager::getInstance();
    if (s_isInIGP) {
        if (paintIGP()) {
            s_isInIGP = false;
            s_isIGPFinishedRelease = releaseIGP();
            sounds->resumeAllSounds();
        }
        return;
    }
    if (!s_isIGPFinishedRelease)
        s_isIGPFinishedRelease = releaseIGP();
    if (gIsSuspended) {
        glf::App::GetInstance()->GetEventMgr()->DispatchEvents();
        return;
    }
    if (m_orientation != GetOrientation())
        OnOrientationChanged(GetOrientation());
    if (isInGLLive()) {
        m_wasInGLLive = true;
        return;
    }
    if (g_updateVehicleMaterials) {
        g_updateVehicleMaterials = false;
        g_updateVehicleMaterialsNow = true;
    }
    if (m_wasInGLLive) {
        sounds->resumeAllSounds();
        m_wasInGLLive = false;
    }

    UpdateMemValues();
    if (gMainThreadSleepEveryFrame > 0)
        glf::Thread::Sleep(gMainThreadSleepEveryFrame);
    glf::App::Update();
    m_device->run();
    UpdateKeys();

    glitch::ITimer *timer = m_device.get()->getTimer();
    const unsigned int now = timer->getTime();
    if (s_firstUpdateTime == 0)
        s_firstUpdateTime = now;
    StateBase *state = m_stateMachine->getStateT<StateBase>();
    m_realElapsed = m_elapsed = now - m_lastUpdateTime;

    if (strstr(AndroidGetDeviceModel(), "gt-p5210") || strstr(AndroidGetDeviceModel(), "redhookbay")
        || strstr(AndroidGetDeviceModel(), "gt-p5200")) {
        gTimerNumFrames++;
        gTimer += m_elapsed;
        if (gTimer > 1000) {
            gAvgUpdate = static_cast<float>(gUpdateTime) / gTimerNumFrames / gTimer;
            gAvgDraw = static_cast<float>(gDrawTime) / gTimerNumFrames / gTimer;
            gTimerNumFrames = 0;
            gTimer = 0;
            gDrawTime = 0;
            gUpdateTime = 0;
        }
        if (g_frameLimiter > 0) {
            const int frameTime = 1000 / g_frameLimiter;
            if (m_elapsed < frameTime)
                glf::Thread::Sleep(frameTime - m_elapsed);
        } else if (!ScriptManager::getInstance()->isInBdaeCinematic()) {
            m_elapsed = m_elapsed < 50 ? m_elapsed : 50;
        }
        if (g_fixedTimeStep > 0)
            m_elapsed = 1000 / g_fixedTimeStep;
    }

    _Update(m_elapsed);
    updateSleepTimer(m_elapsed);
    if (state != m_stateMachine->getStateT<StateBase>()) {
        if (gIsAdreno)
            glf::AndroidSetNoSwapFrames(3);
    } else {
        if (strstr(AndroidGetDeviceModel(), "gt-p5210") || strstr(AndroidGetDeviceModel(), "redhookbay")
            || strstr(AndroidGetDeviceModel(), "gt-p5200")) {
            if (g_sleepTimer == 0)
                _Draw();
            if (gAddSleepTime > 0.0f)
                glf::Thread::Sleep(static_cast<unsigned int>(1000.0f / gAddSleepTime));
        } else {
            _Draw();
        }
    }

    m_lastUpdateTime = now;
    s_measuredTime += timer->getTime() - now;
    s_measuredFrames++;
    if (s_measuredTime >= 1500.0f) {
        s_frameTime = s_measuredTime / s_measuredFrames;
        s_measuredTime = 0.0f;
        s_measuredFrames = 0;
        s_firstUpdateTime = 0;
    }

    if (!s_isInIGP && !isInGLLive())
        setPromptOrientation(GS3DStuff::GetCurrentOrientation() == 3);
    g_updateVehicleMaterialsNow = false;
    if (m_appStore)
        m_appStore->Update(m_elapsed);
    glot::TrackingManager::GetInstance()->Update(m_elapsed);
    glf::GetMilliseconds();
}
