// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The two equal calls of steer() for 12 and 36, and those for 33 and for 38 and 86, are needed: GCC merges each pair, but
// the summed block frequencies decide the order of the switch blocks. The guard of onKeyboardInput() is a bool for the
// same reason: its branch then has a lower frequency behind it than "if (!jetpack && ...) return".
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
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

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}
namespace glitch {
namespace core {
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class SRenderTree;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
}

// Partial interface.
class SceneNode {
public:
    virtual void serializeAttributes(glitch::io::IAttributes *, glitch::io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(glitch::io::IAttributes *, glitch::io::SAttributeReadWriteOptions *);
    virtual ~SceneNode();
    virtual void onRegisterSceneNode(const void *);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *);
    virtual void renderCompile(void *pass);
    virtual void getRenderTree(glitch::scene::SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(
        const std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > &);
    virtual void getBoundingBox() const;
    virtual glitch::core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *, glitch::core::aabbox3d<float> &) const;
    virtual const glitch::core::CMatrix4<float> &getAbsoluteTransformation() const;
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

class AIController;
class BoundingBox;
class Character;
class Rtti;
class Vector3;
class Weapon;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

// Partial interface.
class Player {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual bool takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int damage);
    virtual int damageAbsorbtion(int damage);
    virtual void notifyAttacked(LevelObject *attacker);
    virtual void addHealth(int amount, bool raiseMaximum);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float x, float y);
    virtual bool isTargetable();
    virtual bool canDetect(LevelObject *object);
    virtual float getThreatFactor(LevelObject *object);
    virtual void openVehicleDoor(Vehicle *car);
    virtual void closeVehicleDoor(Vehicle *car);
    virtual void forceVehicleDoor(Vehicle *target, int door);
    virtual void startEnterVehicle(Vehicle *vehicle, int door);
    virtual void endEnterVehicle(Vehicle *vehicle, int door);
    virtual void startExitVehicle(Vehicle *vehicle);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle *vehicle);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle *vehicle);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void endThrowOutOfVehicle(Vehicle *vehicle, int door);
    virtual void startPushOutOfVehicle(Vehicle *car, int);
    virtual void endPushOutOfVehicle(Vehicle *, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle *vehicle, bool driving);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool unknown1, Vehicle *vehicle, bool unknown2);
    virtual void triggerExitVehicle(bool first, bool second);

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
        const bool invalid = !jetpack && jetpack->metatype != JETPACK_METATYPE;
        if (invalid)
            return;
        switch (event.key) {
        case 32:
            if (jetpack->metatype == JETPACK_METATYPE)
                jetpack->boost(1.0f);
        case 64:
            Player::s_player->unknown_610 += 0.1f;
            Player::s_player->unknown_610 = clamp(Player::s_player->unknown_610);
            break;
        case 26:
            if (event.type == glf::KeyboardEvent::KEY_DOWN)
                jetpack->unknown_8c = -1.0f;
            else
                jetpack->unknown_8c = 0.0f;
            // Retail continues with the forward key.
        case 12:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 0, m_forward, m_left, m_right);
            break;
        case 36:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 0, m_forward, m_left, m_right);
            break;
        case 33:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 3.1415927f, m_backward, m_right, m_left);
            break;
        case 38:
        case 86:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 3.1415927f, m_backward, m_right, m_left);
            break;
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
        case 4:
            backWeight -= 0.05f;
            if (backWeight < 0.0f)
                backWeight = 0.0f;
            jetpack->morphingMesh->setBackWeight(backWeight);
            break;
        case 58:
            Player::s_player->unknown_610 -= 0.1f;
            Player::s_player->unknown_610 = clamp(Player::s_player->unknown_610);
            break;
        case 39:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, 1.5707964f, m_left, m_backward, m_forward);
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
        case 5:
            backWeight += 0.05f;
            if (backWeight > 1.0f)
                backWeight = 1.0f;
            jetpack->morphingMesh->setBackWeight(backWeight);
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
        case 14:
            if (event.type == glf::KeyboardEvent::KEY_UP)
                Player::s_player->triggerExitVehicle(1, 0);
            break;
        case 37:
            steer(event.type == glf::KeyboardEvent::KEY_DOWN, -1.5707964f, m_right, m_forward, m_backward);
            break;
        case 61:
            Player::s_player->unknown_610 = 0;
            break;
        }
    }

    // "used" stands for the out-of-line copy that retail has; onKeyboardInput() calls it.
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
