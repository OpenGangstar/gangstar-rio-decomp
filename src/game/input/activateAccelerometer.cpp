namespace glf {
class InputManager {
public:
    void EnableAccelerometer(bool enabled, float interval);
};

class App {
public:
    InputManager *GetInputMgr();
};
}

class Application : public glf::App {
public:
    static Application *s_application;
};

void activateAccelerometer(bool enabled)
{
    Application::s_application->GetInputMgr()->EnableAccelerometer(enabled, 1.0f / 30.0f);
}
