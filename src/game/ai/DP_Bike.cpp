// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glf {
struct KeyboardEvent;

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

protected:
    bool active;
    const char *name;
};

class DP_Bike : public DebugProfile {
public:
    virtual __attribute__((used)) void showHelp()
    {
        DebugProfile::showHelp();
        glf::Console::Println("\t[Num2 - Lean backward]\n");
        glf::Console::Println("\t[Num5 - Reset to middle]\n");
        glf::Console::Println("\t[Num8 - Lean forward]\n");
        glf::Console::Println("\t[Num9 - Cycle through adjustable variables]\n");
        glf::Console::Println("\t[PLUS - Increase current variable]\n");
        glf::Console::Println("\t[MINUS - Decrease current variable]\n");
    }
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);
};
