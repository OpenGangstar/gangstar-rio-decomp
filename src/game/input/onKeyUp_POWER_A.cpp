// FLAGS: -O3 -fno-strict-aliasing
namespace glf {

class Keyboard {
public:
    void RaiseButtonEvent(int button, bool pressed);
};

class InputManager {
public:
    Keyboard *GetKeyboard(unsigned int index);
};

class App {
public:
    static App *GetInstance();
    InputManager *GetInputMgr();
};

}

extern bool keyRelease;
int transfer_POWER_A_toGLF(int keyCode);

bool onKeyUp_POWER_A(int keyCode)
{
    int button = transfer_POWER_A_toGLF(keyCode);
    if (button == -1)
        return false;

    keyRelease = true;
    glf::App::GetInstance()->GetInputMgr()->GetKeyboard(0)->RaiseButtonEvent(button, false);
    return true;
}
