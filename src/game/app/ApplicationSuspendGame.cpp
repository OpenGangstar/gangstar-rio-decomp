// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::suspendGame, apart from Application.cpp because AddEvent is expanded in it. Member
// names are inferred from use; unknown_ members are named after their offset.

#include "ApplicationTracking.h"

namespace boost {
template <class T>
class intrusive_ptr {
public:
    T *get() const { return px; }
    T *operator->() const { return px; }

private:
    T *px;
};
}

namespace glitch {

class IReferenceCounted;

namespace video {

class SColor {
public:
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r;
            unsigned char g;
            unsigned char b;
            unsigned char a;
        };
        unsigned int color;
    };
};

class IVideoDriver {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual bool beginScene();
    virtual void endScene();
    virtual void unknown_v014(); virtual void unknown_v018(); virtual void unknown_v01c();
    virtual void unknown_v020(); virtual void unknown_v024(); virtual void unknown_v028();
    virtual void unknown_v02c(); virtual void unknown_v030(); virtual void unknown_v034();
    virtual void unknown_v038(); virtual void unknown_v03c(); virtual void unknown_v040();
    virtual void unknown_v044(); virtual void unknown_v048(); virtual void unknown_v04c();
    virtual void unknown_v050(); virtual void unknown_v054(); virtual void unknown_v058();
    virtual void unknown_v05c(); virtual void unknown_v060(); virtual void unknown_v064();
    virtual void unknown_v068(); virtual void unknown_v06c(); virtual void unknown_v070();
    virtual void unknown_v074(); virtual void unknown_v078(); virtual void unknown_v07c();
    virtual void unknown_v080(); virtual void unknown_v084(); virtual void unknown_v088();
    virtual void clearBuffers(int buffers);
    virtual void unknown_v090(); virtual void unknown_v094(); virtual void unknown_v098();
    virtual void unknown_v09c(); virtual void unknown_v0a0(); virtual void unknown_v0a4();
    virtual void unknown_v0a8(); virtual void unknown_v0ac(); virtual void unknown_v0b0();
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual unsigned int setClearColor(SColor color);
};

}

class IDevice {
public:
    video::IVideoDriver *getVideoDriver() const { return m_videoDriver; }

private:
    unsigned char unknown_00[8];
    video::IVideoDriver *m_videoDriver;
};

}

namespace glf {

class App {
public:
    virtual ~App();

    bool Prepare(int window);
    void Present(int window);

private:
    unsigned char unknown_00004[96916];
};

}

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    bool isInBdaeCinematic() const;
    void pause();
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void pauseAllSounds();
};

class CControlManager {
public:
    void exitSniping(bool transition, bool unknown);
};

class Player {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void unknown_v084(); virtual void unknown_v088(); virtual void unknown_v08c();
    virtual void unknown_v090(); virtual void unknown_v094(); virtual void unknown_v098();
    virtual void unknown_v09c(); virtual void unknown_v0a0(); virtual void unknown_v0a4();
    virtual void unknown_v0a8(); virtual void unknown_v0ac(); virtual void unknown_v0b0();
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual void unknown_v0c0(); virtual void unknown_v0c4(); virtual void unknown_v0c8();
    virtual void unknown_v0cc(); virtual void unknown_v0d0(); virtual void unknown_v0d4();
    virtual void unknown_v0d8(); virtual void unknown_v0dc(); virtual void unknown_v0e0();
    virtual void unknown_v0e4(); virtual void unknown_v0e8(); virtual void unknown_v0ec();
    virtual void unknown_v0f0(); virtual void unknown_v0f4(); virtual void unknown_v0f8();
    virtual void unknown_v0fc(); virtual void unknown_v100(); virtual void unknown_v104();
    virtual void unknown_v108(); virtual void unknown_v10c(); virtual void unknown_v110();
    virtual void unknown_v114(); virtual void unknown_v118(); virtual void unknown_v11c();
    virtual void unknown_v120(); virtual void unknown_v124(); virtual void unknown_v128();
    virtual void unknown_v12c(); virtual void unknown_v130(); virtual void unknown_v134();
    virtual void unknown_v138(); virtual void unknown_v13c(); virtual void unknown_v140();
    virtual void unknown_v144(); virtual void unknown_v148(); virtual void unknown_v14c();
    virtual void unknown_v150(); virtual void unknown_v154(); virtual void unknown_v158();
    virtual void unknown_v15c(); virtual void unknown_v160(); virtual void unknown_v164();
    virtual void unknown_v168(); virtual void unknown_v16c(); virtual void unknown_v170();
    virtual void unknown_v174(); virtual void unknown_v178(); virtual void unknown_v17c();
    virtual void unknown_v180();
    virtual bool isSniping();

    static Player *s_player;
};

extern bool gFirstFrame;
extern bool gIsSuspended;
extern bool g_AllowDualScreen;
extern unsigned int g_trakingRespectLevel;

class Application : public glf::App {
public:
    void suspendGame();

    static Application *s_application;
    static int g_sleepTimer;
    static bool s_inInterrupt;

private:
    unsigned char unknown_17a98[36];
    boost::intrusive_ptr<glitch::IDevice> m_device;
    unsigned char unknown_17ac0[52];
    CControlManager *m_controlManager;
    unsigned char unknown_17af8[48];
    boost::intrusive_ptr<glitch::IReferenceCounted> m_secondScreen;
};

// Pauses scripts and sounds, blanks the screen and reports the interruption.
void Application::suspendGame()
{
    if (gFirstFrame)
        return;
    ScriptManager::getInstance()->isInCinematic();
    ScriptManager::getInstance()->isInBdaeCinematic();
    if (ScriptManager::getInstance()->isInCinematic() || ScriptManager::getInstance()->isInBdaeCinematic())
        ScriptManager::getInstance()->pause();
    SoundManager::getInstance()->pauseAllSounds();
    if (Player::s_player && Player::s_player->isSniping())
        s_application->m_controlManager->exitSniping(true, false);
    g_sleepTimer = 0;
    gIsSuspended = true;
    s_inInterrupt = true;
    if (m_secondScreen.get()) {
        glitch::video::IVideoDriver *const driver = m_device->getVideoDriver();
        Prepare(1);
        glitch::video::SColor color(0, 0, 0, 0);
        driver->setClearColor(color);
        driver->beginScene();
        driver->clearBuffers(7);
        driver->endScene();
        Present(1);
    }
    g_AllowDualScreen = false;
    glot::TrackingManager::GetInstance()->AddEvent(9172, glot::eventPriorityNormal, g_trakingRespectLevel,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
}
