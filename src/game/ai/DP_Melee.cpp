// FLAGS: -fno-strict-aliasing
namespace glf {
struct KeyboardEvent {
    enum { KEY_PRESSED = 205 }; // inferred from its use as an event type

    unsigned short type;
    unsigned char unknown_02[18];
    int key;
};
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
};
}
namespace video {
class IVideoDriver;
}
}

class FollowCamera {
public:
    enum eFollowMode { FollowMode_0, FollowMode_1 };
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void setFollowMode(FollowCamera::eFollowMode mode);
};

class Character {
public:
    void setDestination(const glitch::core::vector3d<float> &destination, int unknown_1,
                        bool unknown_2, bool unknown_3, bool unknown_4);
};

class SpawnPoint {
public:
    static Character *spawn(int id);
};

class Player {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual glitch::core::vector3d<float> getPosition() const;

    static Player *s_player;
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

class DP_Melee : public DebugProfile {
public:
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);

private:
    Character *opponent;
};

void DP_Melee::showHelp()
{
    DebugProfile::showHelp();
}

void DP_Melee::onKeyboardInput(const glf::KeyboardEvent &event)
{
    DebugProfile::onKeyboardInput(event);
    switch (event.key) {
    case 1:
        if (event.type == glf::KeyboardEvent::KEY_PRESSED)
            opponent = SpawnPoint::spawn(6);
        break;
    case 2:
        if (event.type == glf::KeyboardEvent::KEY_PRESSED)
            SpawnPoint::spawn(296);
        break;
    case 3:
        if (opponent && event.type == glf::KeyboardEvent::KEY_PRESSED)
            opponent->setDestination(Player::s_player->getPosition(), 100, true, false, false);
        break;
    case 4:
        CameraManager::getInstance()->setFollowMode(FollowCamera::FollowMode_0);
        break;
    case 5:
        CameraManager::getInstance()->setFollowMode(FollowCamera::FollowMode_1);
        break;
    }
}
