// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

namespace gameswf {
struct PlayerContext;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ASValue(double number) : type(NUMBER), flags(0) { __builtin_memcpy(value.number, &number, sizeof number); }
    ~ASValue() { dropRefs(); }
    void dropRefs();

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8];  // An unaligned double.
        void *object;
    } value;
};

// The size and the character buffer follow from the retail stack frame.
class CharacterHandle {
public:
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};
}

class MenuFlash : public gameswf::RenderFX {
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    MenuFlash *GetShopsFlash();

    unsigned char unknown_00[182];
    bool unknown_b6;
    unsigned char unknown_b7[65];
    bool unknown_f8;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void update(float seconds);
};

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}
namespace boost {
template <class T> class intrusive_ptr;
}
namespace glitch {
namespace core {
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class ICullingDataConsumer;
class ISceneNode;
class SRenderTree;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
}

// Scene that the layout shows behind the menu. Names inferred.
class PreviewNode {
public:
    virtual void serializeAttributes(glitch::io::IAttributes *, glitch::io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(glitch::io::IAttributes *, glitch::io::SAttributeReadWriteOptions *);
    virtual ~PreviewNode();
    virtual bool onRegisterSceneNode(const void *pass);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *pass);
    virtual void renderCompile(void *pass);
    virtual void getRenderTree(glitch::scene::SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(
        const std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > &);
    virtual const glitch::core::aabbox3d<float> &getBoundingBox() const;
    virtual glitch::core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *, glitch::core::aabbox3d<float> &) const;
    virtual const glitch::core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *pass) const;
    virtual void getCullingData(glitch::scene::ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<glitch::scene::ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<glitch::scene::ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
};

class PreviewScene {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual void unknown_090();
    virtual void unknown_094();
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void update(int elapsed);

    unsigned char unknown_04[32];
    PreviewNode *node;
};

namespace glf {
class SimpleButton {
public:
    bool WasPressed() const;
    bool WasReleased() const;

private:
    unsigned char unknown_00[1];
};

class Keyboard {
public:
    unsigned char unknown_00[104];
    SimpleButton backButton;  // name inferred
};

enum InputEventType { INPUT_TOUCH_PRESSED = 214, INPUT_TOUCH_RELEASED = 216 };  // names inferred

class Gamepad {
public:
    bool RaiseTouchEvent(int device, InputEventType type, unsigned int identifier, float x, float y, bool unknown);
};

class InputManager {
public:
    Keyboard *GetKeyboard(unsigned int index);
    Gamepad *GetGamepad(unsigned int index);
};

class App {
public:
    static App *GetInstance();
    InputManager *GetInputMgr();
};
}

class Application : public glf::App {
public:
    static int GetViewportWidth();

    static Application *s_application;
};

namespace glitch {
namespace core {
template <class T> class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}

    T X;
    T Y;
};
}
}

extern bool wasPressed;

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash) : flash(flash), ownsFlash(true) {}
    virtual ~SpecialFlashLayout()
    {
        if (ownsFlash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool ownsFlash;
};

class InGameMenuLayout : public SpecialFlashLayout {
public:
    virtual ~InGameMenuLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void drawGpsDestination(glitch::core::vector2d<int> position);
    void popConfirmScreen();
    void answerConfirmScreen(bool accepted);

private:
    PreviewScene *scene;
};

InGameMenuLayout::~InGameMenuLayout() { scene->node->remove(); }

void InGameMenuLayout::Update(int elapsed)
{
    if (MenuMgr::getInstance()->unknown_b6)
        return;

    const glf::Keyboard *keyboard = Application::s_application->GetInputMgr()->GetKeyboard(0);
    // The back key presses the button of the menu that lies at this position.
    const float x = Application::GetViewportWidth() / 854.0 * 425.0;
    const float y = Application::GetViewportWidth() / 854.0 * 275.0;
    if (keyboard->backButton.WasPressed()) {
        wasPressed = true;
        glf::App::GetInstance()->GetInputMgr()->GetGamepad(0)->RaiseTouchEvent(0, glf::INPUT_TOUCH_PRESSED, 3, x - 50.0f,
                                                                              y - 50.0f, true);
    }
    if (keyboard->backButton.WasReleased()) {
        wasPressed = false;
        glf::App::GetInstance()->GetInputMgr()->GetGamepad(0)->RaiseTouchEvent(0, glf::INPUT_TOUCH_RELEASED, 3, x - 50.0f,
                                                                              y - 50.0f, true);
    }
    CameraManager::getInstance()->update(elapsed * 0.001f);
    scene->update(elapsed);
    SpecialFlashLayout::Update(elapsed);
}

void InGameMenuLayout::Render()
{
    if (!MenuMgr::getInstance()->unknown_b6)
        SpecialFlashLayout::Render();
}

void InGameMenuLayout::drawGpsDestination(glitch::core::vector2d<int> position)
{
    gameswf::ASValue arguments[2] = { gameswf::ASValue(static_cast<double>(position.X)),
                                      gameswf::ASValue(static_cast<double>(position.Y)) };
    flash->getRootHandle().invokeMethod("setGPSDestination", arguments, 2);
}

void InGameMenuLayout::popConfirmScreen()
{
    flash->getRootHandle().invokeMethod("release_device_btn_back", 0, 0);
    MenuMgr::getInstance()->unknown_f8 = true;
}
