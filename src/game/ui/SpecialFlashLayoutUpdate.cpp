// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// SpecialFlashLayout::Update, apart from SpecialFlashLayout.cpp because retail guards its stack. Partial layouts;
// members without a name in the binary are named after their use.

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

class SimpleButton {
public:
    bool IsDown() const;
    bool WasReleased() const;

private:
    unsigned char unknown_00[2];
};

// The buttons lie at fixed offsets; only the ones that the menus use are listed.
class Keyboard {
public:
    unsigned char unknown_00[74];
    SimpleButton enter;
    unsigned char unknown_4c[22];
    SimpleButton unknown_62;
    unsigned char unknown_64[2];
    SimpleButton unknown_66;
    SimpleButton unknown_68;
    SimpleButton unknown_6a;
    unsigned char unknown_6c[30];
    SimpleButton unknown_8a;
    SimpleButton unknown_8c;
    unsigned char unknown_8e[4];
    SimpleButton unknown_92;
    SimpleButton unknown_94;
    SimpleButton unknown_96;
    SimpleButton unknown_98;
    unsigned char unknown_9a[66];
    SimpleButton unknown_dc;
    unsigned char unknown_de[12];
    SimpleButton unknown_ea;
    unsigned char unknown_ec[2];
    SimpleButton unknown_ee;
    unsigned char unknown_f0[6];
    SimpleButton unknown_f6;
};

class InputManager {
public:
    Keyboard *GetKeyboard(unsigned int index);
};

template <class T>
struct Point {
    T x;
    T y;
};

class App {
public:
    static App *GetInstance();
    InputManager *GetInputMgr();
};

}

class Application : public glf::App {
public:
    static Application *s_application;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

class StateMachine {
public:
    static bool s_isMissionIntro;
};

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double time);
    virtual bool canUpdate() const;
    virtual float getLeftBound() const = 0;
    virtual float getRightBound() const = 0;
    virtual float getTopBound() const = 0;
    virtual float getBottomBound() const = 0;
    virtual void touchBegan(const glf::Point<short> &point, long id, int type);
    virtual void touchMoved(const glf::Point<short> &point, long id, int type);
    virtual void touchEnded(const glf::Point<short> &point, long id, int type);
    virtual void touchCancelled(const glf::Point<short> &point, long id, int type);
    virtual bool unknown_30() const;
    virtual long unknown_34() const;
    virtual long unknown_38() const;
    virtual glf::Point<short> *getTouchPoint(long id);

    unsigned int getTouchIDList(long *ids, unsigned int capacity) const;

    static TouchScreenBase *s_touchScreenBase;
};

namespace gameswf {

class Character;

class CharacterHandle {
public:
    explicit CharacterHandle(Character *character);
    ~CharacterHandle();

private:
    unsigned char unknown_00[36];
};

struct PlayerContext;

class RenderFX {
public:
    struct Cursor {
        Cursor() : x(0.0f), y(0.0f), down(false) {}

        float x;
        float y;
        bool down;
    };

    virtual ~RenderFX();
    virtual bool load(const char *file, PlayerContext *context);
    virtual void unload();
    virtual void update(int elapsed, bool unknown);
    virtual void updateCursor(Cursor &cursor, int index);
    void preloadGlyphs(CharacterHandle character);
};

class FlashFX : public RenderFX {
public:
    struct KeyState {
        KeyState(int key, int unknown_04, int unknown_08) : key(key), unknown_04(unknown_04), unknown_08(unknown_08) {}

        int key;
        int unknown_04;
        int unknown_08;
    };

    void sendKeyState(const KeyState &state);
};

}

extern unsigned int time_preloadGlyphs;
extern bool isUseKey;
extern bool XPERIAisSTU;
extern bool isKeyEnabled;
extern bool isSO_01D;
extern int keyReleased_CtoF;

class SpecialFlashLayout {
public:
    virtual ~SpecialFlashLayout()
    {
        if (ownsFlash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

private:
    gameswf::FlashFX *flash;
    bool ownsFlash;
};

static const unsigned int MAX_CURSORS = 4;
static const unsigned int MAX_TOUCHES = 64;

static inline bool isXperiaKeyEnabled()
{
    glf::App::GetInstance();
    if (!XPERIAisSTU)
        return false;
    if (!isKeyEnabled)
        return false;
    return true;
}

static inline bool acceptsKeys()
{
    if (!isUseKey)
        return false;
    if (!isXperiaKeyEnabled())
        return false;
    return true;
}

// Hands touches and keys to the Flash movie.
void SpecialFlashLayout::Update(int elapsed)
{
    if (time_preloadGlyphs > 0 && time_preloadGlyphs <= 2) {
        --time_preloadGlyphs;
        glf::Console::Println("SpecialFlashLayout::Update(): m_flashLayout->preloadGlyphs();");
        flash->preloadGlyphs(gameswf::CharacterHandle(0));
    } else {
        time_preloadGlyphs = 0;
    }

    const glf::Keyboard *keyboard = Application::s_application->GetInputMgr()->GetKeyboard(0);
    if (acceptsKeys()) {
        isUseKey = false;
        if (keyboard->unknown_dc.WasReleased()
            || (keyboard->unknown_8a.WasReleased() && !StateMachine::s_isMissionIntro
                && !ScriptManager::getInstance()->isInCinematic())) {
            if (isSO_01D)
                keyReleased_CtoF = 86;
            else
                keyReleased_CtoF = 73;
        } else if (keyboard->unknown_6a.WasReleased()
                 || (keyboard->unknown_8a.WasReleased()
                     && (StateMachine::s_isMissionIntro || ScriptManager::getInstance()->isInCinematic()))) {
            if (isSO_01D)
                keyReleased_CtoF = 86;
            else
                keyReleased_CtoF = 32;
        } else if (keyboard->unknown_92.WasReleased())
            keyReleased_CtoF = 36;
        else if (keyboard->unknown_96.WasReleased())
            keyReleased_CtoF = 38;
        else if (keyboard->unknown_98.WasReleased())
            keyReleased_CtoF = 39;
        else if (keyboard->unknown_94.WasReleased())
            keyReleased_CtoF = 37;
        else if (keyboard->unknown_68.WasReleased())
            keyReleased_CtoF = 15;
        else if (keyboard->unknown_66.WasReleased())
            keyReleased_CtoF = 14;
        else if (keyboard->unknown_6a.WasReleased())
            keyReleased_CtoF = 16;
        else if (keyboard->unknown_8c.WasReleased())
            keyReleased_CtoF = 33;
        else if (keyboard->unknown_62.WasReleased())
            keyReleased_CtoF = 12;
        else if (keyboard->unknown_ea.WasReleased())
            keyReleased_CtoF = 80;
        else if (keyboard->unknown_ee.WasReleased())
            keyReleased_CtoF = 82;
        else if (keyboard->unknown_f6.WasReleased()) {
            if (isSO_01D)
                keyReleased_CtoF = 73;
            else
                keyReleased_CtoF = 86;
        }
    }

    static gameswf::RenderFX::Cursor cursors[MAX_CURSORS];
    TouchScreenBase *const screen = TouchScreenBase::s_touchScreenBase;
    long touches[MAX_TOUCHES];
    const unsigned int count = screen->getTouchIDList(touches, MAX_TOUCHES);
    for (unsigned int i = 0; i < MAX_CURSORS; ++i)
        cursors[i].down = false;
    for (unsigned int i = 0; i < count; ++i) {
        if (i < MAX_CURSORS) {
            const glf::Point<short> *point = screen->getTouchPoint(touches[i]);
            cursors[0].down = true;
            const float x = point->x;
            cursors[0].y = point->y;
            cursors[0].x = x;
        }
    }
    for (unsigned int i = 0; i < MAX_CURSORS; ++i)
        flash->updateCursor(cursors[i], i);

    if (keyboard->enter.IsDown())
        flash->sendKeyState(gameswf::FlashFX::KeyState(3, 1, 1));
    flash->update(elapsed, false);
}
