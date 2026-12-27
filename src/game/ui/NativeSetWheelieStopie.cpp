// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {
struct FunctionCall;
}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xca];
    bool wheelie_stopie_enabled;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

void NativeSetWheelieStopie(const gameswf::FunctionCall &)
{
    Preferences preferences;
    MenuMgr *menu = MenuMgr::getInstance();
    menu->wheelie_stopie_enabled = !menu->wheelie_stopie_enabled;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}
