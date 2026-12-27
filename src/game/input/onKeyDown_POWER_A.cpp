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

extern bool keyPressed;
int transfer_POWER_A_toGLF(int key);

bool onKeyDown_POWER_A(int key)
{
    int button = transfer_POWER_A_toGLF(key);
    if (button == -1)
        return false;
    keyPressed = true;
    glf::App::GetInstance()->GetInputMgr()->GetKeyboard(0)->RaiseButtonEvent(button, true);
    return true;
}
