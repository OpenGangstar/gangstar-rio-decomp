// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The system event handlers of Application and the reset of the pressed game pad buttons.
// Member names are inferred from use; unknown_ members are padding.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

namespace video {

class IVideoDriver {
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
    virtual void releaseUnusedResources();
};

class CTextureManager {
public:
    void unloadTexturesMarkedAsUnloadable();
};

}

class IDevice {
public:
    bool run();
};

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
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

glitch::video::IVideoDriver *GetVideoDriver();
glitch::video::CTextureManager *GetTextureManager();

namespace glf {

struct CoreEvent {
    unsigned short type;
    unsigned short unknown_02;
};

class Mutex {
public:
    bool TryLock();
};

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

}

extern glf::Mutex gCreateImageMutex;

class Application {
public:
    void cleanAllPressedGamePadBtns();
    bool HandleEvent(glf::CoreEvent event, void *sender);
    void onAppEnteredBackground();

private:
    enum { BUTTON_COUNT = 64 };

    unsigned char unknown_00000[96956];
    boost::intrusive_ptr<glitch::IDevice> m_device;
    unsigned char unknown_17ac0[164];
    int m_pressedButtons[BUTTON_COUNT];
};

void Application::cleanAllPressedGamePadBtns()
{
    for (int *button = &m_pressedButtons[0]; button != &m_pressedButtons[BUTTON_COUNT]; ++button)
        *button = 0;
}

bool Application::HandleEvent(glf::CoreEvent, void *)
{
    return false;
}

void Application::onAppEnteredBackground()
{
    // The hint is inferred: retail lays the waiting loop out as the likely path.
    while (__builtin_expect(!gCreateImageMutex.TryLock(), true)) {
        m_device->run();
        glf::Thread::Sleep(5);
    }
    GetVideoDriver()->releaseUnusedResources();
    GetTextureManager()->unloadTexturesMarkedAsUnloadable();
}
