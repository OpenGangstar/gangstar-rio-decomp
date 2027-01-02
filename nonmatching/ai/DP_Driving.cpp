// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: onKeyboardInput, 3776 of 3776 bytes, 12 of 944 words differ. The only difference is the order of two
// blocks at +0xd5c: retail places the pressed branch of key 38 before that of key 13, here key 13 comes first. GCC
// orders these blocks by frequency; the store of turn that the keys 12 and 13 share has 94 here and must have at most
// 88, the frequency of the branch of key 38.
// With key 13 before key 12 the two blocks are in the order of retail, but then key 13 shares the stores of key 37
// (3768 bytes). More than 10,000 orders of the cases and 25 forms of key 13 did not give both at once.
// The nested tests of helicopter in the keys 12 and 33 and the two tests at the release of key 10 give the branch
// probabilities of retail.
// Round 8 (attempts used up): after the trace of key 12, bbro takes the shared store first (frequency 94), then key 38
// (88). The 94 are the 88 of key 13 plus 6 of the helicopter branch of key 12, whatever the form of key 13 is. A switch
// for the pressed test of key 38 gives 157 and moves it too far up; other forms of the keys 12, 13 and 38 change nothing.
// Round 11 (two sets): bools or inline predicates for "helicopter || airplane", "bike || car || boat" and the pressed
// test, in the keys 12, 13, 33, 36 and 38 or in all. The predicates give this same code or more differences, the bools
// another size. The function uses no library member, so an explicit instance is no option.
// Round 14 (three sets): the 12 words are the branches at +0x558, +0x7bc, +0xd40 and +0xe3c and eight words of the two
// swapped blocks, so they have one cause. Early returns in the keys 12, 13 and 38 (47 forms) give this same code. A
// switch over the event type in key 38 moves its block too far up (133 words). Key 13 before key 12 with five forms of
// key 37 and five of key 13 gives this same code at best ("if (!helicopter) pitch = 0" and then turn = 1).
// Round 23, one attempt (28 forms): the pair "pitch = 0, turn = value" and the whole of key 13 as a member of Vehicle, "used" or not,
// also for the keys 10, 37 and 39: 3,740 to 3,792 bytes, and "used" makes no difference because GCC expands these members early.
// The order of released SSA names, which decides the operands in Boat::UpdatePhysic, is not the cause here: no operand
// differs, and the two blocks are ordered by their frequencies (94 and 88).
// Round 24, two attempts: the pressed test as a predicate. With "return type == Pressed", a conditional expression or a bool it gives
// this same code. With "if (...) return true; return false;" the keys 13, 36, 37 and 39 stay the same, and key 38 (41 words), 10 (41),
// 33 (30) and 12 (100) move further away, also in 30 combinations. The shared store has the 88 of key 13 plus the 6 of key 12, and
// key 38 has the same 88, so no estimate of the pressed test alone can put key 38 first.
// The guards of the keys 32, 33, 37, 39 and 86 as a bool, in both polarities (which matched DP_Jetpacking), give this same code;
// as two separate tests they give this same code or more differences.
// Class views are partial; the key numbers and several field names are uncertain.
// Round 17 (one attempt): -fno-unit-at-a-time, which retail seems to use (see the clones of the Character file), gives
// this same code.
namespace glf {
struct CoreEvent {
    unsigned short type;
    unsigned char unknown_02[14];
};

struct KeyboardEvent : CoreEvent {
    enum { Pressed = 204, Released = 205 };

    int character;
    int key;
};

class Console {
public:
    static void Println(const char *format, ...);
};

class Keyboard;

class InputManager {
public:
    Keyboard &GetKeyboard(unsigned int index);
};

class App {
public:
    InputManager &GetInputMgr();
};
}

class SceneNode {
public:
    virtual void slot00();
    virtual void slot04();
    virtual void slot08();
    virtual void slot0c();
    virtual void slot10();
    virtual void slot14();
    virtual void slot18();
    virtual void slot1c();
    virtual void slot20();
    virtual void slot24();
    virtual void slot28();
    virtual void slot2c();
    virtual void slot30();
    virtual void slot34();
    virtual void slot38();
    virtual void slot3c();
    virtual void slot40();
    virtual void slot44();
    virtual void slot48();
    virtual void slot4c();
    virtual void slot50();
    virtual void setVisible(bool visible);

    bool isVisible() const { return (flags & 0x18) == 0x18; }

private:
    unsigned char unknown_04[244];
    unsigned int flags;
};

class CCarMorphingMesh {
public:
    void setFrontWeight(float weight);
    void setBackWeight(float weight);
};

struct MetaType {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static bool isAirplane(int metatype);
    static int getType(int metatype) { return sGom.metatypes[metatype].type; }

    static GameObjectManager sGom;

private:
    unsigned char unknown_00[16];
    MetaType *metatypes;
};

class Vehicle {
public:
    enum { FLAG_VISIBLE = 2 }; // Uncertain name.

    void repair(bool restart);
    SceneNode *getMesh();

    void setVisibleFlag(bool visible)
    {
        if (visible)
            flags |= FLAG_VISIBLE;
        else
            flags &= ~FLAG_VISIBLE;
    }

    unsigned char unknown_00[8];
    unsigned int flags;
    unsigned char unknown_0c[68];
    int metatype;
    unsigned char unknown_54[52];
    float throttle;  // Uncertain name.
    float turn;      // Uncertain name.
    float pitch;     // Uncertain name.
    float lift;      // Uncertain name.
    unsigned char unknown_98[1332];
    CCarMorphingMesh *morphingMesh;
    unsigned char unknown_5d0[200];
    int minDistance;
    int maxDistance;
    int elevation;
    int lookAtHeight;
    int lookAtDepth;
};

class Player {
public:
    static const unsigned long long STATE_IN_VEHICLE = 0x100ULL;

    SceneNode *getNode() { return node; }
    bool hasState(unsigned long long flag) const { return (state & flag) == flag; }
    bool canControlVehicle() const { return hasState(STATE_IN_VEHICLE) && !controlLock; }

    static Player *s_player;

    unsigned char unknown_000[36];
    SceneNode *node;
    unsigned char unknown_028[1512];
    float steering;     // Uncertain name.
    unsigned char unknown_614[244];
    int controlLock;    // Uncertain name.
    unsigned char unknown_70c[428];
    unsigned long long state;
};

class Race {
public:
    enum { STATE_RUNNING = 2 }; // Uncertain name.

    int getState() const;
};

extern bool race_isInRaceMission;

class StoryManager {
public:
    static StoryManager *getInstance();
    Race *getRace() const { return race; }

private:
    unsigned char unknown_00[8];
    Race *race;
};

class VehicleCamera {
public:
    void setDistance(int distance);
};

class CameraManager {
public:
    static CameraManager *getInstance();

    unsigned char unknown_00[16];
    VehicleCamera *vehicleCamera;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void blink_XPERIA(int element);
};

class Application : public glf::App {
public:
    static Application *GetInstance() { return s_application; }
    bool getPowerAConnected();

    static Application *s_application;
};

class DebugProfile {
public:
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);
};

class DP_Driving : public DebugProfile {
public:
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);

private:
    enum { SELECTION_COUNT = 5 };

    unsigned char unknown_04[8];
    Vehicle *vehicle;
    int selection;
    float frontWeight;
    float backWeight;
};

template <typename T>
static inline T clamp(T value, T low, T high)
{
    if (value > high)
        return high;
    if (value < low)
        return low;
    return value;
}

void DP_Driving::onKeyboardInput(const glf::KeyboardEvent &event)
{
    DebugProfile::onKeyboardInput(event);
    if (!vehicle)
        return;

    // Vehicle type numbers 4 to 7; their meaning is inferred from the controls.
    const bool helicopter = GameObjectManager::getType(vehicle->metatype) == 7;
    const bool airplane = GameObjectManager::isAirplane(vehicle->metatype);
    const int type = GameObjectManager::getType(vehicle->metatype);
    const bool bike = type == 5 || vehicle->metatype == 5;
    const bool car = type == 4;
    const bool boat = type == 6;
    Application::GetInstance()->GetInputMgr().GetKeyboard(0);

    switch (event.key) {
    case 86:
        if (race_isInRaceMission && StoryManager::getInstance()->getRace()
            && StoryManager::getInstance()->getRace()->getState() != Race::STATE_RUNNING)
            return;
        if (!Player::s_player->hasState(Player::STATE_IN_VEHICLE) || Player::s_player->controlLock)
            return;
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (helicopter) {
                vehicle->throttle = -1.0f;
            }
            else {
                vehicle->throttle = -1.0f;
                CHudManager::getInstance()->blink_XPERIA(2);
            }
        } else {
            if (helicopter) {
                vehicle->throttle = 0.0f;
            }
            else {
                vehicle->throttle = 0.0f;
                CHudManager::getInstance()->blink_XPERIA(2);
            }
        }
        break;
    case 75:
        switch (selection) {
        case 0: {
            const int value = vehicle->minDistance - 1;
            glf::Console::Println("\tminDistance: %i\n", value);
            vehicle->minDistance = value;
            CameraManager::getInstance()->vehicleCamera->setDistance(value);
            break;
        }
        case 1: {
            const int value = vehicle->maxDistance - 1;
            glf::Console::Println("\tmaxDistance: %i\n", value);
            vehicle->maxDistance = value;
            CameraManager::getInstance()->vehicleCamera->setDistance(value);
            break;
        }
        case 2: {
            const int value = vehicle->elevation - 1;
            glf::Console::Println("\televation: %i\n", value);
            vehicle->elevation = value;
            break;
        }
        case 3: {
            const int value = vehicle->lookAtHeight - 1;
            glf::Console::Println("\tlookAtHeight: %i\n", value);
            vehicle->lookAtHeight = value;
            break;
        }
        case 4: {
            const int value = vehicle->lookAtDepth - 1;
            glf::Console::Println("\tlookAtDepth: %i\n", value);
            vehicle->lookAtDepth = value;
            break;
        }
        }
        break;
    case 74:
        switch (selection) {
        case 0: {
            const int value = vehicle->minDistance + 1;
            glf::Console::Println("\tminDistance: %i\n", value);
            vehicle->minDistance = value;
            CameraManager::getInstance()->vehicleCamera->setDistance(value);
            break;
        }
        case 1: {
            const int value = vehicle->maxDistance + 1;
            glf::Console::Println("\tmaxDistance: %i\n", value);
            vehicle->maxDistance = value;
            CameraManager::getInstance()->vehicleCamera->setDistance(value);
            break;
        }
        case 2: {
            const int value = vehicle->elevation + 1;
            glf::Console::Println("\televation: %i\n", value);
            vehicle->elevation = value;
            break;
        }
        case 3: {
            const int value = vehicle->lookAtHeight + 1;
            glf::Console::Println("\tlookAtHeight: %i\n", value);
            vehicle->lookAtHeight = value;
            break;
        }
        case 4: {
            const int value = vehicle->lookAtDepth + 1;
            glf::Console::Println("\tlookAtDepth: %i\n", value);
            vehicle->lookAtDepth = value;
            break;
        }
        }
        break;
    case 71:
        glf::Console::Println(" minDistance: %i\n", vehicle->minDistance);
        glf::Console::Println(" maxDistance: %i\n", vehicle->maxDistance);
        glf::Console::Println(" elevation: %i\n", vehicle->elevation);
        glf::Console::Println(" lookAtHeight: %i\n", vehicle->lookAtHeight);
        glf::Console::Println(" lookAtDepth: %i\n", vehicle->lookAtDepth);
        break;
    case 69:
        if (++selection >= SELECTION_COUNT)
            selection = 0;
        switch (selection) {
        case 0:
            glf::Console::Println("ADJUSTING minDistance: %i\n", vehicle->minDistance);
            CameraManager::getInstance()->vehicleCamera->setDistance(vehicle->minDistance);
            break;
        case 1:
            glf::Console::Println("ADJUSTING maxDistance: %i\n", vehicle->maxDistance);
            CameraManager::getInstance()->vehicleCamera->setDistance(vehicle->maxDistance);
            break;
        case 2:
            glf::Console::Println("ADJUSTING elevation: %i\n", vehicle->elevation);
            break;
        case 3:
            glf::Console::Println("ADJUSTING lookAtHeight: %i\n", vehicle->lookAtHeight);
            break;
        case 4:
            glf::Console::Println("ADJUSTING lookAtDepth: %i\n", vehicle->lookAtDepth);
            break;
        }
        break;
    case 68:
        if (--selection < 0)
            selection = SELECTION_COUNT - 1;
        switch (selection) {
        case 0:
            glf::Console::Println("ADJUSTING minDistance: %i\n", vehicle->minDistance);
            CameraManager::getInstance()->vehicleCamera->setDistance(vehicle->minDistance);
            break;
        case 1:
            glf::Console::Println("ADJUSTING maxDistance: %i\n", vehicle->maxDistance);
            CameraManager::getInstance()->vehicleCamera->setDistance(vehicle->maxDistance);
            break;
        case 2:
            glf::Console::Println("ADJUSTING elevation: %i\n", vehicle->elevation);
            break;
        case 3:
            glf::Console::Println("ADJUSTING lookAtHeight: %i\n", vehicle->lookAtHeight);
            break;
        case 4:
            glf::Console::Println("ADJUSTING lookAtDepth: %i\n", vehicle->lookAtDepth);
            break;
        }
        break;
    case 33:
        if (!Player::s_player->hasState(Player::STATE_IN_VEHICLE) || Player::s_player->controlLock)
            return;
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (bike || car || boat) {
                if (!Application::GetInstance()->getPowerAConnected())
                    return;
                vehicle->throttle = -1.0f;
                CHudManager::getInstance()->blink_XPERIA(2);
            }
            else if (helicopter || airplane) {
                if (helicopter)
                    vehicle->turn = -1.0f;
                else
                    vehicle->pitch = -1.0f;
            }
        } else {
            if (bike || car || boat) {
                vehicle->throttle = 0.0f;
                CHudManager::getInstance()->blink_XPERIA(2);
            }
            else if (helicopter || airplane) {
                if (helicopter)
                    vehicle->turn = 0.0f;
                else
                    vehicle->pitch = 0.0f;
            }
        }
        break;
    case 10:
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (!helicopter && !airplane) {
                vehicle->pitch = 0.0f;
                vehicle->turn = -1.0f;
            } else if (helicopter) {
                vehicle->turn = -1.0f;
            } else {
                vehicle->pitch = -1.0f;
            }
        } else {
            if (!helicopter && airplane)
                vehicle->pitch = 0.0f;
            if (helicopter || !airplane)
                vehicle->turn = 0.0f;
        }
        break;
    case 39:
        if (race_isInRaceMission && StoryManager::getInstance()->getRace()
            && StoryManager::getInstance()->getRace()->getState() != Race::STATE_RUNNING)
            return;
        if (!Player::s_player->hasState(Player::STATE_IN_VEHICLE) || Player::s_player->controlLock)
            return;
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (helicopter || airplane) {
                vehicle->pitch = -1.0f;
                break;
            }
            vehicle->pitch = 0.0f;
            vehicle->turn = -1.0f;
        } else {
            if (helicopter || airplane) {
                vehicle->pitch = 0.0f;
            }
            else {
                vehicle->turn = 0.0f;
            }
        }
        break;
    case 38:
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (helicopter) {
                vehicle->lift = -1.0f;
            }
            else if (airplane) {
                vehicle->lift = 1.0f;
            }
        } else {
            if (helicopter || airplane) {
                vehicle->lift = 0.0f;
            }
        }
        break;
    case 37:
        if (race_isInRaceMission && StoryManager::getInstance()->getRace()
            && StoryManager::getInstance()->getRace()->getState() != Race::STATE_RUNNING)
            return;
        if (!Player::s_player->hasState(Player::STATE_IN_VEHICLE) || Player::s_player->controlLock)
            return;
        if (helicopter || airplane) {
            if (event.type == glf::KeyboardEvent::Pressed)
                vehicle->pitch = 1.0f;
            else
                vehicle->pitch = 0.0f;
        } else if (event.type == glf::KeyboardEvent::Pressed) {
            vehicle->pitch = 0.0f;
            vehicle->turn = 1.0f;
        } else {
            vehicle->turn = 0.0f;
        }
        break;
    case 36:
        if (bike || car)
            return;
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (helicopter) {
                vehicle->lift = 1.0f;
            }
            else if (airplane) {
                vehicle->lift = -1.0f;
            }
            else {
                vehicle->throttle = 0.0f;
            }
        } else {
            if (helicopter || airplane) {
                vehicle->lift = 0.0f;
            }
            else {
                vehicle->throttle = 0.0f;
            }
        }
        break;
    case 32:
        if (race_isInRaceMission && StoryManager::getInstance()->getRace()
            && StoryManager::getInstance()->getRace()->getState() != Race::STATE_RUNNING)
            return;
        if (!Player::s_player->hasState(Player::STATE_IN_VEHICLE) || Player::s_player->controlLock)
            return;
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (helicopter) {
                vehicle->throttle = 1.0f;
            }
            else {
                vehicle->throttle = 1.0f;
                CHudManager::getInstance()->blink_XPERIA(2);
            }
        } else {
            if (helicopter) {
                vehicle->throttle = 0.0f;
            }
            else {
                vehicle->throttle = 0.0f;
                CHudManager::getInstance()->blink_XPERIA(2);
            }
        }
        break;
    case 18:
        vehicle->getMesh()->setVisible(!vehicle->getMesh()->isVisible());
        vehicle->setVisibleFlag(vehicle->getMesh()->isVisible());
        Player::s_player->getNode()->setVisible(true);
        break;
    case 12:
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (bike || car || boat) {
                if (!Application::GetInstance()->getPowerAConnected())
                    return;
                vehicle->throttle = 1.0f;
                CHudManager::getInstance()->blink_XPERIA(2);
            }
            else if (helicopter) {
                vehicle->turn = 1.0f;
            }
            else if (airplane) {
                vehicle->pitch = 1.0f;
            }
        } else {
            if (bike || car || boat) {
                if (!Application::GetInstance()->getPowerAConnected())
                    return;
                vehicle->throttle = 0.0f;
                CHudManager::getInstance()->blink_XPERIA(2);
            }
            else if (helicopter || airplane) {
                if (helicopter)
                    vehicle->turn = 0.0f;
                else
                    vehicle->pitch = 0.0f;
            }
        }
        break;
    case 64:
        Player::s_player->steering += 0.1f;
        Player::s_player->steering = clamp(Player::s_player->steering, -1.0f, 1.0f);
        break;
    case 13:
        if (event.type == glf::KeyboardEvent::Pressed) {
            if (helicopter) {
                vehicle->turn = 1.0f;
            } else {
                vehicle->pitch = 0.0f;
                vehicle->turn = 1.0f;
            }
        } else {
            if (helicopter) {
                vehicle->turn = 0.0f;
            }
            else {
                vehicle->turn = 0.0f;
            }
        }
        break;
    case 58:
        Player::s_player->steering -= 0.1f;
        Player::s_player->steering = clamp(Player::s_player->steering, -1.0f, 1.0f);
        break;
    case 61:
        Player::s_player->steering = 0.0f;
        break;
    case 5:
        backWeight += 0.05f;
        if (backWeight > 1.0f)
            backWeight = 1.0f;
        vehicle->morphingMesh->setBackWeight(backWeight);
        break;
    case 4:
        backWeight -= 0.05f;
        if (backWeight < 0.0f)
            backWeight = 0.0f;
        vehicle->morphingMesh->setBackWeight(backWeight);
        break;
    case 3:
        frontWeight += 0.05f;
        if (frontWeight > 1.0f)
            frontWeight = 1.0f;
        vehicle->morphingMesh->setFrontWeight(frontWeight);
        break;
    case 2:
        frontWeight -= 0.05f;
        if (frontWeight < 0.0f)
            frontWeight = 0.0f;
        vehicle->morphingMesh->setFrontWeight(frontWeight);
        break;
    case 1:
        vehicle->repair(false);
        break;
    }
}
