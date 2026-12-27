// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::OnEvent. Event numbers are those of the retail comparisons; member names are
// inferred from their use and unknown_ members are named after their offset.

namespace glf {

struct CoreEvent {
    unsigned short type;
    int state;
    unsigned char unknown_08[8];
    int code;
    union {
        int value;
        struct {
            short x;
            short y;
        };
    };
    union {
        int modifiers;
        float wheel;
    };
};

struct DisplayEvent : public CoreEvent {
};

class EventReceiver {
public:
    virtual ~EventReceiver();
    virtual bool OnEvent(const CoreEvent &event);
};

class Mutex {
public:
    void Unlock();
};

class App {
public:
    virtual ~App();

private:
    unsigned char unknown_00004[96916];
};

}

namespace glitch {

namespace video {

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
    virtual void setOption(int option, bool enabled);

    bool getOption(int option) const { return (m_options & option) != 0; }

private:
    unsigned char unknown_04[116];
    int m_options;
};

}

struct IDevice {
    unsigned char unknown_00[8];
    video::IVideoDriver *videoDriver;
};

}

class IEvent {
public:
    IEvent(int id) : m_id(id) {}
    virtual ~IEvent() {}
    virtual const char *getName() const; // Name unknown; keeps the vtable in its own file.

private:
    int m_id;
};

class EvKeyboard : public IEvent {
public:
    EvKeyboard(int key, int character, bool pressed, bool control, bool shift)
        : IEvent(0), m_key(key), m_character(character), m_pressed(pressed), m_control(control), m_shift(shift),
          unknown_13(false)
    {
    }
    virtual ~EvKeyboard() {}
    virtual const char *getName() const;

private:
    int m_key;
    int m_character;
    bool m_pressed;
    bool m_control;
    bool m_shift;
    bool unknown_13;
};

class EvMouseButton : public IEvent {
public:
    EvMouseButton(int button, bool pressed, short x, short y)
        : IEvent(2), m_button(button), m_pressed(pressed), m_x(x), m_y(y)
    {
    }
    virtual ~EvMouseButton() {}
    virtual const char *getName() const;

private:
    int m_button;
    bool m_pressed;
    short m_x;
    short m_y;
};

class EvMouseWheel : public IEvent {
public:
    EvMouseWheel(int delta) : IEvent(3), m_delta(delta) {}
    virtual ~EvMouseWheel() {}
    virtual const char *getName() const;

private:
    int m_delta;
};

class EventManager {
public:
    static EventManager *getInstance();
    void raise(const IEvent &event);
};

class TouchScreenBase {
public:
    bool OnEvent(const glf::CoreEvent &event);
};

class AccelerometerBase {
public:
    bool OnEvent(const glf::CoreEvent &event);
};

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

typedef List<glf::EventReceiver *> ReceiverList;

extern bool g_AllowDualScreen;
extern glf::Mutex gCreateImageMutex;

class Application : public glf::App {
public:
    bool OnEvent(const glf::CoreEvent &event);
    bool OnEventDisplay(const glf::DisplayEvent &event);
    void SetGameOrientation(int orientation);
    void HandleLowMemory();
    void onAppEnteredBackground();
    void suspendGame();
    void resumeGame();
    void cleanPressedGamePadBtn(int button);
    void cleanReleasedGamePadBtn(int button);
    void pressGamePadBtn(int button);
    void releaseGamePadBtn(int button);

private:
    unsigned char unknown_17a98[28];
    ReceiverList m_receivers;
    glitch::IDevice *m_device;
    unsigned char unknown_17ac0[20];
    TouchScreenBase *m_touchScreen;
    AccelerometerBase *m_accelerometer;
};

bool Application::OnEvent(const glf::CoreEvent &event)
{
    if (event.type == 102 && g_AllowDualScreen)
        return OnEventDisplay(static_cast<const glf::DisplayEvent &>(event));
    if (!m_device)
        return false;

    bool handled = false;
    for (ReceiverList::iterator receiver = m_receivers.begin(); receiver != m_receivers.end(); ++receiver)
        handled |= (*receiver)->OnEvent(event);

    if (event.type == 204 || event.type == 205) {
        if (event.code == 98 && event.type == 204) {
            glitch::video::IVideoDriver *driver = m_device->videoDriver;
            driver->setOption(2, !driver->getOption(2));
        }
        EventManager::getInstance()->raise(EvKeyboard(event.code, event.value, event.type == 204,
                                                      (event.modifiers & 4) != 0, (event.modifiers & 1) != 0));
        if (event.type == 204) {
            cleanReleasedGamePadBtn(event.value);
            pressGamePadBtn(event.value);
        } else if (event.type == 205) {
            cleanPressedGamePadBtn(event.value);
            releaseGamePadBtn(event.value);
        }
        return true;
    } else if (event.type >= 200 && event.type <= 203) {
        switch (event.type) {
        case 201:
            if (event.code == 1)
                break;
        case 200:
            EventManager::getInstance()->raise(EvMouseButton(1, event.type == 200, event.x, event.y));
            break;
        case 203:
            EventManager::getInstance()->raise(EvMouseWheel(static_cast<int>(event.wheel)));
            break;
        }
        return true;
    } else if (event.type == 100) {
        if (event.state == 2)
            SetGameOrientation(4);
        else if (event.state == 3)
            SetGameOrientation(8);
        return true;
    } else if (event.type == 101) {
        switch (event.state) {
        case 1:
            resumeGame();
            break;
        case 2:
            suspendGame();
            break;
        case 4:
            onAppEnteredBackground();
            break;
        case 5:
            gCreateImageMutex.Unlock();
            break;
        case 6:
            HandleLowMemory();
            break;
        }
        return true;
    } else if (event.type == 214 || event.type == 216 || event.type == 215 || event.type == 220 || event.type == 222
               || event.type == 221 || event.type == 217 || event.type == 219 || event.type == 218) {
        if (m_touchScreen) {
            m_touchScreen->OnEvent(event);
            return true;
        }
    } else if (event.type == 212) {
        m_accelerometer->OnEvent(event);
        return true;
    }
    return handled;
}
