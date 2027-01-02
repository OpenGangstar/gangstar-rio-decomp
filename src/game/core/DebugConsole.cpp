// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp src/game/core/DebugConsole.cpp.

extern "C" void *memset(void *destination, int value, unsigned int size);
void *operator new(unsigned int size);

namespace glf {
struct KeyboardEvent {
    enum { TYPE_KEY_RELEASED = 205 };

    unsigned short type;
    unsigned char unknown_02[18];
    int key;
};
}

namespace glitch {
namespace core {
template <class T> class CMatrix4 {
public:
    CMatrix4()
    {
        definitelyIdentityMatrix = false;
        memset(M, 0, sizeof(M));
        M[0] = 1.0f;
        M[5] = 1.0f;
        M[10] = 1.0f;
        M[15] = 1.0f;
        definitelyIdentityMatrix = true;
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};
}
namespace video {
class IVideoDriver {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void setTransform(int state, const core::CMatrix4<float> &transformation);
};
}
}

glitch::video::IVideoDriver *GetVideoDriver();

class ASprite {
public:
    static glitch::core::CMatrix4<float> s_global_transform;
};

class DebugProfile {
public:
    DebugProfile(const char *name) : active(false), name(name) {}
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);
    virtual void draw(glitch::video::IVideoDriver *driver);
    virtual void draw2D(glitch::video::IVideoDriver *driver);

    bool active;
    const char *name;
};

class DP_Default : public DebugProfile {
public:
    DP_Default() : DebugProfile("Default") {}
    virtual void activate();
};

class DP_Targeting : public DebugProfile {
public:
    DP_Targeting() : DebugProfile("Targeting"), unknown_0c(0.0f), unknown_10(0.0f), unknown_14(false) {}
    virtual void activate();

private:
    float unknown_0c;
    float unknown_10;
    bool unknown_14;
};

class DP_Bike : public DebugProfile {
public:
    DP_Bike() : DebugProfile("Bike"), unknown_0c(-1) {}
    // Defined in the class in retail, where the symbols are weak; DP_Bike.cpp holds the matching copies.
    virtual inline void showHelp();
    virtual inline void onKeyboardInput(const glf::KeyboardEvent &event);

private:
    int unknown_0c;
};

class DP_Driving : public DebugProfile {
public:
    DP_Driving() : DebugProfile("Driving"), unknown_0c(0) {}
    virtual void activate();

private:
    int unknown_0c;
    int unknown_10[3];
};

class DP_Melee : public DebugProfile {
public:
    DP_Melee() : DebugProfile("Melee"), unknown_0c(0) {}
    virtual void activate();

private:
    int unknown_0c;
};

class DP_Jetpacking : public DebugProfile {
public:
    DP_Jetpacking() : DebugProfile("Jetpacking"), unknown_0c(0) {}
    virtual void activate();

private:
    int unknown_0c;
    int unknown_10[3];
};

template <class T> class GameAllocator;

namespace std {
template <class T, class Allocator> class vector {
public:
    unsigned int size() const { return finish - start; }
    T &operator[](unsigned int index) { return start[index]; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

extern bool isActiveProfile;

class DebugConsole {
public:
    DebugConsole();
    ~DebugConsole();
    static DebugConsole *getInstance();
    void draw();
    void draw2D();
    void activateProfile(int index);
    void onKeyboardEvent(const glf::KeyboardEvent &event);

private:
    // Both work on s_profiles; the game keeps them out of line.
    static void addProfile(DebugProfile *const &profile);
    static unsigned int getProfileCount();

    static DebugConsole *s_instance;
    static std::vector<DebugProfile *, GameAllocator<DebugProfile *> > s_profiles;
    static int s_currentActiveProfile;
};

DebugConsole *DebugConsole::getInstance()
{
    if (!s_instance)
        s_instance = new DebugConsole;
    return s_instance;
}

DebugConsole::DebugConsole()
{
    addProfile(new DP_Default);
    addProfile(new DP_Targeting);
    addProfile(new DP_Bike);
    addProfile(new DP_Driving);
    addProfile(new DP_Melee);
    addProfile(new DP_Jetpacking);
    s_currentActiveProfile = 0;
}

DebugConsole::~DebugConsole()
{
}

void DebugConsole::draw()
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->setTransform(0, glitch::core::CMatrix4<float>());
    if (s_currentActiveProfile > 0 && s_currentActiveProfile < s_profiles.size())
        s_profiles[s_currentActiveProfile]->draw(driver);
}

void DebugConsole::draw2D()
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->setTransform(0, ASprite::s_global_transform);
    if (s_currentActiveProfile > 0 && s_currentActiveProfile < s_profiles.size())
        s_profiles[s_currentActiveProfile]->draw2D(driver);
}

void DebugConsole::activateProfile(int index)
{
    if (index > 0 && index < s_profiles.size()) {
        DebugProfile *profile = s_profiles[index];
        bool toggled = profile->active && !isActiveProfile;
        if (toggled) {
            profile->deactivate();
            s_currentActiveProfile = 0;
        } else {
            profile->activate();
            s_currentActiveProfile = index;
        }
    }
}

void DebugConsole::onKeyboardEvent(const glf::KeyboardEvent &event)
{
    if (event.key >= 41 && event.key <= 51) {
        if (event.type == glf::KeyboardEvent::TYPE_KEY_RELEASED)
            activateProfile(event.key - 40);
    } else {
        int current = s_currentActiveProfile;
        if (current > 0 && current < getProfileCount())
            s_profiles[current]->onKeyboardInput(event);
        s_profiles[0]->onKeyboardInput(event);
    }
}
