// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The debug profile for bikes. GCC merges the copies of the keys 3 and 4 and of 1 and 2, and removes the empty case of
// key 12. Both are inferred from the order of the blocks in retail, which follows from the edges of the switch.
namespace glf {
struct KeyboardEvent {
    enum { KEY_RELEASED = 204, KEY_PRESSED = 205 }; // inferred from their use as event types

    unsigned short type;
    unsigned char unknown_02[18];
    int key;
};

class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace video {
class IVideoDriver;
}
}

struct AnimationManager {
    enum Clip { CLIP_0 }; // the retail names are unknown
};

class Vehicle {
public:
    char unknown_000[0x350];
    bool unknown_350;
};

class Character {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual void slot_0a4();
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void slot_0fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual Vehicle *getVehicle() const;

    void setAnimation(int animation, float speed, int unknown,
                      bool (*callback)(Character *, AnimationManager::Clip), bool flag);
    static bool onAnimationEnd(Character *character, AnimationManager::Clip clip);
    void lean(float horizontal, float vertical);

    char unknown_004[0x60c];
    float leanFactor; // the vertical lean
};

class Player : public Character {
public:
    static Player *s_player;
};

class SpawnPoint {
public:
    static Character *spawn(int id);
};

class DebugProfile {
public:
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);
    virtual void draw(glitch::video::IVideoDriver *driver);
    virtual void draw2D(glitch::video::IVideoDriver *driver);

protected:
    bool active;
    const char *name;
};

class DP_Bike : public DebugProfile {
public:
    // Stand-ins for users elsewhere in the retail file, here and below: without used GCC does not emit these functions.
    virtual __attribute__((used)) void showHelp()
    {
        DebugProfile::showHelp();
        glf::Console::Println("\t[Num2 - Lean backward]\n");
        glf::Console::Println("\t[Num5 - Reset to middle]\n");
        glf::Console::Println("\t[Num8 - Lean forward]\n");
        glf::Console::Println("\t[Num9 - Cycle through adjustable variables]\n");
        glf::Console::Println("\t[PLUS - Increase current variable]\n");
        glf::Console::Println("\t[MINUS - Decrease current variable]\n");
    }

    virtual __attribute__((used)) void onKeyboardInput(const glf::KeyboardEvent &event)
    {
        static float v = 0;
        static float h = 0;

        DebugProfile::onKeyboardInput(event);
        switch (event.key) {
        case 58:
            v -= 0.05f;
            if (v < -1.0f)
                v = -1.0f;
            Player::s_player->leanFactor = v;
            break;
        case 3:
            if (event.type == glf::KeyboardEvent::KEY_PRESSED)
                SpawnPoint::spawn(182);
            break;
        case 4:
            if (event.type == glf::KeyboardEvent::KEY_PRESSED)
                SpawnPoint::spawn(182);
            break;
        case 1:
            if (event.type == glf::KeyboardEvent::KEY_PRESSED)
                SpawnPoint::spawn(292);
            break;
        case 2:
            if (event.type == glf::KeyboardEvent::KEY_PRESSED)
                SpawnPoint::spawn(292);
            break;
        case 11:
            if (event.type == glf::KeyboardEvent::KEY_RELEASED)
                Player::s_player->getVehicle()->unknown_350 = !Player::s_player->getVehicle()->unknown_350;
            break;
        case 12:
            break;
        case 64:
            v += 0.05f;
            if (v > 1.0f)
                v = 1.0f;
            Player::s_player->leanFactor = v;
            break;
        case 61:
            Player::s_player->setAnimation(194, 1.0f, 125, Character::onAnimationEnd, false);
            v = 0;
            h = 0;
            Player::s_player->lean(0, 0);
            break;
        }
    }
};
