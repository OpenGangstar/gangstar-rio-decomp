// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::checkInteractionProximity. The class views are partial; unknown slots follow the retail vtables and most
// member names are inferred.
template <class T>
class GameAllocator {
};

namespace std {
// Only what this file needs.
template <class T, class Allocator>
class vector {
public:
    const T *begin() const { return first; }
    const T *end() const { return last; }
    const T &operator[](unsigned int index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};
}
}

class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual unsigned int getTime();
    virtual unsigned int getVirtualTime();
};

struct Device {
    unsigned char unknown_00[28];
    ITimer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    static unsigned int getTime();

    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

class LevelObject {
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

    void showHighlight(int highlight);
};

struct Interaction {
    LevelObject *object;
    unsigned char unknown_04[8];
    int highlight;
    int text;
    float range;
};

class Player : public LevelObject {
public:
    static Player *s_player;

    unsigned char unknown_004[3276];
    const Interaction *interaction; // +0xcd0
};

class GameObjectManager {
public:
    const std::vector<Interaction, GameAllocator<Interaction> > &GetInteractions() const;

    static GameObjectManager sGom;
};

class InGameTextLayout {
public:
    void setInGameTextDialog(int text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *inGameText;
};

class GS3DStuff {
public:
    static void checkInteractionProximity();

private:
    static unsigned int virtualNow() { return Application::GetInstance()->device->timer->getVirtualTime(); }
};

// Offers the nearest interaction within reach of the player, at most four times per second.
void GS3DStuff::checkInteractionProximity()
{
    static unsigned int s_lastCheck = Application::getTime();
    if (virtualNow() < s_lastCheck + 250)
        return;
    s_lastCheck = virtualNow();

    const glitch::core::vector3d<float> playerPosition = Player::s_player->getPosition();
    const std::vector<Interaction, GameAllocator<Interaction> > &interactions =
        GameObjectManager::sGom.GetInteractions();
    const Interaction *nearest = 0;
    float nearestDistance = 1e27f;
    // Counting from the iterators instead of calling size() gives the operand order of the loop comparison.
    for (int i = 0; static_cast<unsigned int>(interactions.end() - interactions.begin()) > static_cast<unsigned int>(i); ++i) {
        const float distance = (playerPosition - interactions[i].object->getPosition()).getLengthSQ();
        if (interactions[i].range > distance && nearestDistance > distance) {
            nearest = &interactions[i];
            nearestDistance = distance;
        }
    }
    const Interaction *current = Player::s_player->interaction;
    if (nearest == current)
        return;
    if (Player::s_player->interaction) {
        Player::s_player->interaction->object->showHighlight(-1);
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->setInGameTextDialog(-1);
    }
    Player::s_player->interaction = nearest;
    if (nearest) {
        nearest->object->showHighlight(nearest->highlight);
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->setInGameTextDialog(nearest->text);
    }
}
