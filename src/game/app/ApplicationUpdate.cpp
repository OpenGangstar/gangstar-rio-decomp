// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::_Update. Member names are inferred from their use and unknown_ members are
// named after their offset.

extern "C" char *strstr(const char *text, const char *part);
extern "C" void glFinish();

// The circular list of the GNU library, as far as this file uses it.
struct ListNodeBase {
    ListNodeBase *next;
    ListNodeBase *previous;
};

template <class T>
class List {
    struct Node : public ListNodeBase {
        T value;
    };

public:
    class iterator {
    public:
        iterator(ListNodeBase *position) : node(position) {}

        T &operator*() const { return static_cast<Node *>(node)->value; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

    private:
        ListNodeBase *node;
    };

    iterator begin() { return iterator(m_node.next); }
    iterator end() { return iterator(&m_node); }

private:
    ListNodeBase m_node;
};

namespace glf {

class App {
public:
    virtual ~App();

private:
    unsigned char unknown_00004[96916];
};

class Console {
public:
    static void Println(const char *format, ...);
};

}

namespace glitch {

namespace os {
class Timer {
public:
    static unsigned int getMicroSeconds();
};
}

namespace video {
class IVideoDriver {
public:
    int getFPS() const;
    unsigned int getPrimitiveCountDrawn(unsigned int mode) const;
    int getDrawCallCount() const;
    int getDrawCall2DCount() const;
};
}

class ITimer {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual int getTime();
};

struct IDevice {
    unsigned char unknown_00[8];
    video::IVideoDriver *videoDriver;
    unsigned char unknown_0c[16];
    ITimer *timer;
};

}

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void Update(double time);
    virtual bool IsActive();
};

class StateMachine {
public:
    virtual ~StateMachine();
    virtual void Update(double time);

    double getTimeStamp() const;
};

class Menu {
public:
    virtual ~Menu();
    virtual void Update(int time);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void Update(int time);

    int unknown_00;
    Menu *unknown_04;
    int unknown_08;
    Menu *unknown_0c;
};

struct Vehicle {
    unsigned char unknown_000[1272];
    float unknown_4f8;
};

class Player {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void unknown_v084(); virtual void unknown_v088(); virtual void unknown_v08c();
    virtual void unknown_v090(); virtual void unknown_v094(); virtual void unknown_v098();
    virtual void unknown_v09c(); virtual void unknown_v0a0(); virtual void unknown_v0a4();
    virtual void unknown_v0a8(); virtual void unknown_v0ac(); virtual void unknown_v0b0();
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual void unknown_v0c0(); virtual void unknown_v0c4(); virtual void unknown_v0c8();
    virtual void unknown_v0cc(); virtual void unknown_v0d0(); virtual void unknown_v0d4();
    virtual void unknown_v0d8(); virtual void unknown_v0dc(); virtual void unknown_v0e0();
    virtual void unknown_v0e4(); virtual void unknown_v0e8(); virtual void unknown_v0ec();
    virtual void unknown_v0f0(); virtual void unknown_v0f4(); virtual void unknown_v0f8();
    virtual void unknown_v0fc(); virtual void unknown_v100(); virtual void unknown_v104();
    virtual void unknown_v108(); virtual void unknown_v10c(); virtual void unknown_v110();
    virtual void unknown_v114(); virtual void unknown_v118(); virtual void unknown_v11c();
    virtual void unknown_v120(); virtual void unknown_v124(); virtual void unknown_v128();
    virtual void unknown_v12c(); virtual void unknown_v130(); virtual void unknown_v134();
    virtual void unknown_v138(); virtual void unknown_v13c();
    virtual Vehicle *getVehicle();

    bool hasStates(unsigned long long states) const { return (m_states & states) == states; }

    static Player *s_player;

private:
    unsigned char unknown_004[2228];
    unsigned long long m_states;
};

class GameObjectManager {
public:
    void Print();

    static GameObjectManager sGom;
};

extern bool isNexus6FW5_1_1;
extern bool isUseKey;
extern bool isKeyEnabled;
extern bool XPERIAisSTU;
extern bool g_printFps;
extern bool g_printMem;
extern bool g_printLists;
extern int gUpdateTime;
extern int i_HScreen;
extern int i_moveHud;

const char *AndroidGetDeviceModel();
void PrintMemStats();

// Unnamed in retail and written by another function of the original file.
// Stand-in for callers elsewhere in the retail file: without used Application::_Update does not match.
static float s_frameTime __attribute__((used));

class Application : public glf::App {
public:
    void _Update(int time);
    void updateDelayedTasks(int elapsed);

private:
    unsigned char unknown_17a98[4];
    List<IUpdatable *> m_updatables;
    unsigned char unknown_17aa4[24];
    glitch::IDevice *m_device;
    unsigned char unknown_17ac0[36];
    StateMachine *m_stateMachine;
};

void Application::_Update(int time)
{
    if (strstr(AndroidGetDeviceModel(), "nexus 6"))
        isNexus6FW5_1_1 = true;

    const unsigned int start = glitch::os::Timer::getMicroSeconds();
    updateDelayedTasks(time);
    if (Player::s_player && Player::s_player->hasStates(0x100) && Player::s_player->hasStates(0x800000))
        Player::s_player->getVehicle()->unknown_4f8 = 0.0f;

    for (List<IUpdatable *>::iterator it = m_updatables.begin(); it != m_updatables.end(); ++it) {
        IUpdatable *updatable = *it;
        if (updatable->IsActive())
            updatable->Update(time);
    }
    MenuMgr::getInstance()->Update(static_cast<int>(m_stateMachine->getTimeStamp()));
    if (MenuMgr::getInstance()->unknown_0c)
        MenuMgr::getInstance()->unknown_0c->Update(static_cast<int>(m_stateMachine->getTimeStamp()));
    if (MenuMgr::getInstance()->unknown_04)
        MenuMgr::getInstance()->unknown_04->Update(static_cast<int>(m_stateMachine->getTimeStamp()));
    m_stateMachine->Update(time);
    isUseKey = true;

    glitch::video::IVideoDriver *driver = m_device->videoDriver;
    static int fpsTime = m_device->timer->getTime();
    int now = m_device->timer->getTime();
    if (now - fpsTime > 2000) {
        fpsTime = now;
        if (g_printFps) {
            const int fps = driver->getFPS();
            const double frameTime = s_frameTime;
            const unsigned int primitives = driver->getPrimitiveCountDrawn(0);
            const int drawCalls = driver->getDrawCallCount();
            const int drawCalls2D = driver->getDrawCall2DCount();
            glf::Console::Println("FPS: %d  dt: %f  tris: %d  draw: %d draw2D: %d allocs: %f", fps, frameTime,
                                  primitives, drawCalls, drawCalls2D);
            glf::Console::Println("\n");
        }
    }

    static int memoryTime = m_device->timer->getTime();
    now = m_device->timer->getTime();
    if (now - memoryTime > 4000) {
        memoryTime = now;
        if (g_printMem)
            PrintMemStats();
        if (g_printLists)
            GameObjectManager::sGom.Print();
    }

    gUpdateTime += glitch::os::Timer::getMicroSeconds() - start;
    if (XPERIAisSTU)
        i_moveHud = i_HScreen * isKeyEnabled;
    if (isNexus6FW5_1_1)
        glFinish();
}
