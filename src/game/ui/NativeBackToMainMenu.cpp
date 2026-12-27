namespace gameswf {
class FunctionCall;
}

class Application {
public:
    static Application *s_application;
    void cleanAllReleasedGamePadBtns();
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    unsigned char unknown_00[8]; // size inferred from the caller's frame
};

class SpawnMgr {
public:
    static SpawnMgr *Get();
    void EnableSpawns(bool enabled);

    unsigned char unknown_00[0xe121];
    bool unknown_e121;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xf8];
    bool unknown_f8;
};

void NativeBackToMainMenu(const gameswf::FunctionCall &)
{
    Application::s_application->cleanAllReleasedGamePadBtns();
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
    SpawnMgr::Get()->unknown_e121 = true;
    SpawnMgr::Get()->EnableSpawns(true);
    MenuMgr::getInstance()->unknown_f8 = false;
}
