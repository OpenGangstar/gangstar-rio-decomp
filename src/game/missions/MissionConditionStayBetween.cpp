// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/missions/MissionConditionStayBetween.cpp
// and its gangstar-wch original; layouts and logic follow the Rio bytes.


void operator delete(void *) throw();
void CustomFree(void *memory, int pool);

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLength() const { return __builtin_sqrtf(X * X + Y * Y + Z * Z); }

    T X, Y, Z;
};
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
namespace collada {
class CColladaFactory;
}
}

typedef glitch::core::vector3d<float> Vector3;

struct Rtti {
    enum { CHARACTER = 2 };

    unsigned char unknown_00[0x18];
    unsigned long long kinds; // +0x18
    bool isVehicle;           // +0x20
};

class IEvent;
class EventManager;

class LevelObject {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual ~LevelObject();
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
    virtual Vector3 GetPosition() const; // +0x6c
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
    virtual bool isDead() const; // +0x98

    void showHighlight(int duration);

    unsigned char unknown_04[0x20];
    glitch::scene::ISceneNode *sceneNode; // +0x24
    unsigned char unknown_28[0x24];
    const Rtti *rtti; // +0x4c
};

class Character : public LevelObject {
public:
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void unknown_0c4();
    virtual void unknown_0c8();
    virtual void unknown_0cc();
    virtual void unknown_0d0();
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual void unknown_0f0();
    virtual void unknown_0f4();
    virtual void unknown_0f8();
    virtual void unknown_0fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual LevelObject *getVehicle() const; // +0x140

    unsigned char unknown_050[0x910];
    LevelObject *lastAttacker; // +0x960
};

class Vehicle : public LevelObject {
public:
    Character *getDriver() const { return seatCount > 0 ? *seats : 0; }

    unsigned char unknown_050[0x780];
    int seatCount; // +0x7d0
    unsigned char unknown_7d4[8];
    Character **seats; // +0x7dc
};

class Player : public Character {
public:
    static Player *s_player;
};

class Gauge {
public:
    void setPercentage(float percentage);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void showSpyGauge(bool show);
    bool useSpyBGInSpyGauge();
    static void displayOnMinimap(LevelObject *object, bool display, bool blink);

    unsigned char unknown_00[0xe0];
    Gauge *spyGauge; // +0xe0
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent *event, const EventManager *manager) = 0;
};

class EventManager {
public:
    static EventManager *getInstance();
    void attach(int type, IEventReceiver *receiver);
    void detach(int type, IEventReceiver *receiver);
};

// The part of the standard list that the destructor below inlines.
struct ListNodeBase {
    ListNodeBase *next;
    ListNodeBase *previous;

    void unhook(); // unnamed in retail
};

struct TrackingSpotNode : ListNodeBase {
    LevelObject *object;
};

class TrackingSpotList {
public:
    void remove(LevelObject *object)
    {
        Iterator first = begin();
        Iterator last = end();
        while (first != last) {
            Iterator next = first;
            ++next;
            if (*first == object)
                erase(first);
            first = next;
        }
    }

private:
    struct Iterator {
        explicit Iterator(ListNodeBase *node) : node(node) {}
        LevelObject *&operator*() const { return static_cast<TrackingSpotNode *>(node)->object; }
        Iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const Iterator &other) const { return node != other.node; }

        ListNodeBase *node;
    };

    Iterator begin() { return Iterator(head.next); }
    Iterator end() { return Iterator(&head); }

    void erase(Iterator position)
    {
        position.node->unhook();
        CustomFree(position.node, 0);
    }

    ListNodeBase head;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void RemoveTrackingSpot(LevelObject *object) { trackingSpots.remove(object); }

private:
    unsigned char unknown_00[0xfc];
    TrackingSpotList trackingSpots; // +0xfc
};

class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const = 0;
};

class MissionConditionStayBetween : public IMissionCondition, public IEventReceiver {
public:
    MissionConditionStayBetween(LevelObject *target, float maximum, float minimum);
    virtual ~MissionConditionStayBetween();
    virtual bool evaluate(int elapsed);
    virtual void draw();
    virtual int cause() const;
    virtual void onEvent(const IEvent *event, const EventManager *manager);

private:
    enum {
        CAUSE_TOO_FAR = 0x30de,
        CAUSE_SPOTTED = 0x30df
    };

    LevelObject *target;
    float maximum;
    float minimum;
    int failCause;
    bool eventReceived;
};

MissionConditionStayBetween::MissionConditionStayBetween(LevelObject *target, float maximum, float minimum)
    : target(target), maximum(maximum), minimum(minimum), failCause(-1), eventReceived(false)
{
    CHudManager::getInstance()->useSpyBGInSpyGauge();
    CHudManager::getInstance()->showSpyGauge(true);
    EventManager::getInstance()->attach(16, this);
    this->target->showHighlight(0);
    CHudManager::displayOnMinimap(this->target, true, true);
    MenuMgr::getInstance()->AddTrackingSpot(this->target);
}

MissionConditionStayBetween::~MissionConditionStayBetween()
{
    CHudManager::getInstance()->showSpyGauge(false);
    EventManager::getInstance()->detach(16, this);
    CHudManager::displayOnMinimap(target, false, true);
    MenuMgr::getInstance()->RemoveTrackingSpot(target);
    target->showHighlight(-1);
}

bool MissionConditionStayBetween::evaluate(int)
{
    if (!target->sceneNode)
        return true;
    if (target->isDead() || eventReceived) {
        failCause = CAUSE_SPOTTED;
        return false;
    }

    Player *player = Player::s_player;
    LevelObject *source = player;
    if (player->getVehicle())
        source = player->getVehicle();

    const Vector3 sourcePosition = source->GetPosition();
    const Vector3 targetPosition = target->GetPosition();
    const float distance = (sourcePosition - targetPosition).getLength();
    if (distance > maximum) {
        failCause = CAUSE_TOO_FAR;
        return false;
    }
    if (distance < minimum) {
        failCause = CAUSE_SPOTTED;
        return false;
    }

    LevelObject *attacker;
    if (target->rtti->kinds & Rtti::CHARACTER)
        attacker = static_cast<Character *>(target)->lastAttacker;
    else if (target->rtti->isVehicle && static_cast<Vehicle *>(target)->getDriver())
        attacker = static_cast<Vehicle *>(target)->getDriver()->lastAttacker;
    else
        attacker = 0;
    if (Player::s_player == attacker
        || (Player::s_player->getVehicle() && Player::s_player->getVehicle() == attacker)) {
        failCause = CAUSE_SPOTTED;
        return false;
    }

    CHudManager::getInstance()->spyGauge->setPercentage((distance - minimum) / (maximum - minimum));
    return true;
}

void MissionConditionStayBetween::draw()
{
}

void MissionConditionStayBetween::onEvent(const IEvent *, const EventManager *)
{
}

int MissionConditionStayBetween::cause() const
{
    return failCause;
}
