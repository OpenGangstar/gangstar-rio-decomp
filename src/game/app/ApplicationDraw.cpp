// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Application::_Draw, adapted from gangstar-mv-decomp src/game/app/Application.cpp. Member names are
// inferred from use; unknown_ members and virtual functions are named after their offset.
#include <stddef.h>

extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);
extern "C" int sprintf(char *destination, const char *format, ...);

template <class T>
class GameAllocator {
};

namespace std {

template <class T>
struct char_traits;

template <class T, class Traits, class Allocator>
class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string();

private:
    T *m_data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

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

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object);
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(T *object);
    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }

private:
    T *px;
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    mutable int m_references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace os {

class Timer {
public:
    static unsigned long long getMicroSeconds();
};

}

namespace core {

template <typename T>
struct vector3d {
    union {
        struct {
            T X;
            T Y;
            T Z;
        };
        T v[3];
    };

    // Being user-written, it keeps every returned vector in memory.
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
};

template <typename T>
struct dimension2d {
    T Width;
    T Height;
};

template <typename T>
struct position2d {
    position2d(T x, T y) : X(x), Y(y) {}

    T X;
    T Y;
};

template <typename T>
struct rect {
    rect(T left, T top, T right, T bottom) : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}

    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};

}

namespace scene {
class ISceneNode;
}

}

namespace boost {
template <>
intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
}

namespace glitch {

namespace scene {

class CSceneManager {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c();
    virtual void drawAll(const boost::intrusive_ptr<ISceneNode> &root, int unknown, bool clear);
    virtual void unknown_v044(); virtual void unknown_v048(); virtual void unknown_v04c();
    virtual void unknown_v050(); virtual void unknown_v054();
    virtual void update(float time, bool unknown);
};

}

namespace video {

struct SColor {
    SColor(unsigned int red, unsigned int green, unsigned int blue, unsigned int alpha)
        : m_red(red), m_green(green), m_blue(blue), m_alpha(alpha)
    {
    }

    union {
        struct {
            unsigned char m_red;
            unsigned char m_green;
            unsigned char m_blue;
            unsigned char m_alpha;
        };
        unsigned int m_color;
    };
};

class IRenderTarget : public IReferenceCounted {
public:
    virtual void unknown_v008();
    virtual bool setViewport(const core::rect<int> &viewport);

    const core::dimension2d<int> &getSize() const { return m_size; }

private:
    int unknown_08;
    core::dimension2d<int> m_size;
};

class IVideoDriver : public IReferenceCounted {
public:
    virtual void unknown_v008();
    virtual bool beginScene();
    virtual bool endScene();
    virtual void begin2D();
    virtual void end2D();
    virtual void unknown_v01c(); virtual void unknown_v020(); virtual void unknown_v024();
    virtual void unknown_v028(); virtual void unknown_v02c(); virtual void unknown_v030();
    virtual void unknown_v034(); virtual void unknown_v038(); virtual void unknown_v03c();
    virtual void unknown_v040(); virtual void unknown_v044(); virtual void unknown_v048();
    virtual void unknown_v04c(); virtual void unknown_v050(); virtual void unknown_v054();
    virtual void unknown_v058(); virtual void unknown_v05c();
    virtual IRenderTarget *createRenderTarget(const core::dimension2d<int> &size, int frameBuffer);
    virtual void unknown_v064(); virtual void unknown_v068(); virtual void unknown_v06c();
    virtual bool pushRenderTarget(const boost::intrusive_ptr<IRenderTarget> &target);
    virtual boost::intrusive_ptr<IRenderTarget> popRenderTarget();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void unknown_v084();
    virtual bool flush(int unknown);
    virtual void clearBuffers(int buffers);
    virtual void unknown_v090(); virtual void unknown_v094(); virtual void unknown_v098();
    virtual void unknown_v09c(); virtual void unknown_v0a0(); virtual void unknown_v0a4();
    virtual void unknown_v0a8(); virtual void unknown_v0ac(); virtual void unknown_v0b0();
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual void setClearColor(SColor color);

    int getFPS() const;
    const boost::intrusive_ptr<IRenderTarget> &getCurrentRenderTarget() const { return m_renderTargetsEnd[-1]; }

private:
    unsigned char unknown_008[172];
    boost::intrusive_ptr<IRenderTarget> *m_renderTargetsEnd;
    unsigned char unknown_0b8[64];

public:
    int unknown_0f8;
};

}

class IDevice {
public:
    video::IVideoDriver *getVideoDriver() const { return m_videoDriver; }
    scene::CSceneManager *getSceneManager() const { return m_sceneManager; }

private:
    unsigned char unknown_00[8];
    video::IVideoDriver *m_videoDriver;
    unsigned char unknown_0c[12];
    scene::CSceneManager *m_sceneManager;
};

}

namespace glf {

class App {
public:
    virtual ~App();
    int GetFrameBufferObject(int screen);
    int Prepare(int screen);
    void Present(int screen);

private:
    unsigned char unknown_00004[96916];
};

class Thread {
public:
    static void Sleep(unsigned int milliseconds);
};

}

struct FrameRect {
    int left;
    int right;
    int top;
    int bottom;
};

class ASprite {
public:
    class Renderer {
    public:
        void Begin();
        void End();
    };

    const FrameRect *GetFrameBoundingRect(int frame) const;
    int GetFrameWidth(int frame) const { return GetFrameBoundingRect(frame)->right - GetFrameBoundingRect(frame)->left; }
    int GetFrameHeight(int frame) const { return GetFrameBoundingRect(frame)->bottom - GetFrameBoundingRect(frame)->top; }
    void PaintFrame(int frame, int x, int y, int flags) const;

    static Renderer *s_renderer;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void ScaleMe(float x, float y);

    unsigned char unknown_00[52];
    ASprite *m_sprite;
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
    static bool isStreaming();
    static void draw();
    static void flushBufferedLines();
};

// The object whose scene node the shop menus show; its name is unknown.
struct ShopDisplay {
    unsigned char unknown_00[36];
    glitch::scene::ISceneNode *m_node;
};

struct CarRentalLayout {
    unsigned char unknown_00[24];
    ShopDisplay *m_display;
};

class GSWeaponShopMenu : public StateBase {
public:
    static const Rtti sRtti;

    ShopDisplay *m_layout;
};

class GSCarRentalMenu : public StateBase {
public:
    static const Rtti sRtti;

    CarRentalLayout *m_layout;
};

template <class State>
inline State *StateCast(StateBase *state)
{
    return state && state->isKindOf(State::sRtti) ? static_cast<State *>(state) : 0;
}

class StateMachine {
public:
    static StateMachine *getInstance();
    bool isDrawable();
    StateBase *getState();
    template <class State>
    bool isState();
    template <class State>
    State *getStateT()
    {
        return StateCast<State>(getStateCount() ? m_statesEnd[-1] : 0);
    }

    static bool s_isInMainMenu;
    static bool s_isInInGameMenu;
    static bool s_isInShopMenu;
    static bool s_isInClothesShop;
    static bool s_isInWeaponShopMenu;
    static bool s_isInCarRentalMenu;
    static bool s_isInBlockingtuto;

    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010();
    virtual void draw();

private:
    size_t getStateCount() const { return m_statesEnd - m_statesBegin; }

    unsigned char unknown_04[12];
    StateBase **m_statesBegin;
    StateBase **m_statesEnd;
};

template <>
bool StateMachine::isState<GS3DStuff>();

class IDrawable {
public:
    virtual void unknown_v000(); virtual void unknown_v004();
    virtual void draw() const;
    virtual void draw2D() const;
    virtual int getDrawingLayer() const;
    virtual bool canDraw() const;

    // With a second screen in use, the main one shows objects with 0 and 2, the second one those with
    // any value but 0.
    int m_screen;
};

class DebugConsole {
public:
    static DebugConsole *getInstance();
    void draw();
    void draw2D();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void draw();
    bool isInBdaeCinematic() const;
    static int getFadeIntensity() { return s_fadeIntensity; }

private:
    static int s_fadeIntensity;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void draw();
};

class MenuLayout {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void draw();
};

class InGameTextLayout : public MenuLayout {
public:
    void setLoadingCinematic(int text);
    void setDebugText(GameString text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void DrawBlur();

    int unknown_00;
    InGameTextLayout *m_inGameText;
    int unknown_08;
    MenuLayout *unknown_0c;
    MenuLayout *unknown_10;
};

class PostEffects {
public:
    void PreDraw();
    void PostDraw();
};

struct PhonePerf {
    unsigned char unknown_000[270];
    bool m_postEffects;
};

class LevelObject {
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
    virtual glitch::core::vector3d<float> getPosition() const;
    virtual void unknown_v070(); virtual void unknown_v074(); virtual void unknown_v078();
    virtual void unknown_v07c(); virtual void unknown_v080(); virtual void unknown_v084();
    virtual void unknown_v088(); virtual void unknown_v08c(); virtual void unknown_v090();
    virtual void unknown_v094(); virtual void unknown_v098(); virtual void unknown_v09c();
    virtual void unknown_v0a0(); virtual void unknown_v0a4(); virtual void unknown_v0a8();
    virtual void unknown_v0ac(); virtual void unknown_v0b0(); virtual void unknown_v0b4();
    virtual void unknown_v0b8(); virtual void unknown_v0bc(); virtual void unknown_v0c0();
    virtual void unknown_v0c4(); virtual void unknown_v0c8(); virtual void unknown_v0cc();
    virtual void unknown_v0d0(); virtual void unknown_v0d4(); virtual void unknown_v0d8();
    virtual void unknown_v0dc(); virtual void unknown_v0e0(); virtual void unknown_v0e4();
    virtual void unknown_v0e8(); virtual void unknown_v0ec(); virtual void unknown_v0f0();
    virtual void unknown_v0f4(); virtual void unknown_v0f8(); virtual void unknown_v0fc();
    virtual void unknown_v100(); virtual void unknown_v104(); virtual void unknown_v108();
    virtual void unknown_v10c(); virtual void unknown_v110(); virtual void unknown_v114();
    virtual void unknown_v118(); virtual void unknown_v11c(); virtual void unknown_v120();
    virtual void unknown_v124(); virtual void unknown_v128(); virtual void unknown_v12c();
    virtual void unknown_v130(); virtual void unknown_v134(); virtual void unknown_v138();
    virtual void unknown_v13c();
    virtual LevelObject *getVehicle() const;
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

extern int gSkipRender;
extern PhonePerf *gPhonePerf;
extern bool g_enableViewportConfig;
extern int g_viewportConfigIdx;
extern int g_renderTargetWidth;
extern int g_renderTargetHeight;
extern glitch::core::rect<int> g_sourceRect;
extern bool g_Loading;
extern bool g_showNothingUntilFirstCinematicHasLoaded;
extern bool g_sleepLittle;
extern bool g_enableDraw2D;
extern bool g_isShowingLoading;
extern bool g_openWithIgm;
extern bool gDebugSpriteFps;
extern bool gDebugSpritePlayerPosition;
extern int gDrawTime;

// Emitting the operator delays its expansion in _Draw, which decides where the assertions are placed.
// Stand-in for uses elsewhere in the retail file: without it Application::_Draw does not match.
template glitch::video::IRenderTarget *boost::intrusive_ptr<glitch::video::IRenderTarget>::operator->() const;

static const int g_viewportConfig[] = {640, 480, 768, 512, 800, 600, 1024, 768};

class Application : public glf::App {
public:
    // The attribute makes the compiler expand intrusive_ptr::operator-> on the rarely taken paths too, as
    // retail does.
    __attribute__((hot)) void _Draw();
    void GetScreenDimensions(int &width, int &height) const;
    void ReInitRenderTarget(const glitch::core::dimension2d<int> &size);
    static Application *GetInstance() { return s_application; }

    static Application *s_application;
    static glitch::scene::CSceneManager *s_sceneManagerMenu;

private:
    int unknown_17a98;
    List<void *> m_updatables;
    List<IDrawable *> m_sceneDrawables;
    List<IDrawable *> m_hudDrawables;
    List<void *> m_eventReceivers;
    glitch::IDevice *m_device;
    unsigned char unknown_17ac0[36];
    StateMachine *m_stateMachine;
    unsigned char unknown_17ae8[44];
    bool m_drawAll;
    bool m_soundNeedsInit;
    bool m_useSecondScreen;
    PostEffects *m_postEffects;
    int m_deviceOrientation;
    int unknown_17b20;
    int unknown_17b24;
    boost::intrusive_ptr<glitch::video::IRenderTarget> m_secondScreen;
    glitch::core::dimension2d<int> m_secondScreenSize;
    int unknown_17b34;
    int unknown_17b38;
    bool m_renderingOnSecondScreen;
    int m_secondScreenWidth;
    int m_secondScreenHeight;
    bool m_soundThreadRunning;
    bool m_landscapeReversed;
    int unknown_17b4c;
};

// Prints a value with the digit frames of the HUD sprite. A negative x or y places the text 4 pixels from
// the left or top edge, zero centres it (vertically at a quarter of the height), and a positive one places
// it 4 pixels from the right or bottom edge. _Draw uses only x > 0 with y == 0; the other cases come from
// the sibling project.
template <class T>
inline void displayNumberWithHUDSprite(T value, int x, int y, const char *format)
{
    static const int frames[] = {65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75};
    char text[12];
    ASprite *sprite = CHudManager::getInstance()->m_sprite;
    if (!sprite)
        return;
    sprintf(text, format, value);

    // The screen size is fetched into the final position variables.
    int posX;
    int posY;
    Application::GetInstance()->GetScreenDimensions(posX, posY);

    if (y < 0)
        posY = 4;
    else if (y > 0)
        posY = posY - 4 - sprite->GetFrameHeight(frames[0]);
    else
        posY = (posY - sprite->GetFrameHeight(frames[0])) / 4;

    int width = 0;
    for (int i = 0; text[i]; ++i) {
        int frame = (unsigned char)(text[i] - '0') <= 9 ? frames[(signed char)text[i] - '0'] : 75;
        width += sprite->GetFrameWidth(frame);
    }

    if (x < 0)
        posX = 4;
    else if (x > 0)
        posX = posX - 4 - width;
    else
        posX = (posX - width) / 2;

    for (int i = 0; text[i]; ++i) {
        int frame = (unsigned char)(text[i] - '0') <= 9 ? frames[(signed char)text[i] - '0'] : 75;
        sprite->PaintFrame(frame, posX, posY, 0);
        posX += sprite->GetFrameWidth(frame);
    }
}

void Application::_Draw()
{
    const unsigned long long start = glitch::os::Timer::getMicroSeconds();
    if (!m_stateMachine->isDrawable())
        return;
    if (gSkipRender > 0) {
        --gSkipRender;
        return;
    }

    glitch::video::IVideoDriver *driver = m_device->getVideoDriver();
    glitch::scene::CSceneManager *sceneManager = m_device->getSceneManager();
    if (m_useSecondScreen) {
        if (!m_secondScreen) {
            m_secondScreen = driver->createRenderTarget(m_secondScreenSize, GetFrameBufferObject(1));
            ReInitRenderTarget(m_secondScreenSize);
        }
        Prepare(1);
        m_renderingOnSecondScreen = true;
        driver->setClearColor(glitch::video::SColor(0, 0, 0, 0));
        int width;
        int height;
        GetScreenDimensions(width, height);
        CHudManager::getInstance()->ScaleMe((float)m_secondScreenSize.Width / (float)width,
                                            (float)m_secondScreenSize.Height / (float)height);
        driver->pushRenderTarget(m_secondScreen);
    } else {
        Prepare(0);
        m_renderingOnSecondScreen = false;
        CHudManager::getInstance()->ScaleMe(1.0f, 1.0f);
        if (m_secondScreen) {
            m_secondScreen = 0;
            ReInitRenderTarget(driver->getCurrentRenderTarget()->getSize());
        }
        driver->setClearColor(glitch::video::SColor(0, 0, 0, 0));
    }

    driver->unknown_0f8 = 0x80;
    driver->setClearColor(glitch::video::SColor(0, 0, 0, 255));
    const bool postEffects = gPhonePerf && gPhonePerf->m_postEffects && !StateMachine::s_isInInGameMenu;
    if (postEffects) {
        m_postEffects->PreDraw();
        if (g_enableViewportConfig) {
            glitch::core::rect<int> viewport(0, 0, 0, 0);
            viewport.LowerRightCorner.X = g_renderTargetWidth = g_viewportConfig[g_viewportConfigIdx * 2];
            viewport.LowerRightCorner.Y = g_renderTargetHeight = g_viewportConfig[g_viewportConfigIdx * 2 + 1];
            driver->getCurrentRenderTarget()->setViewport(viewport);
            g_sourceRect.UpperLeftCorner.X = 0;
            g_sourceRect.UpperLeftCorner.Y = 0;
            g_sourceRect.LowerRightCorner.X = g_renderTargetWidth - 1;
            g_sourceRect.LowerRightCorner.Y = g_renderTargetHeight - 1;
        }
    }

    driver->beginScene();
    if (StateMachine::s_isInShopMenu || StateMachine::s_isInInGameMenu || StateMachine::s_isInMainMenu)
        driver->clearBuffers(3);
    if (StateMachine::s_isInInGameMenu || StateMachine::s_isInShopMenu)
        s_sceneManagerMenu->update(-123456.0f, false);
    else
        sceneManager->update((float)unknown_17b4c, false);

    const bool streaming = StateMachine::s_isInMainMenu && ScriptManager::getInstance()->isInBdaeCinematic()
        && GS3DStuff::isStreaming();
    bool sceneDrawn;
    if (g_Loading || ScriptManager::getInstance()->getFadeIntensity() == 255 || streaming
        || g_showNothingUntilFirstCinematicHasLoaded) {
        sceneDrawn = false;
    } else {
        if (!(gPhonePerf->m_postEffects && StateMachine::s_isInBlockingtuto) && m_drawAll) {
            sceneManager->drawAll(boost::intrusive_ptr<glitch::scene::ISceneNode>(0), 0, true);
            if (g_sleepLittle)
                glf::Thread::Sleep(5);
        }
        for (List<IDrawable *>::iterator it = m_sceneDrawables.begin(); it != m_sceneDrawables.end(); ++it)
            (*it)->draw();
        sceneDrawn = true;
    }
    DebugConsole::getInstance()->draw();

    if (StateMachine::s_isInBlockingtuto && postEffects) {
        MenuMgr::getInstance()->DrawBlur();
    } else {
        if (sceneDrawn && StateMachine::getInstance()->isState<GS3DStuff>()) {
            GS3DStuff::draw();
            GS3DStuff::flushBufferedLines();
        }
        if (postEffects)
            m_postEffects->PostDraw();
    }

    if (m_secondScreen) {
        if (g_enableDraw2D) {
            if (sceneDrawn) {
                ASprite::s_renderer->Begin();
                driver->begin2D();
                for (List<IDrawable *>::iterator it = m_hudDrawables.begin(); it != m_hudDrawables.end(); ++it) {
                    if ((*it)->m_screen != 0)
                        (*it)->draw2D();
                }
                ASprite::s_renderer->End();
                driver->end2D();
            }
        }
    }
    if (m_secondScreen) {
        driver->flush(0);
        Present(1);
        driver->popRenderTarget();
        driver->setClearColor(glitch::video::SColor(128, 128, 128, 128));
        Prepare(0);
        m_renderingOnSecondScreen = false;
        CHudManager::getInstance()->ScaleMe(1.0f, 1.0f);
        driver->clearBuffers(7);
    }

    if (g_enableDraw2D) {
        if (MenuMgr::getInstance()->unknown_0c)
            MenuMgr::getInstance()->unknown_0c->draw();
        ASprite::s_renderer->Begin();
        driver->begin2D();
        DebugConsole::getInstance()->draw2D();
        if (!g_showNothingUntilFirstCinematicHasLoaded) {
            for (List<IDrawable *>::iterator it = m_hudDrawables.begin(); it != m_hudDrawables.end(); ++it) {
                if (m_secondScreen) {
                    const int screen = (*it)->m_screen;
                    if (screen == 0 || screen == 2) {
                        if ((*it)->canDraw())
                            (*it)->draw2D();
                    }
                } else {
                    if ((*it)->canDraw())
                        (*it)->draw2D();
                }
            }
        }
        if (!g_showNothingUntilFirstCinematicHasLoaded) {
            ScriptManager::getInstance()->draw();
            StoryManager::getInstance()->draw();
            m_stateMachine->draw();
            if (MenuMgr::getInstance()->unknown_10 && g_isShowingLoading) {
                g_isShowingLoading = false;
                MenuMgr::getInstance()->m_inGameText->setLoadingCinematic(-1);
            }
        } else {
            driver->setClearColor(glitch::video::SColor(0, 0, 0, 255));
            driver->clearBuffers(1);
        }

        if (gDebugSpriteFps) {
            int height = 0;
            LevelObject *object = Player::s_player;
            if (object) {
                if (LevelObject *vehicle = object->getVehicle())
                    object = vehicle;
                height = static_cast<int>(object->getPosition().Z);
            }
            displayNumberWithHUDSprite(driver->getFPS(), 1, 0, "%02d");
        }
        if (gDebugSpritePlayerPosition) {
            const glitch::core::vector3d<float> position = Player::s_player->getPosition();
            char text[50] = {0};
            sprintf(text, "x: %0.2f, y:%0.2f, z:%0.2f", position.X, position.Y, position.Z);
            if (MenuMgr::getInstance()->m_inGameText)
                MenuMgr::getInstance()->m_inGameText->setDebugText(text);
        }
        ASprite::s_renderer->End();
        driver->end2D();
        if (MenuMgr::getInstance()->m_inGameText)
            MenuMgr::getInstance()->m_inGameText->draw();
    }

    if ((m_drawAll || g_openWithIgm) && StateMachine::s_isInShopMenu && !StateMachine::s_isInClothesShop
        && StateMachine::s_isInWeaponShopMenu) {
        ShopDisplay *display = StateCast<GSWeaponShopMenu>(StateMachine::getInstance()->getState())->m_layout;
        if (display && display->m_node) {
            driver->clearBuffers(2);
            s_sceneManagerMenu->drawAll(display->m_node, 0, true);
        }
    }
    if (StateMachine::s_isInCarRentalMenu) {
        ShopDisplay *display = StateMachine::getInstance()->getStateT<GSCarRentalMenu>()->m_layout->m_display;
        if (display && display->m_node)
            s_sceneManagerMenu->drawAll(display->m_node, 0, true);
    }

    driver->endScene();
    driver->flush(0);
    Present(0);
    const int elapsed = glitch::os::Timer::getMicroSeconds() - start;
    gDrawTime += elapsed;
}
