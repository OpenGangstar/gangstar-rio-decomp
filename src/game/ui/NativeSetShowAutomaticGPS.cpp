namespace gameswf {
struct FunctionCall;
}

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xcb];
    bool showAutomaticGPS;
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void showMissionGPS(bool automatic);
    void hideMissionGPS(bool automatic);
};

// Toggles the option, applies it to the current mission and saves it.
void NativeSetShowAutomaticGPS(const gameswf::FunctionCall &)
{
    Preferences preferences;
    MenuMgr *menus = MenuMgr::getInstance();
    menus->showAutomaticGPS = !menus->showAutomaticGPS;
    if (menus->showAutomaticGPS)
        GPSManager::getInstance()->showMissionGPS(true);
    else
        GPSManager::getInstance()->hideMissionGPS(true);
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}
