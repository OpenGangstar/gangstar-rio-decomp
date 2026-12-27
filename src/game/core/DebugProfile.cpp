namespace glf {
class KeyboardEvent;

class Console {
public:
    static void Println(const char *format, ...);
};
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

void DebugProfile::activate()
{
    glf::Console::Println("%s Activated.\n", name);
    active = true;
}

void DebugProfile::deactivate()
{
    glf::Console::Println("%s Deactivated.\n", name);
    active = false;
}

void DebugProfile::showHelp()
{
    glf::Console::Println("%s Commands:\n", name);
}

void DebugProfile::onKeyboardInput(const glf::KeyboardEvent &)
{
}

void DebugProfile::draw(glitch::video::IVideoDriver *)
{
}

void DebugProfile::draw2D(glitch::video::IVideoDriver *)
{
}
