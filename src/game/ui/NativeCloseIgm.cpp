// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace gameswf {

class ASValue {
public:
    ASValue() : m_type(0), m_flags(0) {}
    ASValue(bool value) : m_type(1), m_flags(0) { m_bool = value; }
    ASValue(const char *value) : m_type(0), m_flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    double toNumber() const;
    const char *toCStr() const;

private:
    unsigned char m_type;
    unsigned char m_flags;
    union {
        bool m_bool;
        double *unknown_04;
    };
    int unknown_08;
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *env;
    int argumentCount;
    int firstArgument;

    ASValue &arg(int index) const { return env->m_stack[firstArgument - index]; }
};

}

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[10];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
};

// File-local in retail.
vox::EmitterHandle PlaySound(SoundManager *manager, const char *name);

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

class Application {
public:
    static Application *s_application;

    void cleanAllReleasedGamePadBtns();
    void SetDrawAll(bool drawAll);
};

class StateBase;

namespace glf {

template <class T>
struct Point {
    T x, y;
};

template <class T, class U>
T *DynamicCast(U *object);

}

class GSInGameMenu {
public:
    void askForClosing();
};

class StateMachine {
public:
    static StateMachine *getInstance();

    int getStateCount() const { return m_statesEnd - m_statesBegin; }
    StateBase *getTopState() const { return getStateCount() != 0 ? m_statesEnd[-1] : 0; }

private:
    unsigned char unknown_00[16];
    StateBase **m_statesBegin;
    StateBase **m_statesEnd;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void EnterShopMenu(bool unknown);

    unsigned char unknown_00[221];
    bool unknown_dd;
    int unknown_e0;
    int unknown_e4;
};

extern glf::Point<int> g_gpsDestination;
extern bool g_openWithIgm;

// Arguments: the x and y of the GPS destination chosen on the map.
void NativeCloseIgm(const gameswf::FunctionCall &call)
{
    Application::s_application->cleanAllReleasedGamePadBtns();
    PlaySound(SoundManager::getInstance(), "menu_unpause");
    g_gpsDestination.x = static_cast<int>(call.arg(0).toNumber());
    g_gpsDestination.y = static_cast<int>(call.arg(1).toNumber());
    g_openWithIgm = false;
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
    Application::s_application->SetDrawAll(true);
    glf::DynamicCast<GSInGameMenu, StateBase>(StateMachine::getInstance()->getTopState())->askForClosing();
    MenuMgr::getInstance()->unknown_dd = true;
    MenuMgr::getInstance()->unknown_e4 = -1;
    MenuMgr::getInstance()->EnterShopMenu(false);
}
