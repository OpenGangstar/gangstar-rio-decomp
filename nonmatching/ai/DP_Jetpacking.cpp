// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Every case of onKeyboardInput() is present and the size agrees (2424 bytes), but the order of the
// switch blocks differs from retail. The keys 36 and 86 need their own copy of the call: GCC merges
// the copies, but the summed frequencies then place the blocks of 26, 12 and 33 as in retail. The
// remaining blocks have equal frequencies and their order follows from the order of the switch
// edges. Up to five more empty cases were simulated and none gives the order of retail.
//
// A random search over the order of the case groups in the source did not help either.
// Order of the blocks with equal frequency in retail: 1, 3, 2, 69, 68, 74, 29, 71, 4, 58, 39, 75, 5, 18, 14, 37, 61.
// Order here: 1, 71, 69, 61, 5, 68, 29, 74, 4, 75, 18, 14, 39, 37, 58, 3, 2.
// Round 8: 50 variants with shared or own copies of the calls for 12/36 and 33/38/86 and with one empty case. None has
// more than the block of key 1 in its place. Two copies among 33, 38 and 86 and an own copy for 36 are needed for the
// start 26, 12, 33, 1. All six attempts are used.
// Round 10: two attempts, 15 and 24 variants, 311 words differ now (318 before). Optimization flags do not change the
// order. The order of the copies for 12/36 and 33/38/86 in the source does, because it decides which copy survives.
// A simulation of the heap of the block reordering pass gives the order of two compiled variants exactly: an edge
// that a merge removes is replaced by the last edge of the switch. Searching it with every choice of the copies and up
// to three vanished empty cases gives at most 11 of the 16 neighbours of retail, so retail has another reason.
// The order that is listed above as "here" is that of the earlier source.
// Round 15, one attempt: the order of the keys in the draft of DP_Driving, by value and rotated. Nearly all orders give one of
// three results; the order here is among the best. Only the order of the shared calls matters.
// Round 16, four attempts. Retail's case bodies by address: 32, 64, 26, 12+36, second test of the guard (+0x26c), 33+38+86,
// 1, 3, 2, 69, 68, 74, 29, 71, 4, 58, 39, 75, 5, 18, 14, 37, 61. The source in this order changes nothing: the order of
// the groups, return instead of break, and empty cases have no effect, because GCC sorts the labels and drops empty ones.
// Only the copies of the shared calls matter. The place of the guard's second test suggests that 33, 38 and 86 share one
// group of labels in retail: separate copies add their frequencies, and their block then comes before that test. With one
// group the test is in its place, but the size is 2420 and the blocks of equal frequency have another wrong order.
// Sections of 500 retail bytes, compared after aligning the instructions and without branch targets,
// where literal words count as different:
//   +0x0 to +0x1f4: exact
//   +0x1f4 to +0x978: different

namespace glf {
// Partial layout; the names are inferred.
class KeyboardEvent {
public:
    enum { KEY_DOWN = 204, KEY_UP = 205 };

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

class DebugProfile {
public:
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);
    virtual void draw(glitch::video::IVideoDriver *driver);
    virtual void draw2D(glitch::video::IVideoDriver *driver);

private:
    bool active;
    const char *name;
};

// Partial interface; only the slot that is called has a name, which is inferred.
class SceneNode {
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
    virtual void setVisible(bool visible);
    bool isVisible() const { return (flags & 0x18) == 0x18; }

    unsigned char unknown_data[244];
    unsigned int flags;
};

class CCarMorphingMesh {
public:
    void setFrontWeight(float weight);
    void setBackWeight(float weight);
};

class LevelObject {
public:
    enum { FLAG_VISIBLE = 0x2 }; // Meaning inferred.

    unsigned char unknown_00[8];
    unsigned int flags;
    unsigned char unknown_0c[68];
    int metatype;
};

class Vehicle : public LevelObject {
public:
    void repair(bool unknown);
    SceneNode *getMesh();

    unsigned char unknown_54[56];
    float unknown_8c;
    unsigned char unknown_90[1340];
    CCarMorphingMesh *morphingMesh;
    unsigned char unknown_5d0[200];
    // The distances of the vehicle camera; the names follow the console output.
    int minDistance;
    int maxDistance;
    int elevation;
    int lookAtHeight;
    int lookAtDepth;
};

class Jetpack : public Vehicle {
public:
    void move(float direction, float intensity);
    void boost(float intensity);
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

// Partial interface; only the slot that is called is modelled.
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
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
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
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual void unknown_164();
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void unknown_178();
    virtual void unknown_17c();
    virtual void unknown_180();
    virtual void unknown_184();
    virtual void unknown_188();
    virtual void unknown_18c();
    virtual void unknown_190();
    virtual void unknown_194();
    virtual void unknown_198();
    virtual void unknown_19c();
    virtual void unknown_1a0();
    virtual void unknown_1a4();
    virtual void unknown_1a8();
    virtual void unknown_1ac();
    virtual void unknown_1b0();
    virtual void unknown_1b4();
    virtual void unknown_1b8();
    virtual void unknown_1bc();
    virtual void unknown_1c0();
    virtual void unknown_1c4();
    virtual void unknown_1c8();
    virtual void unknown_1cc();
    virtual void unknown_1d0();
    virtual void unknown_1d4();
    virtual void unknown_1d8();
    virtual void unknown_1dc();
    virtual void unknown_1e0();
    virtual void unknown_1e4();
    virtual void unknown_1e8(int first, int second);

    static Player *s_player;

    unsigned char unknown_data[32];
    SceneNode *sceneNode;
    unsigned char unknown_data2[1512];
    float unknown_610;
};

class CControlManager {
public:
    LevelObject *getTarget() const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97012];
    CControlManager *controlManager;
};

class GameObjectManager {
public:
    static bool isJetpack(int metatype);
};

// Debug controls for flying the jetpack with the keyboard.
class DP_Jetpacking : public DebugProfile {
public:
    virtual void activate();
    virtual void deactivate();
    virtual void showHelp();

    virtual void onKeyboardInput(const glf::KeyboardEvent &event)
    {
        static bool m_left;
        static bool m_right;
        static bool m_forward;
        static bool m_backward;

        DebugProfile::onKeyboardInput(event);
        if (!jetpack && jetpack->metatype != JETPACK_METATYPE)
            return;
        switch (event.key) {
        case 26:
            if (event.type == glf::KeyboardEvent::KEY_DOWN)
                jetpack->unknown_8c = -1.0f;
            else
                jetpack->unknown_8c = 0.0f;
        case 12:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 0, m_forward, m_left, m_right);
            break;
        case 36:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 0, m_forward, m_left, m_right);
            break;
        case 86:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 3.1415927f, m_backward, m_right, m_left);
            break;
        case 33:
        case 38:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 3.1415927f, m_backward, m_right, m_left);
            break;
        case 37:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, -1.5707964f, m_right, m_forward, m_backward);
            break;
        case 39:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 1.5707964f, m_left, m_backward, m_forward);
            break;
        case 32:
            if (jetpack->metatype == JETPACK_METATYPE)
                jetpack->boost(1.0f);
        case 64:
            Player::s_player->unknown_610 += 0.1f;
            Player::s_player->unknown_610 = clamp(Player::s_player->unknown_610);
            break;
        case 58:
            Player::s_player->unknown_610 -= 0.1f;
            Player::s_player->unknown_610 = clamp(Player::s_player->unknown_610);
            break;
        case 61:
            Player::s_player->unknown_610 = 0;
            break;
        case 14:
            if (event.type == glf::KeyboardEvent::KEY_UP)
                Player::s_player->unknown_1e8(1, 0);
            break;
        case 18: {
            jetpack->getMesh()->setVisible(!jetpack->getMesh()->isVisible());
            Jetpack *object = jetpack;
            if (object->getMesh()->isVisible())
                object->flags |= LevelObject::FLAG_VISIBLE;
            else
                object->flags &= ~LevelObject::FLAG_VISIBLE;
            Player::s_player->sceneNode->setVisible(true);
            break;
        }
        case 1:
            jetpack->repair(false);
            break;
        case 3:
            frontWeight += 0.05f;
            if (frontWeight > 1.0f)
                frontWeight = 1.0f;
            jetpack->morphingMesh->setFrontWeight(frontWeight);
            break;
        case 2:
            frontWeight -= 0.05f;
            if (frontWeight < 0.0f)
                frontWeight = 0.0f;
            jetpack->morphingMesh->setFrontWeight(frontWeight);
            break;
        case 5:
            backWeight += 0.05f;
            if (backWeight > 1.0f)
                backWeight = 1.0f;
            jetpack->morphingMesh->setBackWeight(backWeight);
            break;
        case 4:
            backWeight -= 0.05f;
            if (backWeight < 0.0f)
                backWeight = 0.0f;
            jetpack->morphingMesh->setBackWeight(backWeight);
            break;
        case 69:
            ++setting;
            if (setting >= SETTING_COUNT)
                setting = 0;
            switch (setting) {
            case 0:
                glf::Console::Println("ADJUSTING minDistance: %i\n", jetpack->minDistance);
                CameraManager::getInstance()->vehicleCamera->setDistance(jetpack->minDistance);
                break;
            case 1:
                glf::Console::Println("ADJUSTING maxDistance: %i\n", jetpack->maxDistance);
                CameraManager::getInstance()->vehicleCamera->setDistance(jetpack->maxDistance);
                break;
            case 2:
                glf::Console::Println("ADJUSTING elevation: %i\n", jetpack->elevation);
                break;
            case 3:
                glf::Console::Println("ADJUSTING lookAtHeight: %i\n", jetpack->lookAtHeight);
                break;
            case 4:
                glf::Console::Println("ADJUSTING lookAtDepth: %i\n", jetpack->lookAtDepth);
                break;
            }
            break;
        case 68:
            --setting;
            if (setting < 0)
                setting = SETTING_COUNT - 1;
            switch (setting) {
            case 0:
                glf::Console::Println("ADJUSTING minDistance: %i\n", jetpack->minDistance);
                CameraManager::getInstance()->vehicleCamera->setDistance(jetpack->minDistance);
                break;
            case 1:
                glf::Console::Println("ADJUSTING maxDistance: %i\n", jetpack->maxDistance);
                CameraManager::getInstance()->vehicleCamera->setDistance(jetpack->maxDistance);
                break;
            case 2:
                glf::Console::Println("ADJUSTING elevation: %i\n", jetpack->elevation);
                break;
            case 3:
                glf::Console::Println("ADJUSTING lookAtHeight: %i\n", jetpack->lookAtHeight);
                break;
            case 4:
                glf::Console::Println("ADJUSTING lookAtDepth: %i\n", jetpack->lookAtDepth);
                break;
            }
            break;
        case 74:
            switch (setting) {
            case 0: {
                const int value = jetpack->minDistance + 1;
                glf::Console::Println("\tminDistance: %i\n", value);
                jetpack->minDistance = value;
                CameraManager::getInstance()->vehicleCamera->setDistance(value);
                break;
            }
            case 1: {
                const int value = jetpack->maxDistance + 1;
                glf::Console::Println("\tmaxDistance: %i\n", value);
                jetpack->maxDistance = value;
                CameraManager::getInstance()->vehicleCamera->setDistance(value);
                break;
            }
            case 2: {
                const int value = jetpack->elevation + 1;
                glf::Console::Println("\televation: %i\n", value);
                jetpack->elevation = value;
                break;
            }
            case 3: {
                const int value = jetpack->lookAtHeight + 1;
                glf::Console::Println("\tlookAtHeight: %i\n", value);
                jetpack->lookAtHeight = value;
                break;
            }
            case 4: {
                const int value = jetpack->lookAtDepth + 1;
                glf::Console::Println("\tlookAtDepth: %i\n", value);
                jetpack->lookAtDepth = value;
                break;
            }
            }
            break;
        case 75:
            switch (setting) {
            case 0: {
                const int value = jetpack->minDistance - 1;
                glf::Console::Println("\tminDistance: %i\n", value);
                jetpack->minDistance = value;
                CameraManager::getInstance()->vehicleCamera->setDistance(value);
                break;
            }
            case 1: {
                const int value = jetpack->maxDistance - 1;
                glf::Console::Println("\tmaxDistance: %i\n", value);
                jetpack->maxDistance = value;
                CameraManager::getInstance()->vehicleCamera->setDistance(value);
                break;
            }
            case 2: {
                const int value = jetpack->elevation - 1;
                glf::Console::Println("\televation: %i\n", value);
                jetpack->elevation = value;
                break;
            }
            case 3: {
                const int value = jetpack->lookAtHeight - 1;
                glf::Console::Println("\tlookAtHeight: %i\n", value);
                jetpack->lookAtHeight = value;
                break;
            }
            case 4: {
                const int value = jetpack->lookAtDepth - 1;
                glf::Console::Println("\tlookAtDepth: %i\n", value);
                jetpack->lookAtDepth = value;
                break;
            }
            }
            break;
        case 29:
            glf::Console::Println("blaaaah\n");
            break;
        case 71:
            glf::Console::Println(" minDistance: %i\n", jetpack->minDistance);
            glf::Console::Println(" maxDistance: %i\n", jetpack->maxDistance);
            glf::Console::Println(" elevation: %i\n", jetpack->elevation);
            glf::Console::Println(" lookAtHeight: %i\n", jetpack->lookAtHeight);
            glf::Console::Println(" lookAtDepth: %i\n", jetpack->lookAtDepth);
            break;
        }
    }

    __attribute__((used)) void steer(bool active, float direction, bool &steering, bool left, bool right)
    {
        static float intensity;
        if (active) {
            if (left)
                direction += 0.7853982f; // A quarter of pi.
            else if (right)
                direction -= 0.7853982f;
            jetpack->move(direction, intensity);
            intensity += 0.01f;
            steering = true;
        } else {
            steering = false;
            intensity = 0;
        }
    }

private:
    enum { JETPACK_METATYPE = 285, SETTING_COUNT = 5 };

    static float clamp(float value) { return value > 1.0f ? 1.0f : value < -1.0f ? -1.0f : value; }

    Jetpack *jetpack;
    int setting; // The camera setting that the keys change.
    float frontWeight;
    float backWeight;
};

void DP_Jetpacking::activate()
{
    LevelObject *target = Application::s_application->controlManager->getTarget();
    if (target && GameObjectManager::isJetpack(target->metatype))
        jetpack = static_cast<Jetpack *>(target);
    setting = -1;
    DebugProfile::activate();
}

void DP_Jetpacking::deactivate()
{
    jetpack = 0;
    DebugProfile::deactivate();
}

void DP_Jetpacking::showHelp()
{
    DebugProfile::showHelp();
}
