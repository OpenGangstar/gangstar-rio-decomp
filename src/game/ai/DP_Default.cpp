// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from Miami Vindication's DebugConsole.cpp. Rio lists the keys.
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
};

class DP_Default : public DebugProfile {
public:
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);
};

void DP_Default::showHelp()
{
    DebugProfile::showHelp();
    glf::Console::Println("\t[1 - Toggle between landscape and portrait.]\n");
    glf::Console::Println("\t[8 - (MONITOR_MEMORY) Dump memory.]\n");
    glf::Console::Println("\t[9 - (SceneNodeManager) Report.]\n");
    glf::Console::Println("\t[ESCAPE - Close the application.]\n");
    glf::Console::Println("\t[SPACE - Skip to next frame if paused.]\n");
    glf::Console::Println("\t[PAUSE - Pause the application.]\n");
    glf::Console::Println("\t[PRIOR - Increase wanted level.]\n");
    glf::Console::Println("\t[NEXT - Decrease wanted level.]\n");
    glf::Console::Println("\t[END - (Script) Go to next checkpoint.]\n");
    glf::Console::Println("\t[INSERT - (Script) Go to next mission.]\n");
    glf::Console::Println("\t[DELETE - (Script) Rewind script.]\n");
    glf::Console::Println("\t[NUMPAD 0 - Toggle gravity on player.]\n");
    glf::Console::Println("\t[X - Makes the player go up.]\n");
    glf::Console::Println("\t[C - Makes the player go down.]\n");
    glf::Console::Println("\t[WASD - Move the player.]\n");
    glf::Console::Println("\t[B - Toggle between automatic and button triggered cover modes.]\n");
    glf::Console::Println("\t[C - Toggle between using camera offset.]\n");
    glf::Console::Println("\t[F - Use current weapon.]\n");
    glf::Console::Println("\t[O - Attach camera to the current targeted NPC if any or to the player if not.]\n");
    glf::Console::Println("\t[P - Switch HUD controls between the current targeted NPC and player.]\n");
    glf::Console::Println("\t[R - Set current weapon ammo to 500.]\n");
    glf::Console::Println("\t[T - Toggle between walk and run.]\n");
    glf::Console::Println("\t[/ - Reset animation speed to normal.]\n");
    glf::Console::Println("\t[* - Set animation speed to x10.]\n");
    glf::Console::Println("\t[- - Decrease animation speed.]\n");
    glf::Console::Println("\t[+ - Increase animation speed.]\n");
    glf::Console::Println("\t[J - Collision Debug.]\n");
}
