// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

// The structure of the registration, sound thread and shutdown functions follows
// gangstar-mv-decomp src/game/app/Application.cpp, with Rio's layout and callees.
// Member names are inferred from use; unknown_ members are padding.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

typedef unsigned int size_t;
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
inline void *operator new(size_t, void *memory) throw() { return memory; }

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {

template <class T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}

    T X, Y;
};

template <class T>
struct dimension2d {
    T Width, Height;
};

template <class T>
struct rect {
    rect(T x0, T y0, T x1, T y1) : left(x0), top(y0), right(x1), bottom(y1) {}

    T left, top, right, bottom;
};

}

namespace video {

enum E_ORIENTATION { EO_0, EO_1, EO_2, EO_3 };

class ITexture;

struct Viewport {
    int unknown_00[3];
    int x;
    int y;
    int unknown_14[7];
    int width;
    int height;
};

class IVideoDriver {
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
    virtual void releaseUnusedResources();

    unsigned char unknown_04[172];
    Viewport **m_viewports;
};

class CTextureManager {
public:
    void unloadTexturesMarkedAsUnloadable();
};

class IRenderTarget {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void setViewport(const core::rect<int> &viewport);
};

}

class ITimer {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void stop();
    virtual int getTime();
};

class IDevice : public IReferenceCounted {
public:
    bool run();

    unsigned char unknown_04[24];
    ITimer *m_timer;
};

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object = 0) : px(object) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    void reset()
    {
        T *previous = px;
        px = 0;
        if (previous)
            intrusive_ptr_release(previous);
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

// Called rather than inlined in retail.
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();

}

glitch::video::IVideoDriver *GetVideoDriver();
glitch::video::CTextureManager *GetTextureManager();

namespace glf {

enum Orientation { ORIENTATION_1 = 1, ORIENTATION_2 = 2, ORIENTATION_4 = 4, ORIENTATION_8 = 8 };

template <class T>
struct Point {
    Point() {}
    Point(T pointX, T pointY) : x(pointX), y(pointY) {}

    T x, y;
};

struct CoreEvent {
    int type;
    int parameter;
};

class EventReceiver;

class Console {
public:
    static void Println(const char *format, ...);
};

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

class Mutex {
public:
    bool TryLock();
};

struct CreationSettings;
struct PlatformInfo;

struct AppSettings {
    int unknown_00[3];
    float m_scale;
};

class App {
public:
    virtual ~App();
    virtual bool OnEvent(const CoreEvent &event);
    virtual void SetCreationSettings(CreationSettings &settings);
    virtual void SetPlatformInfos(PlatformInfo &info);
    virtual void Init(CreationSettings &settings);
    virtual void Deinit();
    virtual void Run();
    virtual void Destroy();
    virtual void Update();
    virtual bool QueryInfo(const char *name, char *value, unsigned int &size); // return type inferred
    virtual void BeginProfilerEvent(const char *name);
    virtual void EndProfilerEvent();
    virtual Point<short> ConvertPosDeviceToScreen(const Point<float> &position) const;
    virtual bool HandleEvent(CoreEvent event, void *sender);

    static App *GetInstance();
    bool IsOrientationSupported(Orientation orientation) const;
    void SetOrientation(Orientation orientation);
    Orientation GetOrientation() const;
    const AppSettings &GetAppSettings() const;
    void GetWindowSize(int &width, int &height, int window) const;
};

}

extern glf::Mutex gCreateImageMutex;
extern int mWidth;
extern int mHeight;
extern bool g_isHudLoaded;
extern bool gFirstFrame;
extern bool XPERIAisSTU;
extern bool isSlideChange;
extern bool isKeyEnabled;
extern int g_totalSessionTime;
extern glitch::video::IRenderTarget *g_target[2];
extern glitch::core::rect<int> g_colorDestRect;

void DeleteTweakers();
void CloseGame();
bool isAndroidOrientationAvailable();
void SetAndroidOrientation(bool reversed);
void setAndroidAutoOrentationOn();
void setAndroidAutoOrentationOff();

class IUpdatable {
public:
    virtual ~IUpdatable();
};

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

class DelayedTask {
public:
    virtual void execute() = 0;
    ~DelayedTask() {}

    // Runs the task once its time has passed; true when it is finished.
    bool update(int elapsed)
    {
        m_remaining -= elapsed;
        if (m_remaining <= 0) {
            execute();
            return m_remaining <= 0;
        }
        return false;
    }

    int m_remaining;
};

// Declarations for the parts of the retail std::list used here. The node functions
// are file-local in retail.
struct ListNodeBase {
    static void swap(ListNodeBase &first, ListNodeBase &second);
    void transfer(ListNodeBase *first, ListNodeBase *last);
    void hook(ListNodeBase *position);
    void unhook();

    ListNodeBase *next;
    ListNodeBase *previous;
};

struct GameAllocator {
    static void *allocate(size_t size) { return CustomAlloc(size); }
    static void deallocate(void *memory) { CustomFree(memory, 0); }
};

struct StandardAllocator {
    static void *allocate(size_t size) { return ::operator new(size); }
    static void deallocate(void *memory) { ::operator delete(memory); }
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

    iterator erase(iterator position)
    {
        iterator next = position.node->next;
        eraseNode(position);
        return next;
    }

    void remove(const T &value)
    {
        iterator first = begin();
        iterator last = end();
        iterator extra = last;
        while (first != last) {
            iterator next = first;
            ++next;
            if (*first == value) {
                if (&*first != &value)
                    eraseNode(first);
                else
                    extra = first;
            }
            first = next;
        }
        if (extra != last)
            eraseNode(extra);
    }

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

    void eraseNode(iterator position)
    {
        position.node->unhook();
        Allocator::deallocate(static_cast<Node *>(position.node));
    }

    void transfer(iterator position, iterator first, iterator last)
    {
        position.node->transfer(first.node, last.node);
    }
};

struct Rtti {
    const char *m_name;
    const Rtti *m_parent;
};

class StateBase {
public:
    virtual void unknown_v000(); virtual void unknown_v004();
    virtual const Rtti *getRtti() const;

    bool isKindOf(const Rtti &type) const
    {
        for (const Rtti *rtti = getRtti(); rtti; rtti = rtti->m_parent)
            if (rtti == &type)
                return true;
        return false;
    }
};

class GS3DStuff : public StateBase {
public:
    static const Rtti sRtti;

    static bool isInGame();
    static void SetCurrentOrientation(glitch::video::E_ORIENTATION orientation);
    static glitch::video::E_ORIENTATION GetCurrentOrientation();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class T>
    bool isState();

    static bool s_isInMainMenu;

    unsigned char unknown_00[16];
    unsigned int getStateCount() const { return m_statesEnd - m_statesBegin; }

    StateBase **m_statesBegin;
    StateBase **m_statesEnd;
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

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

class Tracking {
public:
    static Tracking *getInstance();
    void sampleAndSave();
};

class TrackingLog {
public:
    static TrackingLog *GetInstance();
    void SaveLog();
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *m_mission;
};

class HudControls {
public:
    unsigned char unknown_00[106];
    bool m_cameraMoved;
};

class CHudManager : public IUpdatable {
public:
    static CHudManager *getInstance();
    void load();

    unsigned char unknown_04[184];
    HudControls *m_controls;
};

class CameraController {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024();
    virtual void move(int x, int y);
};

class CameraManager {
public:
    static CameraManager *getInstance();

    unsigned char unknown_00[28];
    CameraController *m_controller;
};

class SoundManager : public IUpdatable {
public:
    static SoundManager *getInstance();
    void init();
    void stopLowFpsMusic();
};

class Vehicle {
public:
    static void RegisterCarSoundsCallbacks();
};

class StringManager {
public:
    unsigned char unknown_00[28];
    int m_language;
};

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();

private:
    bool m_open;
};

class ResStream : public Stream {
public:
    ResStream(const char *filename, int mode);
    virtual ~ResStream();

private:
    char m_buffer[1024];
    int unknown_408[6];
};

class DataStream : public Stream {
public:
    enum endian { LITTLE, BIG };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    int ReadInt();
    int Read(void *destination, int size);

private:
    Stream *m_stream;
    bool m_swap;
};

class Application : public glf::App {
public:
    enum OrientationSetting { ORIENTATION_SETTING_0, ORIENTATION_SETTING_AUTO, ORIENTATION_SETTING_2 };

    virtual ~Application();

    // Inlined into Update and also emitted out of line in retail.
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) static int getTime() { return s_application->m_device.get()->m_timer->getTime(); }
    static bool isGameLoaded();
    static void setGameLoaded(bool loaded);
    static int GetViewportHeight();
    static int GetViewportWidth();
    void cleanAllPressedGamePadBtns();
    void cleanAllReleasedGamePadBtns();
    void cleanPressedGamePadBtn(int button);
    void cleanReleasedGamePadBtn(int button);
    bool isGamePadBtnPressed(int button);
    void pressGamePadBtn(int button);
    void releaseGamePadBtn(int button);
    bool wasGamePadBtnReleased(int button);
    void showAllGamePadBtnsStatus();
    void powerA_MoveCamera(int x, int y);
    void setPowerAConnected(int connected);
    int getPowerAConnected();
    void setGangster4ButtonEnabled(int enabled);
    bool getGangster4ButtonEnabled();
    virtual bool OnEvent(const glf::CoreEvent &event);
    virtual void Init(glf::CreationSettings &settings);
    virtual void Destroy();
    void Quit();
    void PostInit();
    void PostInit2();
    int IGPGLLIVELanguageSwitch(int unused, bool allowExtended);
    virtual void BeginProfilerEvent(const char *name);
    virtual void EndProfilerEvent();
    virtual void Update();
    void UpdateAfterMovie();
    void RegisterForUpdate(IUpdatable *updatable);
    void UnRegisterForUpdate(IUpdatable *updatable);
    void RegisterForDrawingInScene(IDrawable *drawable);
    void UnRegisterForDrawingInScene(IDrawable *drawable);
    void RegisterForDrawingOnHUD(IDrawable *drawable);
    void UnRegisterForDrawingOnHUD(IDrawable *drawable);
    void RegisterForIrrlichtEvents(glf::EventReceiver *receiver);
    void UnRegisterForIrrlichtEvents(glf::EventReceiver *receiver);
    void GetScreenScaleFactors(float &scaleX, float &scaleY) const;
    void GetScreenDimensions(int &width, int &height) const;
    void getScreenCenter(glitch::core::vector2d<int> &center) const;
    void startSoundThread();
    void stopSoundThread();
    void SetDrawAll(bool drawAll);
    virtual bool HandleEvent(glf::CoreEvent event, void *sender);
    void onAppEnteredBackground();
    void SetGameOrientation(int orientation);
    bool IsResolutionSupported(const glf::Point<unsigned short> &resolution);
    void ReInitRenderTarget(const glitch::core::dimension2d<int> &size);
    void GetSecondScreenSafeArea(int &width, int &height) const;
    bool IsSecondScreenOn() const;
    bool IsRenderingOnSecondScreen() const;
    void HandleLowMemory();
    void OnOrientationChanged(glf::Orientation orientation);
    static bool RunningOnIPad();
    void SetOrientationSetting(OrientationSetting setting);
    OrientationSetting GetOrientationSetting() const;
    virtual glf::Point<short> ConvertPosDeviceToScreen(const glf::Point<float> &position) const;
    glf::Point<short> GS3ConvertPosDeviceToScreen(const glf::Point<float> &position,
                                                 OrientationSetting setting) const;
    bool isLandscapeReversed() const;
    void addDelayedTask(DelayedTask *task);
    void updateDelayedTasks(int elapsed);
    char *loadXML(const char *filename, int &size);

    static Application *s_application;

private:
    enum { BUTTON_COUNT = 256 };

    static bool s_bGameLoaded;
    static OrientationSetting m_orientationSetting;

    unsigned char unknown_00004[96920];
    List<IUpdatable *, GameAllocator> m_updatables;
    List<IDrawable *, GameAllocator> m_sceneDrawables;
    List<IDrawable *, GameAllocator> m_hudDrawables;
    List<glf::EventReceiver *, GameAllocator> m_eventReceivers;
    boost::intrusive_ptr<glitch::IDevice> m_device;
    unsigned char unknown_17abc[40];
    StringManager *m_stringManager;
    unsigned char unknown_17aec[40];
    bool m_drawAll;
    bool m_soundNeedsInit;
    unsigned char unknown_17b16[6];
    int m_deviceOrientation;
    int unknown_17b20;
    boost::intrusive_ptr<glitch::video::ITexture> unknown_17b24;
    boost::intrusive_ptr<glitch::IReferenceCounted> m_secondScreen;
    unsigned char unknown_17b2c[16];
    bool m_renderingOnSecondScreen;
    int m_secondScreenWidth;
    int m_secondScreenHeight;
    bool m_soundThreadRunning;
    bool m_landscapeReversed;
    unsigned char unknown_17b4c[8];
    List<DelayedTask *, StandardAllocator> m_delayedTasks;
    bool m_gangster4ButtonEnabled;
    int m_powerAConnected;
    bool m_pressedButtons[BUTTON_COUNT];
    bool m_releasedButtons[BUTTON_COUNT];
    static bool s_isInLoadingAll;
    static bool s_isIGPFinishedRelease;
    static int s_sensor_mode;
};

bool Application::isGameLoaded()
{
    return s_bGameLoaded;
}

void Application::setGameLoaded(bool loaded)
{
    s_bGameLoaded = loaded;
}

int Application::GetViewportHeight()
{
    glitch::video::Viewport *viewport = *GetVideoDriver()->m_viewports;
    return viewport->y + viewport->height;
}

int Application::GetViewportWidth()
{
    glitch::video::Viewport *viewport = *GetVideoDriver()->m_viewports;
    return viewport->x + viewport->width;
}

void Application::cleanAllReleasedGamePadBtns()
{
    // Retail stores whole words.
    int *flags = reinterpret_cast<int *>(m_releasedButtons);
    for (int i = 0; i < BUTTON_COUNT / 4; ++i)
        flags[i] = 0;
}

void Application::cleanPressedGamePadBtn(int button)
{
    if (button >= 0 && button < BUTTON_COUNT)
        m_pressedButtons[button] = false;
}

void Application::cleanReleasedGamePadBtn(int button)
{
    if (button >= 0 && button < BUTTON_COUNT)
        m_releasedButtons[button] = false;
}

bool Application::isGamePadBtnPressed(int button)
{
    if (button >= 0 && button < BUTTON_COUNT)
        return m_pressedButtons[button];
    return false;
}

void Application::pressGamePadBtn(int button)
{
    if (button >= 0 && button < BUTTON_COUNT)
        m_pressedButtons[button] = true;
}

void Application::releaseGamePadBtn(int button)
{
    if (button >= 0 && button < BUTTON_COUNT)
        m_releasedButtons[button] = true;
}

bool Application::wasGamePadBtnReleased(int button)
{
    if (button >= 0 && button < BUTTON_COUNT && m_releasedButtons[button]) {
        m_pressedButtons[button] = false;
        m_releasedButtons[button] = false;
        return true;
    }
    return false;
}

void Application::showAllGamePadBtnsStatus()
{
    glf::Console::Println("+-----[GamePad Btns Status]------+");
    glf::Console::Println("[%d]Up", m_pressedButtons[19]);
    glf::Console::Println("[%d]Down", m_pressedButtons[20]);
    glf::Console::Println("[%d]Left", m_pressedButtons[21]);
    glf::Console::Println("[%d]Right", m_pressedButtons[22]);
    glf::Console::Println("[%d]button_X", m_pressedButtons[99]);
    glf::Console::Println("[%d]button_Y", m_pressedButtons[100]);
    glf::Console::Println("[%d]button_A", m_pressedButtons[23]);
    glf::Console::Println("[%d]button_B", m_pressedButtons[123]);
    glf::Console::Println("[%d]L Button", m_pressedButtons[102]);
    glf::Console::Println("[%d]R Button", m_pressedButtons[103]);
    glf::Console::Println("[%d]Select", m_pressedButtons[109]);
    glf::Console::Println("[%d]Start", m_pressedButtons[108]);
    glf::Console::Println("+--------------------------------+");
}

void Application::powerA_MoveCamera(int x, int y)
{
    CHudManager::getInstance()->m_controls->m_cameraMoved = true;
    CameraManager::getInstance()->m_controller->move(x, y);
}

void Application::setPowerAConnected(int connected)
{
    m_powerAConnected = connected;
}

int Application::getPowerAConnected()
{
    return m_powerAConnected;
}

void Application::setGangster4ButtonEnabled(int enabled)
{
    m_gangster4ButtonEnabled = enabled != 0;
}

bool Application::getGangster4ButtonEnabled()
{
    return m_gangster4ButtonEnabled;
}

Application::~Application()
{
    for (List<DelayedTask *, StandardAllocator>::iterator it = m_delayedTasks.begin(); it != m_delayedTasks.end();
         ++it)
        delete *it;
    DeleteTweakers();
    m_device.reset();
}

void Application::Destroy()
{
    Quit();
    delete this;
    glf::Console::Println("\n");
}

void Application::Quit()
{
    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
    if (isGameLoaded() && StoryManager::getInstance()->m_mission->getState() != 5 && !StateMachine::s_isInMainMenu) {
        SaveGame save;
        save.SampleAndSave(SaveGame::GetDefaultFilename());
    }
    Tracking::getInstance()->sampleAndSave();
    TrackingLog::GetInstance()->SaveLog();
    m_device.get()->m_timer->stop();
    SaveGame save;
    CloseGame();
}

void Application::PostInit2()
{
    CHudManager::getInstance()->load();
    s_application->RegisterForUpdate(CHudManager::getInstance());
    g_isHudLoaded = true;
}

// Exchanges languages 3 and 4.
int Application::IGPGLLIVELanguageSwitch(int, bool allowExtended)
{
    int language = s_application->m_stringManager->m_language;
    if (language > 7 && !allowExtended)
        language = 0;
    if (language == 4)
        language = 3;
    else if (language == 3)
        language = 4;
    return language;
}

void Application::BeginProfilerEvent(const char *)
{
}

void Application::EndProfilerEvent()
{
}

void Application::Update()
{
    StateMachine *states = StateMachine::getInstance();
    StateBase *state = states->getStateCount() != 0 ? states->m_statesEnd[-1] : 0;
    if (state && state->isKindOf(GS3DStuff::sRtti)) {
        if (GetOrientationSetting() == ORIENTATION_SETTING_AUTO)
            setAndroidAutoOrentationOff();
    } else if (GetOrientationSetting() == ORIENTATION_SETTING_AUTO) {
        setAndroidAutoOrentationOn();
    }
    if (getPowerAConnected()) {
        setPowerAConnected(1);
        XPERIAisSTU = true;
        glf::App::GetInstance();
        isSlideChange = true;
        glf::App::GetInstance();
        isKeyEnabled = true;
    }
    if (gFirstFrame) {
        PostInit();
        gFirstFrame = false;
    }
    int start = getTime();
    UpdateAfterMovie();
    g_totalSessionTime += getTime() - start;
}

void Application::RegisterForUpdate(IUpdatable *updatable)
{
    if (updatable) {
        List<IUpdatable *, GameAllocator>::iterator position = m_updatables.begin();
        List<IUpdatable *, GameAllocator>::iterator end = m_updatables.end();
        while (position != end)
            ++position;
        m_updatables.insert(position, updatable);
    }
}

void Application::UnRegisterForUpdate(IUpdatable *updatable)
{
    if (updatable)
        m_updatables.remove(updatable);
}

void Application::RegisterForDrawingInScene(IDrawable *drawable)
{
    if (drawable)
        m_sceneDrawables.push_back(drawable);
}

void Application::UnRegisterForDrawingInScene(IDrawable *drawable)
{
    if (drawable)
        m_sceneDrawables.remove(drawable);
}

void Application::RegisterForDrawingOnHUD(IDrawable *drawable)
{
    if (drawable) {
        m_hudDrawables.push_back(drawable);
        m_hudDrawables.sort(&IDrawable::comp);
    }
}

void Application::UnRegisterForDrawingOnHUD(IDrawable *drawable)
{
    if (drawable)
        m_hudDrawables.remove(drawable);
}

void Application::RegisterForIrrlichtEvents(glf::EventReceiver *receiver)
{
    if (receiver)
        m_eventReceivers.push_back(receiver);
}

void Application::UnRegisterForIrrlichtEvents(glf::EventReceiver *receiver)
{
    if (receiver)
        m_eventReceivers.remove(receiver);
}

void Application::GetScreenScaleFactors(float &scaleX, float &scaleY) const
{
    int width;
    int height;
    GetScreenDimensions(width, height);
    scaleX = 1.0f;
    scaleY = 1.0f;
}

void Application::GetScreenDimensions(int &width, int &height) const
{
    width = mWidth;
    height = mHeight;
}

void Application::getScreenCenter(glitch::core::vector2d<int> &center) const
{
    int width;
    int height;
    GetScreenDimensions(width, height);
    int x = width >> 1;
    int y = height >> 1;
    center.X = x;
    center.Y = y;
}

void Application::startSoundThread()
{
    if (m_soundNeedsInit) {
        SoundManager::getInstance()->init();
        RegisterForUpdate(SoundManager::getInstance());
        Vehicle::RegisterCarSoundsCallbacks();
        m_soundNeedsInit = false;
    }
    if (!m_soundThreadRunning)
        m_soundThreadRunning = true;
}

void Application::stopSoundThread()
{
    if (m_soundThreadRunning) {
        SoundManager::getInstance()->stopLowFpsMusic();
        m_soundThreadRunning = false;
    }
}

void Application::SetDrawAll(bool drawAll)
{
    m_drawAll = drawAll;
}

// Orientation values are the glf::Orientation flags.
void Application::SetGameOrientation(int orientation)
{
    if (GetOrientationSetting() != ORIENTATION_SETTING_AUTO)
        return;
    if (StateMachine::getInstance()->isState<GS3DStuff>() && GS3DStuff::isInGame() && !RunningOnIPad())
        return;
    if (!IsOrientationSupported(static_cast<glf::Orientation>(orientation))) {
        orientation = 1;
        glf::Console::Println("forced glfOrientation to %d", orientation);
    }
    if (isAndroidOrientationAvailable()) {
        if (!IsOrientationSupported(static_cast<glf::Orientation>(orientation)))
            return;
        glf::Console::Println("CHANGING");
        if (orientation == 1) {
            GS3DStuff::SetCurrentOrientation(glitch::video::EO_0);
            SetAndroidOrientation(false);
            s_application->SetOrientation(static_cast<glf::Orientation>(orientation));
            m_landscapeReversed = false;
        } else if (orientation == 2) {
            GS3DStuff::SetCurrentOrientation(glitch::video::EO_0);
            SetAndroidOrientation(true);
            s_application->SetOrientation(static_cast<glf::Orientation>(orientation));
            m_landscapeReversed = true;
        }
        return;
    }
    switch (orientation) {
    case 1:
        GS3DStuff::SetCurrentOrientation(glitch::video::EO_0);
        s_application->SetOrientation(glf::ORIENTATION_1);
        break;
    case 2:
        GS3DStuff::SetCurrentOrientation(glitch::video::EO_2);
        s_application->SetOrientation(glf::ORIENTATION_2);
        break;
    case 4:
        GS3DStuff::SetCurrentOrientation(glitch::video::EO_3);
        s_application->SetOrientation(glf::ORIENTATION_4);
        break;
    case 8:
        GS3DStuff::SetCurrentOrientation(glitch::video::EO_1);
        s_application->SetOrientation(glf::ORIENTATION_8);
        break;
    }
}

bool Application::IsResolutionSupported(const glf::Point<unsigned short> &resolution)
{
    return resolution.y <= 1080;
}

void Application::ReInitRenderTarget(const glitch::core::dimension2d<int> &size)
{
    if (g_target[0])
        g_target[0]->setViewport(glitch::core::rect<int>(0, 0, size.Width, size.Height));
    if (g_target[1])
        g_target[1]->setViewport(glitch::core::rect<int>(0, 0, size.Width, size.Height));
    g_colorDestRect.left = 0;
    g_colorDestRect.top = 0;
    g_colorDestRect.right = size.Width;
    g_colorDestRect.bottom = size.Height;
}

void Application::GetSecondScreenSafeArea(int &width, int &height) const
{
    width = m_secondScreenWidth;
    height = m_secondScreenHeight;
}

bool Application::IsSecondScreenOn() const
{
    return m_secondScreen.get() != 0;
}

bool Application::IsRenderingOnSecondScreen() const
{
    return m_renderingOnSecondScreen;
}

void Application::HandleLowMemory()
{
    GetVideoDriver()->releaseUnusedResources();
    GetTextureManager()->unloadTexturesMarkedAsUnloadable();
}

void Application::OnOrientationChanged(glf::Orientation orientation)
{
    m_deviceOrientation = orientation;
    if (orientation == glf::ORIENTATION_4)
        SetGameOrientation(orientation);
    else if (orientation == glf::ORIENTATION_8)
        SetGameOrientation(orientation);
    else if (orientation == glf::ORIENTATION_1)
        SetGameOrientation(orientation);
    else if (orientation == glf::ORIENTATION_2)
        SetGameOrientation(orientation);
}

bool Application::RunningOnIPad()
{
    return false;
}

// SetGameOrientation only acts while the setting is automatic.
void Application::SetOrientationSetting(OrientationSetting setting)
{
    m_orientationSetting = ORIENTATION_SETTING_AUTO;
    switch (setting) {
    case ORIENTATION_SETTING_AUTO:
        s_application->SetGameOrientation(s_application->GetOrientation());
        setAndroidAutoOrentationOn();
        break;
    case ORIENTATION_SETTING_0:
        s_application->SetGameOrientation(1);
        setAndroidAutoOrentationOff();
        break;
    case ORIENTATION_SETTING_2:
        s_application->SetGameOrientation(2);
        setAndroidAutoOrentationOff();
        break;
    }
    m_orientationSetting = setting;
}

Application::OrientationSetting Application::GetOrientationSetting() const
{
    return m_orientationSetting;
}

glf::Point<short> Application::ConvertPosDeviceToScreen(const glf::Point<float> &position) const
{
    switch (GetOrientationSetting()) {
    case ORIENTATION_SETTING_0:
    case ORIENTATION_SETTING_2:
        return GS3ConvertPosDeviceToScreen(position, GetOrientationSetting());
    case ORIENTATION_SETTING_AUTO:
        if (StateMachine::getInstance()->isState<GS3DStuff>())
            GS3DStuff::isInGame();
        switch (static_cast<int>(GS3DStuff::GetCurrentOrientation())) {
        case glitch::video::EO_1:
        case glitch::video::EO_2:
            return GS3ConvertPosDeviceToScreen(position, ORIENTATION_SETTING_2);
        case glitch::video::EO_0:
        case glitch::video::EO_3:
            return GS3ConvertPosDeviceToScreen(position, ORIENTATION_SETTING_0);
        }
        break;
    }
    return glf::App::ConvertPosDeviceToScreen(position);
}

glf::Point<short> Application::GS3ConvertPosDeviceToScreen(const glf::Point<float> &position,
                                                          OrientationSetting setting) const
{
    float scale = GetAppSettings().m_scale;
    short x = static_cast<int>(scale * position.x);
    short y = static_cast<int>(scale * position.y);
    int width;
    int height;
    GetWindowSize(width, height, 0);
    if (setting == ORIENTATION_SETTING_2) {
        glitch::video::E_ORIENTATION orientation = GS3DStuff::GetCurrentOrientation();
        if (!m_landscapeReversed || orientation != glitch::video::EO_0) {
            x = width - x;
            y = height - y;
        }
    }
    return glf::Point<short>(x, y);
}

bool Application::isLandscapeReversed() const
{
    return m_landscapeReversed || GS3DStuff::GetCurrentOrientation() == glitch::video::EO_2;
}

void Application::addDelayedTask(DelayedTask *task)
{
    m_delayedTasks.push_back(task);
}

// The task after a removed one is skipped until the next update.
void Application::updateDelayedTasks(int elapsed)
{
    for (List<DelayedTask *, StandardAllocator>::iterator it = m_delayedTasks.begin(); it != m_delayedTasks.end();
         ++it) {
        if ((*it)->update(elapsed)) {
            it = m_delayedTasks.erase(it);
            if (it == m_delayedTasks.end())
                break;
        }
    }
}

char *Application::loadXML(const char *filename, int &size)
{
    ResStream file(filename, 1);
    DataStream stream(file, DataStream::LITTLE);
    size = stream.ReadInt();
    char *text = new char[size];
    stream.Read(text, size);
    text[size] = 0;
    return text;
}

Application::OrientationSetting Application::m_orientationSetting = ORIENTATION_SETTING_AUTO;
bool Application::s_isInLoadingAll = true;
bool Application::s_isIGPFinishedRelease = true;
int Application::s_sensor_mode = 1;
