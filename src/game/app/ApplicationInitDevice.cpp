// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// FLAGS: --param inline-unit-growth=0 --param large-unit-insns=5574
//
// Application::Init for the device. Member names are inferred from use; unknown_ members are named after their offset.
//
// The two limits in the flags are fitted stand-ins for the size of the original file (5567 to 5581 match). Retail expands
// _M_dispose() for the releases 3, 4 and 6 of the eleven temporary strings of the event and calls it for the others. All eleven
// calls have the same priority in GCC's queue, so their order follows from the other functions of the file. Four functions of
// the class and the instance of std::string::assign() are here for that reason; each has its comment. This choice matches, but
// it is fitted and no evidence for the contents of the original file.

// assign(const string &) with its body, for the instance below.
#define APPLICATION_INLINE_STRING_RELEASE
#define APPLICATION_STRING_ASSIGN
#include "ApplicationTracking.h"

// Stand-in for the other functions of the original file that release strings: its one call of _M_dispose() stays in GCC's queue.
// The text of the function follows the library. The copy that this file emits is not the library's, and nothing calls it.
template std::string &std::string::assign(const std::string &);

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" char *strstr(const char *text, const char *part);
extern "C" int puts(const char *text);
extern "C" double floor(double value);
extern "C" int printf(const char *format, ...);

void *CustomAlloc(size_t size, const char *file, int line, int kind);

inline void *operator new(size_t size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

template <class T> class GameAllocator {};

namespace std {
template <class T>
class vector<T, GameAllocator<T> > {
public:
    unsigned int size() const;
    T &back() { return m_finish[-1]; }

private:
    T *m_start;
    T *m_finish;
    T *m_endOfStorage;
};
}

namespace glitch {

int atomicAdd(int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    void grab() const { atomicAdd(&m_references, 1); }

private:
    mutable int m_references;
};

void intrusive_ptr_release(const IReferenceCounted *object);
inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }

enum E_LOG_LEVEL { ELL_WARNING = 2 };

namespace os {
class Printer {
public:
    static void setLogLevel(E_LOG_LEVEL level);
};
}

namespace task {
class CCpuTaskHandler {
public:
    static void init(int threads, int stackSize);
};
}

namespace core {

template <class T>
struct vector3d {
    vector3d(T x_, T y_, T z_) : X(x_), Y(y_), Z(z_) {}

    T X;
    T Y;
    T Z;
};

template <class T>
class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    CMatrix4 &makeIdentity();
    T &operator[](int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }
    void setTranslation(const vector3d<T> &translation)
    {
        M[12] = translation.X;
        M[13] = translation.Y;
        M[14] = translation.Z;
        definitelyIdentityMatrix = false;
    }

    T M[16];
    bool definitelyIdentityMatrix;
};

}

namespace video {

enum E_VIDEO_DRIVER_FEATURE { EVDF_2 = 2 };

class CGlobalMaterialParameterManager;

namespace detail {
namespace globalmaterialparametermanager {
class SEmptyBase;
}

template <class Manager, class Base>
class IMaterialParameters {
public:
    bool setParameter(unsigned short id, unsigned int index, const core::CMatrix4<float> &value);
};
}

typedef detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                    detail::globalmaterialparametermanager::SEmptyBase> GlobalParameters;

class SColor {
public:
    SColor(unsigned char red, unsigned char green, unsigned char blue, unsigned char alpha)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r;
            unsigned char g;
            unsigned char b;
            unsigned char a;
        };
        unsigned int color;
    };
};

class IVideoDriver : public IReferenceCounted {
public:
    virtual void unknown_v008();
    virtual bool beginScene();
    virtual void endScene();
    virtual void unknown_v014(); virtual void unknown_v018(); virtual void unknown_v01c();
    virtual void unknown_v020(); virtual void unknown_v024(); virtual void unknown_v028();
    virtual void unknown_v02c(); virtual void unknown_v030(); virtual void unknown_v034();
    virtual void unknown_v038(); virtual void unknown_v03c(); virtual void unknown_v040();
    virtual void unknown_v044(); virtual void unknown_v048(); virtual void unknown_v04c();
    virtual void unknown_v050(); virtual void unknown_v054(); virtual void unknown_v058();
    virtual void unknown_v05c(); virtual void unknown_v060(); virtual void unknown_v064();
    virtual void unknown_v068(); virtual void unknown_v06c(); virtual void unknown_v070();
    virtual void unknown_v074(); virtual void unknown_v078(); virtual void unknown_v07c();
    virtual void unknown_v080();
    virtual void setOption(int option, bool enabled);
    virtual void unknown_v088();
    virtual void clearBuffers(int buffers);
    virtual void unknown_v090(); virtual void unknown_v094(); virtual void unknown_v098();
    virtual void unknown_v09c(); virtual void unknown_v0a0(); virtual void unknown_v0a4();
    virtual void unknown_v0a8(); virtual void unknown_v0ac(); virtual void unknown_v0b0();
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual unsigned int setClearColor(SColor color);

    void disableFeature(E_VIDEO_DRIVER_FEATURE feature);

    unsigned char unknown_008[200];
    GlobalParameters *m_globalParameters;
    unsigned char unknown_0d4[80];
    unsigned short m_colorMatrixParameter;
};

}

class ITimer {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual unsigned int getTime();
};

class IDevice : public IReferenceCounted {
public:
    bool run();
    video::IVideoDriver *getVideoDriver() const { return m_videoDriver; }
    ITimer *getTimer() const { return m_timer; }

private:
    video::IVideoDriver *m_videoDriver;
    unsigned char unknown_0c[16];
    ITimer *m_timer;
};

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glf {

template <class T>
struct Point {
    T x;
    T y;
};

struct CoreEvent {
    int type;
};

// The enumerator names follow the messages that the function prints.
struct DisplayEvent : public CoreEvent {
    enum State { CONNECTING, CONNECTED, DISCONNECTING, DISCONNECTED, STATE_4 };

    Point<unsigned short> resolutions[16];
    unsigned char selectedResolution;
    unsigned char display;
    unsigned char resolutionCount;
    unsigned char state;
};

enum Orientation { ORIENTATION_UNKNOWN = 0 };

class App {
public:
    virtual ~App();

    Orientation GetOrientation() const;
    bool Prepare(int window);
    void Present(int window);
    int GetDisplayStatus(int display);
    void ConnectDisplay(int display);

private:
    unsigned char unknown_00004[96916];
};

template <class T>
class Singleton {
public:
    static T *GetInstance();
};

}

namespace vox {

class CustomFileSystemInterface {
public:
    CustomFileSystemInterface();

private:
    unsigned char unknown_00[32];
};

class VoxEngine {
public:
    virtual void unknown_v000(); virtual void unknown_v004();
    virtual void unknown_v008();

    static VoxEngine &GetVoxEngine();
};

}

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();

private:
    bool m_isOpen;
};

class ResStream : public Stream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_08[1048];
};

class DataStream : public Stream {
public:
    enum endian { LITTLE, BIG };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}

private:
    Stream *m_stream;
    int unknown_0c;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void LoadValueFromFile(const char *name, int &first, int &second);

private:
    int unknown_00[2];
};

class CControlManager {
public:
    CControlManager();
    void exitSniping(bool transition, bool unknown);

private:
    unsigned char unknown_00[48];
};

enum Language { LANGUAGE_0 };

class StringManager {
public:
    StringManager();
    static Language Str2Lang(const char *name);

private:
    unsigned char unknown_00[32];
};

class ShopItemManager {
public:
    ShopItemManager();

private:
    unsigned char unknown_00[128];
};

class ShopManager {
public:
    ShopManager();

private:
    unsigned char unknown_00[20];
};

class InGameAppStore {
public:
    InGameAppStore();

private:
    unsigned char unknown_00[28];
};

class GameDataFilesMgr {
public:
    bool init();
};

struct Rtti {
    const char *name; // Role inferred.
    const Rtti *base;
};

class StateMachine;

class StateBase {
public:
    virtual ~StateBase();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *);
    virtual void dtor(const StateMachine *);
    virtual void pause(const StateMachine *);
    virtual void resume(const StateMachine *);
};

class GS3DStuff : public StateBase {
public:
    static bool isInGame();
    static const Rtti sRtti;
};
class GSMain : public StateBase {
public:
    void playMainMenuMusic();
    static const Rtti sRtti;
};
class GSInGameMenu : public StateBase {
public:
    void playIgmMusic();
    static const Rtti sRtti;
};
class GSMoviePlayer : public StateBase { public: static const Rtti sRtti; };
class GSDisclaimer : public StateBase { public: static const Rtti sRtti; };
class GSFailure : public StateBase { public: static const Rtti sRtti; };
class GSBlockingTutorial : public StateBase { public: static const Rtti sRtti; };
class GSSideMissionMenu : public StateBase { public: static const Rtti sRtti; };
class GSMissionIntro : public StateBase { public: static const Rtti sRtti; };
class GSBustedMenu : public StateBase { public: static const Rtti sRtti; };

class GSSpaceCheckAtStartup : public StateBase {
public:
    GSSpaceCheckAtStartup();

private:
    unsigned char unknown_04[20];
};

namespace glf {
template <class To, class From>
inline To *DynamicCast(From *object)
{
    if (!object)
        return 0;
    for (const Rtti *type = object->GetRtti(); type; type = type->base) {
        if (type == &To::sRtti)
            return static_cast<To *>(object);
    }
    return 0;
}
template <> GSMain *DynamicCast<GSMain, StateBase>(StateBase *object);
template <> GSInGameMenu *DynamicCast<GSInGameMenu, StateBase>(StateBase *object);
}

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
    template <class T>
    void switchState()
    {
        _switchState(new ("../../sources_spec/StateMachine/StateMachine.h", 89) T);
    }
    void wakeupCurrentState();
    template <class State> State *getStateT();
    template <class State> bool isState() { return glf::DynamicCast<State>(currentState()) != 0; }

    static bool s_isInClothesShop;
    static bool s_isInWeaponShopMenu;
    static bool s_isInCarRentalMenu;

private:
    void _switchState(StateBase *state);
    StateBase *currentState() { return m_states.size() ? m_states.back() : 0; }

    int unknown_00[4];
    std::vector<StateBase *, GameAllocator<StateBase *> > m_states;
};
template <> bool StateMachine::isState<GS3DStuff>();

class Script {
public:
    enum eType {
        TYPE_0
    };

    void runNow();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
    bool isInBdaeCinematic() const;
    void pause();
    void resume();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class SoundManager {
public:
    static SoundManager *getInstance();
    static void signalBackFromInterrupt();
    void pauseAllSounds();
    void resumeAllSounds();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    void *unknown_04;
};

class Tracking {
public:
    static Tracking *getInstance();
    void loadAndApply();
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
    virtual void unknown_v138(); virtual void unknown_v13c(); virtual void unknown_v140();
    virtual void unknown_v144(); virtual void unknown_v148(); virtual void unknown_v14c();
    virtual void unknown_v150(); virtual void unknown_v154(); virtual void unknown_v158();
    virtual void unknown_v15c(); virtual void unknown_v160(); virtual void unknown_v164();
    virtual void unknown_v168(); virtual void unknown_v16c(); virtual void unknown_v170();
    virtual void unknown_v174(); virtual void unknown_v178(); virtual void unknown_v17c();
    virtual void unknown_v180();
    virtual bool isSniping();

    static Player *s_player;
};

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);

class IUpdatable;
class IDrawable {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c();
    virtual int getDrawingLayer();

    static bool comp(IDrawable *first, IDrawable *second)
    {
        return first->getDrawingLayer() < second->getDrawingLayer();
    }
};

// Declarations for the parts of the retail std::list used here. The node functions
// are file-local in retail.
struct ListNodeBase {
    static void swap(ListNodeBase &first, ListNodeBase &second);
    void transfer(ListNodeBase *first, ListNodeBase *last);
    void hook(ListNodeBase *position);

    ListNodeBase *next;
    ListNodeBase *previous;
};

struct ListGameAllocator {
    static void *allocate(size_t size) { return CustomAlloc(size); }
    static void deallocate(void *memory) { CustomFree(memory, 0); }
};

template <class T, class Allocator>
class ListBase {
public:
    struct Node : public ListNodeBase {
        Node(const T &object) : value(object) {}

        T value;
    };

    ListBase()
    {
        m_node.next = &m_node;
        m_node.previous = &m_node;
    }
    ~ListBase() { clear(); }

    void clear()
    {
        Node *node = static_cast<Node *>(m_node.next);
        while (node != &m_node) {
            Node *current = node;
            node = static_cast<Node *>(node->next);
            Allocator::deallocate(current);
        }
    }

    ListNodeBase m_node;
};

template <class T, class Allocator>
class List : public ListBase<T, Allocator> {
    typedef ListBase<T, Allocator> Base;
    typedef typename Base::Node Node;
    using Base::m_node;

public:
    class iterator {
    public:
        iterator() {}
        iterator(ListNodeBase *position) : node(position) {}
        T &operator*() const { return static_cast<Node *>(node)->value; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator==(const iterator &other) const { return node == other.node; }
        bool operator!=(const iterator &other) const { return node != other.node; }

        ListNodeBase *node;
    };

    iterator begin() { return m_node.next; }
    iterator end() { return &m_node; }
    bool empty() const { return m_node.next == &m_node; }

    void insert(iterator position, const T &value) { createNode(value)->hook(position.node); }
    void push_back(const T &value) { insert(end(), value); }

    void swap(List &other) { ListNodeBase::swap(m_node, other.m_node); }

    void splice(iterator position, List &, iterator element)
    {
        iterator next = element;
        ++next;
        if (position == element || position == next)
            return;
        transfer(position, element, next);
    }

    template <class Compare>
    void merge(List &other, Compare compare)
    {
        if (this != &other) {
            iterator first1 = begin();
            iterator last1 = end();
            iterator first2 = other.begin();
            iterator last2 = other.end();
            while (first1 != last1 && first2 != last2) {
                if (compare(*first2, *first1)) {
                    iterator next = first2;
                    transfer(first1, first2, ++next);
                    first2 = next;
                } else {
                    ++first1;
                }
            }
            if (first2 != last2)
                transfer(last1, first2, last2);
        }
    }

    template <class Compare>
    void sort(Compare compare)
    {
        if (m_node.next != &m_node && m_node.next->next != &m_node) {
            List carry;
            List bins[64];
            List *fill = &bins[0];
            List *counter;
            do {
                carry.splice(carry.begin(), *this, begin());
                for (counter = &bins[0]; counter != fill && !counter->empty(); ++counter) {
                    counter->merge(carry, compare);
                    carry.swap(*counter);
                }
                carry.swap(*counter);
                if (counter == fill)
                    ++fill;
            } while (!empty());
            for (counter = &bins[1]; counter != fill; ++counter)
                counter->merge(*(counter - 1), compare);
            swap(*(fill - 1));
        }
    }

private:
    Node *createNode(const T &value)
    {
        Node *node = static_cast<Node *>(Allocator::allocate(sizeof(Node)));
        ::new (static_cast<void *>(&node->value)) T(value);
        return node;
    }

    void transfer(iterator position, iterator first, iterator last)
    {
        position.node->transfer(first.node, last.node);
    }
};

class ASprite {
public:
    static glitch::core::CMatrix4<float> s_global_transform;
};

struct DeviceInfo {
    std::string model;
    std::string unknown_04;
    std::string unknown_08;
    std::string languages;
    std::string firmware;
};

DeviceInfo RetrieveDeviceInfo();
int AndroidIsPowerAConnected();
void androidGetVersion(char *version);
const char *AndroidGetDeviceModel();
glitch::video::IVideoDriver *GetVideoDriver();

// Fitted: volatile, because only that gives retail's copy, one value after the other through s15.
extern volatile float g_ColorMatrix[16];
extern int i_HScreen;
extern unsigned int g_trakingRespectLevel;
extern unsigned int timeStartGame;
extern const char *gOverrideLang;
extern Language gLang;
extern int g_frameLimiter;
extern bool gIsIPad3;
extern float gIPad3Scale;
extern double g_trackingAirplayStartTime;
extern bool gFirstFrame;
extern bool gIsSuspended;
extern bool g_AllowDualScreen;
extern bool g_wasInterrupted;
extern bool g_resumeFromPushNotification;
extern bool g_popUpPromoLink;
extern int g_sessionCounter;
extern double g_lastSessionTime;
extern double g_sessionStartTime;
extern unsigned int g_trakingCash;

// The copy of AddEvent that retail keeps at 0x41a524 for event 20977 with the value 20979. It has no
// name in retail, so this one is inferred.
void addAirplayEndEvent(glot::TrackingManager *manager, double seconds, unsigned int respectLevel);

class Application : public glf::App {
public:
    void Init(const boost::intrusive_ptr<glitch::IDevice> &device);
    void setPowerAConnected(int connected);
    void SetupFolders(const boost::intrusive_ptr<glitch::IDevice> &device);
    int LoadProfile(const char *name);
    void GetScreenDimensions(int &width, int &height) const;
    char *loadXML(const char *name, int &size);
    void PostPostInit(const boost::intrusive_ptr<glitch::IDevice> &device);
    void SetGameOrientation(int orientation);
    void suspendGame();
    bool OnEventDisplay(const glf::DisplayEvent &event);
    bool IsResolutionSupported(const glf::Point<unsigned short> &resolution);
    void RegisterForDrawingOnHUD(IDrawable *drawable);
    void RegisterForUpdate(IUpdatable *updatable);
    void UnRegisterForUpdate(IUpdatable *updatable);
    void RegisterForDrawingInScene(IDrawable *drawable);
    void UnRegisterForDrawingInScene(IDrawable *drawable);
    void resumeGame();
    static unsigned int getTime();

    static Application *s_application;
    static int g_sleepTimer;
    static bool s_inInterrupt;

private:
    bool m_dataFilesReady;
    unsigned char unknown_17a99[3];
    List<IUpdatable *, ListGameAllocator> m_updatables;
    List<IDrawable *, ListGameAllocator> m_sceneDrawables;
    List<IDrawable *, ListGameAllocator> m_hudDrawables;
    unsigned char unknown_17ab4[8];
    boost::intrusive_ptr<glitch::IDevice> m_device;
    unsigned char unknown_17ac0[36];
    StateMachine *m_stateMachine;
    StringManager *m_stringManager;
    ShopItemManager *m_shopItemManager;
    ShopManager *m_shopManager;
    CControlManager *m_controlManager;
    unsigned char unknown_17af8[4];
    InGameAppStore *m_appStore;
    unsigned char unknown_17b00[8];
    int m_lastTime;
    unsigned char unknown_17b0c[10];
    bool m_displayConnected;
    unsigned char unknown_17b17[17];
    boost::intrusive_ptr<glitch::IReferenceCounted> m_secondScreen;
    int m_secondScreenWidth;
    int m_secondScreenHeight;
    unsigned char unknown_17b34[12];
    int unknown_17b40;
    int unknown_17b44;
};

#define APPLICATION_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Core/Application.cpp"

// Reports the start of the game with the description of the device.
template <class T0, class T1, class T2, class T3, class T4>
inline void addEvent(glot::TrackingManager *manager, int event, T0 a0, T1 a1, T2 a2, T3 a3, T4 a4)
{
    manager->AddEvent(event, glot::eventPriorityNormal, a0, a1, a2, a3, a4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        0, 0, 0);
}


void Application::Init(const boost::intrusive_ptr<glitch::IDevice> &device)
{
    setPowerAConnected(AndroidIsPowerAConnected());
    m_device = device;
    m_device->run();
    SetupFolders(device);

    glitch::core::CMatrix4<float> colorMatrix;
    // Fitted: a switch in place of an if. With an if GCC makes 68 bytes more.
    switch (LoadProfile("cc.conf")) {
    case 0:
        break;
    default: {
        colorMatrix[12] = g_ColorMatrix[12];
        colorMatrix[0] = g_ColorMatrix[0];
        colorMatrix[1] = g_ColorMatrix[1];
        colorMatrix[2] = g_ColorMatrix[2];
        colorMatrix[3] = g_ColorMatrix[3];
        colorMatrix[5] = g_ColorMatrix[5];
        colorMatrix[6] = g_ColorMatrix[6];
        colorMatrix[7] = g_ColorMatrix[7];
        colorMatrix[4] = g_ColorMatrix[4];
        colorMatrix[9] = g_ColorMatrix[9];
        colorMatrix[10] = g_ColorMatrix[10];
        colorMatrix[11] = g_ColorMatrix[11];
        colorMatrix[8] = g_ColorMatrix[8];
        colorMatrix[13] = g_ColorMatrix[13];
        colorMatrix[14] = g_ColorMatrix[14];
        colorMatrix[15] = g_ColorMatrix[15];
        glitch::video::IVideoDriver *driver = m_device.get()->getVideoDriver();
        driver->m_globalParameters->setParameter(driver->m_colorMatrixParameter, 0, colorMatrix);
    }
    }

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->disableFeature(glitch::video::EVDF_2);
    driver->setOption(1, true);

    int width;
    int height;
    GetScreenDimensions(width, height);
    i_HScreen = height < width ? height : width;

    ResStream versionFile("version.txt", 1);
    DataStream versionStream(versionFile, DataStream::LITTLE);
    char version[32];
    androidGetVersion(version);
    int eventsSize = 0;
    char *events = loadXML("eventParameters.xml", eventsSize);
    new glot::TrackingManager(version, 27118, glot::trackingServerConfig1, events, eventsSize);

    DeviceInfo deviceInfo = RetrieveDeviceInfo();
    addEvent(glot::TrackingManager::GetInstance(), 48435, deviceInfo.model, deviceInfo.firmware, 56563,
        deviceInfo.languages, g_trakingRespectLevel);

    SaveGame save;
    int firstValue;
    int secondValue;
    save.LoadValueFromFile(SaveGame::GetDefaultFilename(), firstValue, secondValue);
    timeStartGame = m_device.get()->getTimer()->getTime();
    if (firstValue == 0)
        firstValue = 25000;
    if (secondValue == -1)
        secondValue = 0;

    m_controlManager = new (APPLICATION_SOURCE, 1687) CControlManager;
    m_stateMachine = StateMachine::getInstance();
    m_stringManager = new (APPLICATION_SOURCE, 1689) StringManager;
    m_shopItemManager = new (APPLICATION_SOURCE, 1690) ShopItemManager;
    m_shopManager = new (APPLICATION_SOURCE, 1691) ShopManager;
    m_device.get()->getTimer()->getTime();
    if (gOverrideLang)
        gLang = StringManager::Str2Lang(gOverrideLang);
    m_appStore = new (APPLICATION_SOURCE, 1698) InGameAppStore;
    new (APPLICATION_SOURCE, 1700) vox::CustomFileSystemInterface;
    vox::VoxEngine::GetVoxEngine().unknown_v008();
    m_dataFilesReady = glf::Singleton<GameDataFilesMgr>::GetInstance()->init();
    PostPostInit(device);
    glitch::os::Printer::setLogLevel(glitch::ELL_WARNING);

    glitch::core::CMatrix4<float> transform;
    transform.setTranslation(glitch::core::vector3d<float>(-0.375f, -0.375f, 0.0f));
    ASprite::s_global_transform = transform;
    glitch::task::CCpuTaskHandler::init(1, 0xc000);
    if (strstr(AndroidGetDeviceModel(), "gt-p5210") || strstr(AndroidGetDeviceModel(), "redhookbay")
        || strstr(AndroidGetDeviceModel(), "gt-p5200"))
        g_frameLimiter = 20;
    SetGameOrientation(s_application->GetOrientation());
    m_stateMachine->switchState<GSSpaceCheckAtStartup>();
}

// Matches in Application.cpp and emits no code here; it is a stand-in, see the head of this file.
inline __attribute__((gnu_inline, used)) void Application::RegisterForDrawingOnHUD(IDrawable *drawable)
{
    if (drawable) {
        m_hudDrawables.push_back(drawable);
        m_hudDrawables.sort(&IDrawable::comp);
    }
}


// Pauses scripts and sounds, blanks the screen and reports the interruption.
// Matches in ApplicationSuspendGame.cpp and emits no code here; it is a stand-in, see the head of this file.
inline __attribute__((gnu_inline, used)) void Application::suspendGame()
{
    if (gFirstFrame)
        return;
    ScriptManager::getInstance()->isInCinematic();
    ScriptManager::getInstance()->isInBdaeCinematic();
    if (ScriptManager::getInstance()->isInCinematic() || ScriptManager::getInstance()->isInBdaeCinematic())
        ScriptManager::getInstance()->pause();
    SoundManager::getInstance()->pauseAllSounds();
    if (Player::s_player && Player::s_player->isSniping())
        s_application->m_controlManager->exitSniping(true, false);
    g_sleepTimer = 0;
    gIsSuspended = true;
    s_inInterrupt = true;
    if (m_secondScreen.get()) {
        glitch::video::IVideoDriver *const driver = m_device.get()->getVideoDriver();
        Prepare(1);
        glitch::video::SColor color(0, 0, 0, 0);
        driver->setClearColor(color);
        driver->beginScene();
        driver->clearBuffers(7);
        driver->endScene();
        Present(1);
    }
    g_AllowDualScreen = false;
    glot::TrackingManager::GetInstance()->AddEvent(9172, glot::eventPriorityNormal, g_trakingRespectLevel,
        0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
}

// Restores scripts, music and menus after an interruption and reports the new session.
// Matches in ApplicationResumeGame.cpp and emits no code here; it is a stand-in, see the head of this file.
inline __attribute__((gnu_inline, used)) void Application::resumeGame()
{
    if (!s_inInterrupt || gFirstFrame)
        return;
    SoundManager::signalBackFromInterrupt();
    if (StateMachine::getInstance()->isState<GS3DStuff>())
        glf::DynamicCast<GS3DStuff>(StateMachine::getInstance()->getState())->resume(0);
    m_lastTime = m_device.get()->getTimer()->getTime() - 1;
    s_inInterrupt = false;
    g_wasInterrupted = true;
    g_sleepTimer = 0;
    gIsSuspended = false;

    const bool inCinematic = ScriptManager::getInstance()->isInCinematic() || ScriptManager::getInstance()->isInBdaeCinematic();
    if (inCinematic) {
        ScriptManager::getInstance()->isInCinematic();
        ScriptManager::getInstance()->isInBdaeCinematic();
        ScriptManager::getInstance()->resume();
    }

    if (!StateMachine::getInstance()->isState<GSMoviePlayer>()) {
        if (glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState())) {
            glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState())->playMainMenuMusic();
        } else if (!glf::DynamicCast<GSDisclaimer>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSFailure>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSBlockingTutorial>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSSideMissionMenu>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSMissionIntro>(StateMachine::getInstance()->getState())
            && !glf::DynamicCast<GSBustedMenu>(StateMachine::getInstance()->getState())) {
            void *const menu = MenuMgr::getInstance()->unknown_04;
            if (menu && !inCinematic) {
                if (!glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState())) {
                    const bool inGame = GS3DStuff::isInGame();
                    if (!StateMachine::s_isInClothesShop && !StateMachine::s_isInWeaponShopMenu && !StateMachine::s_isInCarRentalMenu && inGame)
                        ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TYPE_0)->runNow();
                    else
                        StateMachine::getInstance()->wakeupCurrentState();
                }
            }
            if (inCinematic)
                SoundManager::getInstance()->resumeAllSounds();
        }
    }
    if (StateMachine::getInstance()->isState<GSInGameMenu>())
        StateMachine::getInstance()->getStateT<GSInGameMenu>()->playIgmMusic();

    g_AllowDualScreen = true;
    const int displayStatus = GetDisplayStatus(1);
    if (displayStatus == 0) {
        puts("DISPLAY UNAVAILABLE ON RESUME");
        m_displayConnected = false;
    } else if (displayStatus == 2) {
        puts("DISPLAY CONNECTED ON RESUME");
        ConnectDisplay(1);
    }

    Tracking::getInstance()->loadAndApply();
    const unsigned int now = getTime();
    double minutesAway = 0;
    if (++g_sessionCounter != 1 && now > g_lastSessionTime)
        minutesAway = floor((now - g_lastSessionTime) / 60000.0 + 0.5);
    if (g_resumeFromPushNotification) {
        int source = 20876;
        if (g_popUpPromoLink)
            source = 9195;
        glot::TrackingManager::GetInstance()->AddEvent(20972, glot::eventPriorityHigh, source,
            floor((getTime() - g_sessionStartTime) / 1000.0 + 0.5), minutesAway, g_trakingCash, g_trakingRespectLevel,
            g_sessionCounter, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
        g_resumeFromPushNotification = false;
    } else {
        glot::TrackingManager *const tracking = glot::TrackingManager::GetInstance();
        tracking->AddEvent(9173, glot::eventPriorityNormal,
            floor((getTime() - g_sessionStartTime) / 1000.0 + 0.5), g_trakingCash, g_trakingRespectLevel, minutesAway,
            g_sessionCounter, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    }
}

// Chooses a resolution for a second screen, and reports how long the screen was in use.
// Matches in ApplicationDisplayEvent.cpp and emits no code here; it is a stand-in, see the head of this file.
inline __attribute__((gnu_inline, used)) bool Application::OnEventDisplay(const glf::DisplayEvent &event)
{
    switch (event.state) {
    case glf::DisplayEvent::CONNECTED:
        printf("CONNECTED\n");
        if (event.display == 1) {
            float scale = 1.0f;
            if (gIsIPad3)
                scale = gIPad3Scale;
            m_secondScreenWidth = event.resolutions[event.selectedResolution].x * scale;
            m_secondScreenHeight = event.resolutions[event.selectedResolution].y * scale;
            unknown_17b40 = m_secondScreenWidth * 0.025f;
            unknown_17b44 = m_secondScreenHeight * 0.025f;
            m_displayConnected = true;
            g_trackingAirplayStartTime = getTime();
            glot::TrackingManager::GetInstance()->AddEvent(20977, glot::eventPriorityNormal, 20978, 0,
                g_trakingRespectLevel, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
        }
        break;
    case glf::DisplayEvent::DISCONNECTING:
        printf("DISCONNECTING\n");
        if (event.display == 1) {
            m_secondScreenWidth = 0;
            m_secondScreenHeight = 0;
            unknown_17b40 = 0;
            unknown_17b44 = 0;
            m_displayConnected = false;
            addAirplayEndEvent(glot::TrackingManager::GetInstance(),
                (getTime() - g_trackingAirplayStartTime) / 1000.0, g_trakingRespectLevel);
        }
        return true;
    case glf::DisplayEvent::DISCONNECTED:
        printf("\n\n\n\n\n\nDISCONNECTED\n\n\n\n\n\n");
        if (event.display == 1)
            addAirplayEndEvent(glot::TrackingManager::GetInstance(),
                (getTime() - g_trackingAirplayStartTime) / 1000.0, g_trakingRespectLevel);
        break;
    case glf::DisplayEvent::CONNECTING:
        printf("CONNECTING\n");
        if (event.display == 1) {
            int best = -1;
            for (int i = 0; i < event.resolutionCount; ++i) {
                if (IsResolutionSupported(event.resolutions[i])) {
                    if (event.resolutions[i].y == 720) {
                        best = i;
                        break;
                    }
                    if (best == -1 || event.resolutions[i].x > event.resolutions[best].x)
                        best = i;
                }
            }
            if (best != -1) {
                const_cast<glf::DisplayEvent &>(event).selectedResolution = best;
                return true;
            }
        }
        break;
    case glf::DisplayEvent::STATE_4:
        break;
    default:
        return false;
    }
    return true;
}
