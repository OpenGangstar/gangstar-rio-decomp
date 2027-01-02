// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-forward-propagate
// -fno-forward-propagate is fitted, a stand-in for a source form that is not known.
//
// Application::Init, apart from Application.cpp because of its last flag. The flag is empirical:
// with forward propagation GCC keeps the address of the title in one more register than retail.
// Member names are inferred from use; unknown_ members are padding.

extern "C" int strcmp(const char *left, const char *right);
extern "C" char *strcpy(char *destination, const char *source);

namespace glf {

struct CreationSettings {
    unsigned char unknown_00[8];
    int width;
    int height;
    bool unknown_10;
    bool unknown_11;
    bool unknown_12;
    bool unknown_13;
    bool unknown_14;
    unsigned char unknown_15[3];
    int unknown_18;
    unsigned char unknown_1c[4];
    const char *device;
    unsigned char unknown_24[4];
    int unknown_28;
    unsigned char unknown_2c;
    unsigned char unknown_2d;
    unsigned char unknown_2e[14];
    int unknown_3c;
    int unknown_40;
    int unknown_44;
    char title[64];
};

enum GamepadType { GAMEPAD_5 = 5 };

class InputManager {
public:
    void EmulateGamepadWin32(GamepadType type);
};

class App {
public:
    virtual void Init(CreationSettings &settings);

    InputManager *GetInputMgr();
};

}

extern bool isSO_01D;
extern bool XPERIAisSTU;
extern const char *str_Main_;
extern const char *str_IGM_;
extern int gInitialScreenWidth;
extern int gInitialScreenHeight;

void Devices_Detect();
const char *AndroidGetDeviceModel();

class Application : public glf::App {
public:
    virtual void Init(glf::CreationSettings &settings);
};

void Application::Init(glf::CreationSettings &settings)
{
    Devices_Detect();
    if (strcmp(AndroidGetDeviceModel(), "SO-01D") == 0)
        isSO_01D = true;
    if (!XPERIAisSTU) {
        str_Main_ = "./main_Xplay.abc";
        str_IGM_ = "./igm_Xplay.abc";
    } else {
        str_Main_ = "./main_Xplay.abc";
        str_IGM_ = "./igm_Xplay.abc";
    }
    strcpy(settings.title, "gangstar 3");
    settings.unknown_44 = 3;
    settings.unknown_28 = 8;
    settings.unknown_18 = 4;
    settings.unknown_10 = true;
    settings.unknown_2c = 16;
    settings.unknown_2d = 16;
    settings.unknown_14 = false;
    settings.unknown_13 = false;
    settings.unknown_11 = false;
    settings.unknown_3c = 1;
    settings.unknown_40 = 1;
    GetInputMgr()->EmulateGamepadWin32(glf::GAMEPAD_5);
    settings.width = gInitialScreenWidth;
    settings.height = gInitialScreenHeight;
    settings.device = "iphone4";
    glf::App::Init(settings);
}
