// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/scripting/EventManager.cpp.

#include "EventManager.h"

#define GLF_INPUT_DEVICE_HEADER "../../lib/glf/include/glf/input/inputDevice.h"

namespace glf {

class Console {
public:
    static void Println(const char* format, ...);
};

class SimpleButton {
public:
    bool IsDown() const;
    bool WasPressed() const;
    bool WasReleased() const;

private:
    unsigned short state;
};

unsigned long long GetMilliseconds();

struct CoreEvent {
    explicit CoreEvent(unsigned short type)
        : type(type), unknown_02(0), unknown_04(0), timestamp(GetMilliseconds()) {}

    unsigned short type;
    unsigned short unknown_02;
    int unknown_04;
    unsigned long long timestamp;
};

struct KeyboardEvent : CoreEvent {
    enum { Pressed = 204, Released = 205 };

    KeyboardEvent() : CoreEvent(Pressed), character(0), key(-1), modifiers(0) {}

    int character;
    int key;
    int modifiers; // Role inferred.
};

struct Cursor {
    unsigned char unobserved00[6];
    short x;                                // +6
    short y;                                // +8
};

class InputDevice {
public:
    template<class T> struct InputPrimitiveArray {
        // Reports the first out-of-range index, then clamps it.
        T& operator[](unsigned int idx)
        {
            static bool sCheck = false;
            if (idx >= mNum && !sCheck) {
                Console::Println("%s(%d): %s - %s",
                                 GLF_INPUT_DEVICE_HEADER, 230, __FUNCTION__, "idx >= mNum");
                sCheck = true;
            }
            if (idx > mNum)
                idx = mNum;
            return mData[idx];
        }

        unsigned int mNum;                  // +0
        T* mData;                           // +4
    };
};

class Keyboard : public InputDevice {
public:
    // Key codes used by the game.
    enum Code {
        Key0 = 0,
        KeyA = 10,
        KeyF1 = 40,
        KeyF12 = 51,
        KeySpace = 53,
        KeyNumpad0 = 56,
        KeyNumpad9 = 65,
        // Two runs of keys whose meaning is not known.
        KeyRunA = 72,
        KeyRunAEnd = 79,
        KeyRunB = 86,
        KeyRunBEnd = 95
    };

    const SimpleButton& GetKey(int key) const { return keys[key]; }

private:
    unsigned char unknown_00[74];
    SimpleButton keys[95]; // The full count is not known.
};

class Mouse : public InputDevice {
public:
    unsigned char unknown_00[20];
    InputPrimitiveArray<Cursor> cursors; // +20
    unsigned char unknown_1c[50];
    SimpleButton left;                   // +78
    SimpleButton wheelDown;              // +80
    SimpleButton wheelUp;                // +82
};

class InputManager {
public:
    Keyboard& GetKeyboard(unsigned int index);
    Mouse& GetMouse(unsigned int index);
};

} // namespace glf

class DebugConsole {
public:
    static DebugConsole* getInstance();
    void onKeyboardEvent(const glf::KeyboardEvent& event);
};

// Polls the glf devices: mouse events go to the receivers, key events to the debug console.
void EventManager::updateEvents(glf::InputManager& inputManager)
{
    glf::Keyboard& keyboard = inputManager.GetKeyboard(0);
    glf::Mouse& mouse = inputManager.GetMouse(0);
    DebugConsole* console = DebugConsole::getInstance();

    if (mouse.wheelUp.WasPressed())
        raise(EvMouseWheel(1));
    else if (mouse.wheelDown.WasPressed())
        raise(EvMouseWheel(-1));

    short x = mouse.cursors[0].x;
    short y = mouse.cursors[0].y;
    // Retail asks for the same press twice, so the second event is never sent.
    if (mouse.left.WasPressed())
        raise(EvMouseButton(1, true, x, y));
    else if (mouse.left.WasPressed())
        raise(EvMouseButton(1, false, x, y));

    glf::KeyboardEvent event;
    for (int i = glf::Keyboard::KeyF1; i < glf::Keyboard::KeyF12; ++i) {
        const glf::SimpleButton& button = keyboard.GetKey(i);
        bool isDown = button.IsDown();
        bool wasReleased = button.WasReleased();
        if (isDown || wasReleased) {
            event.type = wasReleased ? glf::KeyboardEvent::Released : glf::KeyboardEvent::Pressed;
            event.character = 0;
            event.key = i;
            event.modifiers = 0;
            console->onKeyboardEvent(event);
        }
    }
    for (int i = glf::Keyboard::KeyNumpad0; i < glf::Keyboard::KeyNumpad9; ++i) {
        const glf::SimpleButton& button = keyboard.GetKey(i);
        bool isDown = button.IsDown();
        bool wasReleased = button.WasReleased();
        if (isDown || wasReleased) {
            event.type = wasReleased ? glf::KeyboardEvent::Released : glf::KeyboardEvent::Pressed;
            event.character = i - glf::Keyboard::KeyNumpad0 + '0';
            event.key = i;
            event.modifiers = 0;
            console->onKeyboardEvent(event);
        }
    }
    for (int i = '0'; i < '9'; ++i) {
        const glf::SimpleButton& button = keyboard.GetKey(i - '0');
        bool isDown = button.IsDown();
        bool wasReleased = button.WasReleased();
        if (isDown || wasReleased) {
            event.type = wasReleased ? glf::KeyboardEvent::Released : glf::KeyboardEvent::Pressed;
            event.character = i;
            event.key = i - '0';
            event.modifiers = 0;
            console->onKeyboardEvent(event);
        }
    }
    for (int i = glf::Keyboard::KeyA; i < glf::Keyboard::KeyA + 'z' - 'a'; ++i) {
        const glf::SimpleButton& button = keyboard.GetKey(i);
        bool isDown = button.IsDown();
        bool wasReleased = button.WasReleased();
        if (isDown || wasReleased) {
            event.type = wasReleased ? glf::KeyboardEvent::Released : glf::KeyboardEvent::Pressed;
            event.character = i - glf::Keyboard::KeyA + 'a';
            event.key = i;
            event.modifiers = 0;
            console->onKeyboardEvent(event);
        }
    }
    for (int i = glf::Keyboard::KeyRunA; i < glf::Keyboard::KeyRunAEnd; ++i) {
        const glf::SimpleButton& button = keyboard.GetKey(i);
        bool isDown = button.IsDown();
        bool wasReleased = button.WasReleased();
        if (isDown || wasReleased) {
            event.type = wasReleased ? glf::KeyboardEvent::Released : glf::KeyboardEvent::Pressed;
            event.character = i - 40;
            event.key = i;
            event.modifiers = 0;
            console->onKeyboardEvent(event);
        }
    }
    for (int i = glf::Keyboard::KeyRunB; i < glf::Keyboard::KeyRunBEnd; ++i) {
        const glf::SimpleButton& button = keyboard.GetKey(i);
        bool isDown = button.IsDown();
        bool wasReleased = button.WasReleased();
        if (isDown || wasReleased) {
            event.type = wasReleased ? glf::KeyboardEvent::Released : glf::KeyboardEvent::Pressed;
            event.character = i - 63;
            event.key = i;
            event.modifiers = 0;
            console->onKeyboardEvent(event);
        }
    }
    // The loop also visits the key after space, without sending it.
    for (int i = glf::Keyboard::KeySpace; i < glf::Keyboard::KeySpace + 2; ++i) {
        if (i == glf::Keyboard::KeySpace) {
            const glf::SimpleButton& button = keyboard.GetKey(i);
            bool isDown = button.IsDown();
            bool wasReleased = button.WasReleased();
            if (isDown || wasReleased) {
                event.type = wasReleased ? glf::KeyboardEvent::Released : glf::KeyboardEvent::Pressed;
                event.character = i - glf::Keyboard::KeySpace + ' ';
                event.key = i;
                event.modifiers = 0;
                console->onKeyboardEvent(event);
            }
        }
    }
    int keys[8] = {
        69, 68, 67, 66, // numpad * / - +
        39, 37, 38, 36, // left, right, down, up
    };
    for (int i = 0; i < 8; ++i) {
        const glf::SimpleButton& button = keyboard.GetKey(keys[i]);
        bool isDown = button.IsDown();
        bool wasReleased = button.WasReleased();
        if (isDown || wasReleased) {
            event.type = wasReleased ? glf::KeyboardEvent::Released : glf::KeyboardEvent::Pressed;
            event.character = 0;
            event.key = keys[i];
            event.modifiers = 0;
            console->onKeyboardEvent(event);
        }
    }
}
