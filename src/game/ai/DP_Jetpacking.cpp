// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glf {
class KeyboardEvent;
}

namespace glitch {
namespace video {
class IVideoDriver;
}
}

class DebugProfile {
public:
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);
    virtual void draw(glitch::video::IVideoDriver *driver);
    virtual void draw2D(glitch::video::IVideoDriver *driver);

private:
    bool active;
    const char *name;
};

class LevelObject {
public:
    unsigned char unknown_00[80];
    int metatype;
};

class Jetpack : public LevelObject {
public:
    void move(float direction, float intensity);
};

class CControlManager {
public:
    LevelObject *getTarget() const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97012];
    CControlManager *controlManager;
};

class GameObjectManager {
public:
    static bool isJetpack(int metatype);
};

// Debug controls for flying the jetpack with the keyboard.
class DP_Jetpacking : public DebugProfile {
public:
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();

    __attribute__((used)) void steer(bool active, float direction, bool &steering, bool left, bool right)
    {
        static float intensity;
        if (active) {
            if (left)
                direction += 0.7853982f; // A quarter of pi.
            else if (right)
                direction -= 0.7853982f;
            jetpack->move(direction, intensity);
            intensity += 0.01f;
            steering = true;
        } else {
            steering = false;
            intensity = 0;
        }
    }

private:
    Jetpack *jetpack;
    int unknown_10;
};

void DP_Jetpacking::activate()
{
    LevelObject *target = Application::s_application->controlManager->getTarget();
    if (target && GameObjectManager::isJetpack(target->metatype))
        jetpack = static_cast<Jetpack *>(target);
    unknown_10 = -1;
    DebugProfile::activate();
}

void DP_Jetpacking::deactivate()
{
    jetpack = 0;
    DebugProfile::deactivate();
}

void DP_Jetpacking::showHelp()
{
    DebugProfile::showHelp();
}
