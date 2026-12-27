// FLAGS: -O3 -fno-strict-aliasing
// Adapted from DP_Targeting in the matched Miami Vindication DebugConsole.cpp.
// Rio moves the weights to the numeric keypad and prints them.
namespace glitch { namespace video { class IVideoDriver; } }

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

struct KeyboardEvent {
    enum { KEY_RELEASED = 205 }; // inferred from its use

    // Key values follow glf's order; names are inferred from the help text.
    enum Key {
        KEY_1 = 1,
        KEY_T = 29,
        KEY_36 = 36,
        KEY_37 = 37,
        KEY_39 = 39,
        KEY_NUMPAD2 = 58,
        KEY_NUMPAD4 = 60,
        KEY_NUMPAD5 = 61,
        KEY_NUMPAD6 = 62,
        KEY_NUMPAD8 = 64
    };

    unsigned short type;
    unsigned char unknown_02[18];
    int key;
};

}

class HudScreen {
public:
    void debug(glitch::video::IVideoDriver *driver);
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[188];
    HudScreen *screen;
};

class Character {
public:
    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual int getProperty(int id) const;
    virtual void setProperty(int id, int value);

    void aim(float horizontal, float vertical);
    void drawWeapon();
};

class Player : public Character {
public:
    static Player *s_player;
};

class SpawnPoint {
public:
    static Character *spawn(int metatype);
};

class DebugProfile {
public:
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &input);
    virtual void draw(glitch::video::IVideoDriver *driver);
    virtual void draw2D(glitch::video::IVideoDriver *driver);

    bool active;
    const char *name;
};

class DP_Targeting : public DebugProfile {
public:
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &input);
    virtual void draw(glitch::video::IVideoDriver *driver);
    virtual void draw2D(glitch::video::IVideoDriver *driver);

private:
    float horizontal;
    float vertical;
    bool drawDebug;
};

void DP_Targeting::showHelp()
{
    DebugProfile::showHelp();
    glf::Console::Println("\t[1 - spawn(Metatype::GangCubanA)]\n");
    glf::Console::Println("\t[T - Toggle on-screen debug]\n");
}

void DP_Targeting::onKeyboardInput(const glf::KeyboardEvent &input)
{
    DebugProfile::onKeyboardInput(input);
    switch (input.key) {
    case glf::KeyboardEvent::KEY_NUMPAD4:
        horizontal -= 0.01f;
        if (horizontal < -1.0f)
            horizontal = -1.0f;
        Player::s_player->aim(horizontal, vertical);
        glf::Console::Println("Weight: horizontal[% f] vertical[% f]\n", horizontal, vertical);
        break;
    case glf::KeyboardEvent::KEY_NUMPAD6:
        horizontal += 0.01f;
        if (horizontal > 1.0f)
            horizontal = 1.0f;
        Player::s_player->aim(horizontal, vertical);
        glf::Console::Println("Weight: horizontal[% f] vertical[% f]\n", horizontal, vertical);
        break;
    case glf::KeyboardEvent::KEY_NUMPAD2:
        vertical -= 0.01f;
        if (vertical < -1.0f)
            vertical = -1.0f;
        Player::s_player->aim(horizontal, vertical);
        glf::Console::Println("Weight: horizontal[% f] vertical[% f]\n", horizontal, vertical);
        break;
    case glf::KeyboardEvent::KEY_NUMPAD8:
        vertical += 0.01f;
        if (vertical > 1.0f)
            vertical = 1.0f;
        Player::s_player->aim(horizontal, vertical);
        glf::Console::Println("Weight: horizontal[% f] vertical[% f]\n", horizontal, vertical);
        break;
    case glf::KeyboardEvent::KEY_NUMPAD5:
        if (input.type == glf::KeyboardEvent::KEY_RELEASED) {
            Player::s_player->drawWeapon();
            horizontal = 0.0f;
            vertical = 0.0f;
            Player::s_player->aim(horizontal, vertical);
            glf::Console::Println("Weight: horizontal[% f] vertical[% f]\n", horizontal, vertical);
        }
        break;
    case glf::KeyboardEvent::KEY_T:
        if (input.type == glf::KeyboardEvent::KEY_RELEASED)
            drawDebug = !drawDebug;
        break;
    case glf::KeyboardEvent::KEY_1:
        if (input.type == glf::KeyboardEvent::KEY_RELEASED)
            SpawnPoint::spawn(296);
        break;
    case glf::KeyboardEvent::KEY_36:
        if (input.type == glf::KeyboardEvent::KEY_RELEASED)
            SpawnPoint::spawn(161)->setProperty(63, 1);
        break;
    case glf::KeyboardEvent::KEY_39:
        if (input.type == glf::KeyboardEvent::KEY_RELEASED)
            SpawnPoint::spawn(397)->setProperty(63, 1);
        break;
    case glf::KeyboardEvent::KEY_37:
        if (input.type == glf::KeyboardEvent::KEY_RELEASED)
            SpawnPoint::spawn(160)->setProperty(63, 1);
        break;
    }
}

void DP_Targeting::draw2D(glitch::video::IVideoDriver *)
{
}

void DP_Targeting::draw(glitch::video::IVideoDriver *driver)
{
    if (drawDebug)
        CHudManager::getInstance()->screen->debug(driver);
}
