namespace gameswf {
struct FunctionCall;
}

class CControlManager {
public:
    void exitSniping(bool unknown1, bool unknown2);
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17af4];
    CControlManager *controlManager;
};

void NativeReleaseSniperBackBtn(const gameswf::FunctionCall &)
{
    Application::s_application->controlManager->exitSniping(true, false);
}
