// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from Miami Vindication's DebugConsole.cpp. Rio adds the keys C, X, W, E, F, H and N and the hardware buttons.
// The class views below are partial. The key names are inferred from the order of the key numbers.
#include "../characters/Player.h"

namespace glf {
struct KeyboardEvent {
    enum { Pressed = 204, Released = 205 };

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
class CVertexStreams : public ReferenceCounter {
public:
    ~CVertexStreams();
    unsigned int getVertexCount() const { return vertexCount; }

private:
    unsigned char unknown_04[4];
    unsigned int vertexCount;
};

inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    // The switch and the explicit destructor call are inferred; they give retail's order of blocks.
    switch (streams->drop()) {
    case true:
        streams->~CVertexStreams();
        operator delete(const_cast<CVertexStreams *>(streams));
        break;
    default:
        break;
    }
}
}

namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    enum { PrimitiveTriangles = 6 };

    boost::intrusive_ptr<const video::CVertexStreams> getVertexStreams() const { return vertexStreams; }

    const video::CVertexStreams *vertexStreams;
    unsigned char unknown_0c[8];
    int indexCount;
    unsigned char unknown_18[10];
    unsigned short primitiveType;
};

class IMesh : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual unsigned int getMeshBufferCount() const;
    virtual boost::intrusive_ptr<CMeshBuffer> getMeshBuffer(unsigned int index) const;
};

class CMeshSceneNode : public ISceneNode {
public:
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual boost::intrusive_ptr<IMesh> getMesh();
};
}
}

class Weapon {
public:
    bool isMelee() const;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    bool hasGrenade(Character *owner);
    void toggleFullList(WeaponInfos &infos);
};

class IEvent {
public:
    IEvent(int id) : id(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int id;
};

class EvVirtualButton : public IEvent {
public:
    enum eAction { ActionPressed, ActionHeld, ActionReleased }; // The names are inferred.

    EvVirtualButton(int action, int button, int value = -1)
        : IEvent(13), action(action), button(button), value(value), unknown_14(0)
    {
    }
    virtual ~EvVirtualButton() {}
    virtual int getEventID() const;

private:
    int action;
    int button;
    int value;
    int unknown_14;
};

class EventManager {
public:
    static EventManager *getInstance();
    void raise(const IEvent &event);
};

class HudScreen {
public:
    unsigned char unknown_00[106];
    bool isAttackPressed; // The name is inferred.
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void show();
    void hide();
    bool isVisible() const;
    bool isNearShop() const;
    bool isNearCar() const;
    bool isInDriveHud() const;
    bool isInFlyHud() const;
    bool EnterVehileVisible();
    bool AttackButtonVisible();
    void blink_XPERIA(int component);

    unsigned char unknown_00[188];
    HudScreen *screen;
};

class DebugCamera {
public:
    void move(int distance);
    void strafe(int distance);
};

class Camera {
public:
    virtual ~Camera();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void pan(int x, int y); // The name is inferred.
};

class SniperCamera {
public:
    unsigned char unknown_00[100];
    float horizontalSpeed; // The name is inferred.
    float verticalSpeed;   // The name is inferred.
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void setTarget(LevelObject *target);
    LevelObject *getTarget() const;
    float getFOV() const;
    void zoom(float amount, float duration);
    bool isActiveCamera(int type) const;
    DebugCamera *getDebugCamera();
    void enterMode(int mode, LevelObject *target, float transition, int flags);

    unsigned char unknown_00[28];
    Camera *camera;
    SniperCamera *sniperCamera;
    unsigned char unknown_24[17];
    bool unknown_35;
};

class CControlManager {
public:
    LevelObject *getTarget() const;
    void setTarget(LevelObject *target);
};

class Application {
public:
    static Application *s_application;
    static bool s_isNeedResetKey;

    unsigned char unknown_00000[0x17af4];
    CControlManager *controlManager;
};

class GS3DStuff {
public:
    static bool isInGame();
};

class StateMachine {
public:
    static bool s_isInInGameMenu;
};

class Script {
public:
    enum eType { TypeDefault };

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class InGameTextLayout {
public:
    void setUnlockedItemInfo(int level, bool unknown1, int unknown2, int unknown3);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
};

class SpawnPoint {
public:
    static LevelObject *spawn(int metatype);
};

class GameObjectManager {
public:
    static int getType(int metatype) { return sGom.infos[metatype].type; }
    // The meaning of the type numbers is inferred from DP_Driving.
    static bool isCar(int metatype) { return getType(metatype) == 4; }
    static bool isBike(int metatype) { return getType(metatype) == 5 || metatype == 5; }

    static GameObjectManager sGom;

private:
    unsigned char unknown_00[16];
    ObjectInfo *infos;
};

extern int g_cameraKeyboardPanSpeed;
static bool screenshotMode;

// The next functions read members that Player.h keeps inside unknown ranges.
static inline const char *getVehicleName(Vehicle *vehicle)
{
    return reinterpret_cast<const char *&>(vehicle->unknown_030[0]);
}

static inline glitch::scene::CMeshSceneNode *getCollisionMesh(Vehicle *vehicle)
{
    return reinterpret_cast<glitch::scene::CMeshSceneNode *&>(vehicle->unknown_06c[0x30]);
}

static inline int &getWeaponAmmo(Player *player) { return reinterpret_cast<int &>(player->unknown_901[7]); }
static inline bool &hasGravity(Player *player) { return reinterpret_cast<bool &>(player->unknown_6cc[0]); }

static inline int getNitros(Player *player)
{
    player->decode();
    return player->nitros;
}

class DebugProfile {
public:
    virtual void showHelp();
    virtual void onKeyboardInput(const glf::KeyboardEvent &event);
};

class DP_Default : public DebugProfile {
public:
    virtual void showHelp();
    // Retail exports the variables of this function as weak symbols, so the class defines it in line.
    __attribute__((used)) virtual void onKeyboardInput(const glf::KeyboardEvent &event)
    {
        enum {
            KEY_0 = 0, KEY_1 = 1, KEY_3 = 3, KEY_4 = 4, KEY_6 = 6, KEY_A = 10, KEY_B, KEY_C, KEY_D, KEY_E, KEY_F,
            KEY_H = 17, KEY_J = 19, KEY_K, KEY_L, KEY_M, KEY_N, KEY_O, KEY_P, KEY_Q, KEY_U = 30, KEY_V, KEY_W, KEY_X,
            KEY_UP = 36, KEY_RIGHT, KEY_DOWN, KEY_LEFT, KEY_RETURN = 53, KEY_GRAVE = 56, KEY_ADD = 66, KEY_SUBTRACT,
            KEY_DIVIDE, KEY_MULTIPLY, KEY_ATTACK = 73, KEY_COVER = 86, KEY_USE_WEAPON = 92
        };
        static float zoom = 50.0f;
        static float moveSpeed = 1.0f;
        // The function reads none of these five; retail still holds them. The type of NOTRANS follows TRANS.
        static const float NOTRANS = 0.0f;
        static const float TRANS = 250.0f;
        static const float RUN = 1.0f;
        static const float WALK = 0.5f;
        static float trans = 250.0f;
        static bool isMovingForeward;
        static bool isMovingBackward;
        static bool isMovingRightard;
        static bool isMovingLeftward;
        static bool isKeyXPressed;
        static int timeboom;
        static bool nembom;
        static bool isKeyCPressed;
        static bool isKeyWPressed;

        DebugProfile::onKeyboardInput(event);
        Player *player = Player::s_player;
        if (!player)
            return;
        if (Application::s_isNeedResetKey) {
            isMovingForeward = false;
            isMovingBackward = false;
            isMovingRightard = false;
            isMovingLeftward = false;
            Application::s_isNeedResetKey = false;
        }
        switch (event.key) {
        case KEY_K: // Retail has no code for this key, but its order of blocks needs an empty case here.
            break;
        case KEY_J: {
            glf::Console::Println("J key pressed\n");
            Player *target = Player::s_player;
            if (target) {
                glf::Console::Println("got player at: x:%f, y:%f, z:%f\n", target->GetPosition().X,
                                      target->GetPosition().Y, target->GetPosition().Z);
                Vehicle *vehicle = target->vehicleToEnter;
                if (vehicle && getCollisionMesh(vehicle)) {
                    glitch::scene::CMeshSceneNode *body = getCollisionMesh(vehicle);
                    glf::Console::Println("vehicle %s has a collision mesh: %s!\n", getVehicleName(vehicle),
                                          body->getUID());
                    glf::Console::Println("\tMesh count: %d\n", body->getMesh()->getMeshBufferCount());
                    boost::intrusive_ptr<const glitch::scene::CMeshBuffer> buffer(
                        body->getMesh()->getMeshBuffer(0).get());
                    const int indexCount = buffer->indexCount;
                    const int vertexCount = buffer->getVertexStreams()->getVertexCount();
                    int triangleCount = 0;
                    switch (buffer->primitiveType) {
                    case glitch::scene::CMeshBuffer::PrimitiveTriangles:
                        glf::Console::Println("\tPrimitive type: Triangles\n");
                        triangleCount = indexCount / 3;
                        break;
                    default:
                        glf::Console::Println("\t UNHANDLED COLLISION PRIMITIVE TYPE\n");
                        break;
                    }
                    glf::Console::Println("\tverts: %d, indices: %d, triangles: %d\n", vertexCount, indexCount,
                                          triangleCount);
                }
            }
            break;
        }
        case KEY_UP:
            if (player->isInSnipingHUD()) {
                CameraManager::getInstance()->sniperCamera->verticalSpeed = 3.0f;
            } else if (CameraManager::getInstance()->isActiveCamera(5)) {
                CameraManager::getInstance()->getDebugCamera()->move(
                    static_cast<int>(Player::s_player->unknown_528 * 10.0f));
            } else if (Player::s_player->getVehicle() || CameraManager::getInstance()->unknown_35) {
                break;
            } else if (event.type == glf::KeyboardEvent::Released) {
                isMovingForeward = false;
                if (!isMovingBackward && !isMovingRightard && !isMovingLeftward)
                    Player::s_player->move(0.0f, 0.0f);
            } else {
                float angle = 0.0f;
                if (isMovingRightard)
                    angle -= 45.0f;
                else if (isMovingLeftward)
                    angle += 45.0f;
                Player::s_player->move(angle, moveSpeed);
                CHudManager::getInstance()->blink_XPERIA(0);
                isMovingForeward = true;
            }
            break;
        case KEY_LEFT:
            if (player->isInSnipingHUD()) {
                CameraManager::getInstance()->sniperCamera->horizontalSpeed = 5.0f;
            } else if (CameraManager::getInstance()->isActiveCamera(5)) {
                CameraManager::getInstance()->getDebugCamera()->strafe(
                    static_cast<int>(Player::s_player->unknown_528 * -10.0f));
            } else if (Player::s_player->getVehicle() || CameraManager::getInstance()->unknown_35) {
                break;
            } else if (event.type == glf::KeyboardEvent::Released) {
                isMovingLeftward = false;
                if (!isMovingForeward && !isMovingBackward && !isMovingRightard)
                    Player::s_player->move(0.0f, 0.0f);
            } else {
                float angle = 1.3962634f;
                if (isMovingForeward)
                    angle -= 45.0f;
                else if (isMovingBackward)
                    angle += 45.0f;
                CHudManager::getInstance()->blink_XPERIA(0);
                Player::s_player->move(angle, moveSpeed);
                isMovingLeftward = true;
            }
            break;
        case KEY_RIGHT:
            if (!GS3DStuff::isInGame() || StateMachine::s_isInInGameMenu)
                break;
            if (Player::s_player->isInSnipingHUD()) {
                CameraManager::getInstance()->sniperCamera->horizontalSpeed = -5.0f;
            } else if (CameraManager::getInstance()->isActiveCamera(5)) {
                CameraManager::getInstance()->getDebugCamera()->strafe(
                    static_cast<int>(Player::s_player->unknown_528 * 10.0f));
            } else if (Player::s_player->getVehicle() || CameraManager::getInstance()->unknown_35) {
                break;
            } else if (event.type == glf::KeyboardEvent::Released) {
                isMovingRightard = false;
                if (!isMovingForeward && !isMovingBackward && !isMovingLeftward)
                    Player::s_player->move(0.0f, 0.0f);
            } else {
                float angle = -1.3962634f;
                if (isMovingForeward)
                    angle += 45.0f;
                else if (isMovingBackward)
                    angle -= 45.0f;
                CHudManager::getInstance()->blink_XPERIA(0);
                Player::s_player->move(angle, moveSpeed);
                isMovingRightard = true;
            }
            break;
        case KEY_DOWN:
            if (player->isInSnipingHUD()) {
                CameraManager::getInstance()->sniperCamera->verticalSpeed = -3.0f;
            } else if (CameraManager::getInstance()->isActiveCamera(5)) {
                CameraManager::getInstance()->getDebugCamera()->move(
                    static_cast<int>(Player::s_player->unknown_528 * -10.0f));
            } else if (Player::s_player->getVehicle() || CameraManager::getInstance()->unknown_35) {
                break;
            } else if (event.type == glf::KeyboardEvent::Released) {
                isMovingBackward = false;
                if (!isMovingForeward && !isMovingRightard && !isMovingLeftward)
                    Player::s_player->move(0.0f, 0.0f);
            } else {
                float angle = 3.14159274f;
                if (isMovingRightard)
                    angle += 45.0f;
                else if (isMovingLeftward)
                    angle -= 45.0f;
                CHudManager::getInstance()->blink_XPERIA(0);
                Player::s_player->move(angle, moveSpeed);
                isMovingBackward = true;
            }
            break;
        case KEY_E:
            if (event.type == glf::KeyboardEvent::Released) {
                if (CHudManager::getInstance()->isNearShop()) {
                    EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionPressed, 4));
                    EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionReleased, 4));
                    CHudManager::getInstance()->blink_XPERIA(4);
                } else if (CHudManager::getInstance()->EnterVehileVisible()) {
                    if (CHudManager::getInstance()->isNearCar() || CHudManager::getInstance()->isInDriveHud()
                        || CHudManager::getInstance()->isInFlyHud()) {
                        EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionPressed, 2));
                        EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionReleased, 2));
                        CHudManager::getInstance()->blink_XPERIA(4);
                    }
                }
            }
            break;
        case KEY_3:
            if (event.type == glf::KeyboardEvent::Released) {
                CameraManager::getInstance()->enterMode(5, Player::s_player, 0.0f, 0);
            }
            break;
        case KEY_4:
            if (event.type == glf::KeyboardEvent::Released) {
                CameraManager::getInstance()->enterMode(0, Player::s_player, 0.0f, 0);
            }
            break;
        case KEY_1:
            if (event.type == glf::KeyboardEvent::Released) {
                player->setHealth(player->getMaxHealth());
            }
            break;
        case KEY_6:
            if (event.type == glf::KeyboardEvent::Released && !player->isLockedToTarget())
                Player::s_player->startSprinting();
            break;
        case KEY_0:
            if (event.type == glf::KeyboardEvent::Released) {
                if (CHudManager::getInstance()->isVisible()) {
                    screenshotMode = true;
                    CHudManager::getInstance()->hide();
                } else {
                    screenshotMode = false;
                    CHudManager::getInstance()->show();
                }
            }
            break;
        case KEY_B:
            if (event.type == glf::KeyboardEvent::Released) {
                player->triggerShieldParticles();
            }
            break;
        case KEY_USE_WEAPON:
            if (event.type == glf::KeyboardEvent::Released) {
                player->wantsLockToggle = true;
                Player::s_player->useWeapon();
            }
            break;
        case KEY_L:
            if (event.type == glf::KeyboardEvent::Released) {
                WeaponManager::getInstance()->toggleFullList(*Player::s_player->weaponInfos);
            }
            break;
        case KEY_M:
            if (event.type == glf::KeyboardEvent::Released) {
                player->addCash(5000, 3000);
            }
            break;
        case KEY_N:
            if (event.type == glf::KeyboardEvent::Released) {
                MenuMgr::getInstance()->textLayout->setUnlockedItemInfo(12, true, -1, -1);
            }
            break;
        case KEY_O:
            if (event.type == glf::KeyboardEvent::Released) {
                if (CameraManager::getInstance()->getTarget() == Player::s_player) {
                    if (Player::s_player->target)
                        CameraManager::getInstance()->setTarget(Player::s_player->target);
                } else {
                    CameraManager::getInstance()->setTarget(Player::s_player);
                }
            }
            break;
        case KEY_P:
            if (event.type == glf::KeyboardEvent::Released) {
                if (Application::s_application->controlManager->getTarget() == Player::s_player) {
                    LevelObject *target = Player::s_player->target;
                    if (target && target->info->type == 10)
                        Application::s_application->controlManager->setTarget(target);
                } else {
                    Application::s_application->controlManager->setTarget(Player::s_player);
                }
            }
            break;
        case KEY_Q:
            if (event.type == glf::KeyboardEvent::Released) {
                getWeaponAmmo(player) += 500;
            }
            break;
        case KEY_U:
            if (event.type == glf::KeyboardEvent::Released) {
                SpawnPoint::spawn(54);
            }
            break;
        case KEY_V:
            if (event.type == glf::KeyboardEvent::Released) {
                player->triggerHandParticles();
            }
            break;
        case KEY_GRAVE:
            if (event.type == glf::KeyboardEvent::Released) {
                hasGravity(player) = !hasGravity(player);
                glf::Console::Println("Gravity %s\n", hasGravity(player) ? "Enabled" : "Disabled");
            }
            break;
        case KEY_H:
            if (event.type == glf::KeyboardEvent::Released) {
                Script *script = ScriptManager::getInstance()->getScriptFromName("cinematic", Script::TypeDefault);
                script->run();
                script->update(0);
            }
            break;
        case KEY_A:
            if (event.type == glf::KeyboardEvent::Pressed) {
                CHudManager::getInstance()->screen->isAttackPressed = true;
                CameraManager::getInstance()->camera->pan(-g_cameraKeyboardPanSpeed, 0);
            } else if (event.type == glf::KeyboardEvent::Released) {
                CHudManager::getInstance()->screen->isAttackPressed = false;
            }
            break;
        case KEY_D:
            if (player->hasState(0x100) && player->hasState(0x800000))
                break;
            if (event.type == glf::KeyboardEvent::Pressed) {
                CHudManager::getInstance()->screen->isAttackPressed = true;
                CameraManager::getInstance()->camera->pan(g_cameraKeyboardPanSpeed, 0);
            } else if (event.type == glf::KeyboardEvent::Released) {
                CHudManager::getInstance()->screen->isAttackPressed = false;
            }
            break;
        case KEY_RETURN:
            if (!player->isInSnipingHUD() && event.type == glf::KeyboardEvent::Released && GS3DStuff::isInGame()
                && !StateMachine::s_isInInGameMenu)
                Player::s_player->switchWeapon(1, true);
            break;
        case KEY_COVER:
            if (event.type == glf::KeyboardEvent::Released) {
                if (GS3DStuff::isInGame() && !StateMachine::s_isInInGameMenu) {
                    if (!Player::s_player->isInsideVehicle() && !Player::s_player->isInSnipingHUD()) {
                        if (Player::s_player->inCoverRange() || Player::s_player->unknown_554) {
                            Player::s_player->toggleInCover();
                        }
                    }
                }
            }
            break;
        case KEY_SUBTRACT:
            if (player->isInSnipingHUD()) {
                zoom += 1.0f;
                if (zoom > 50.0f)
                    zoom = 50.0f;
                CameraManager::getInstance()->zoom(zoom, 0.0f);
                glf::Console::Println("ZOOM: % f\n", zoom);
            } else {
                Player::s_player->animationSpeed -= 0.01f;
                glf::Console::Println("scale %f transition %i\n", Player::s_player->animationSpeed,
                                      reinterpret_cast<int &>(Player::s_player->unknown_52c[0]));
            }
            break;
        case KEY_ADD:
            if (player->isInSnipingHUD()) {
                zoom -= 1.0f;
                if (zoom < 6.0f)
                    zoom = 6.0f;
                CameraManager::getInstance()->zoom(zoom, 0.0f);
                glf::Console::Println("ZOOM: % f\n", zoom);
            } else {
                Player::s_player->animationSpeed += 0.01f;
                glf::Console::Println("scale %f transition %i\n", Player::s_player->animationSpeed,
                                      reinterpret_cast<int &>(Player::s_player->unknown_52c[0]));
            }
            break;
        case KEY_DIVIDE:
            if (player->isInSnipingHUD()) {
                zoom = 50.0f;
                CameraManager::getInstance()->zoom(zoom, 0.0f);
                glf::Console::Println("ZOOM: % f\n", zoom);
            } else {
                Player::s_player->animationSpeed = 1.0f;
                glf::Console::Println("scale %f transition %i\n", Player::s_player->animationSpeed,
                                      reinterpret_cast<int &>(Player::s_player->unknown_52c[0]));
            }
            break;
        case KEY_MULTIPLY:
            if (player->isInSnipingHUD()) {
                zoom = 6.0f;
                CameraManager::getInstance()->zoom(zoom, 0.0f);
                glf::Console::Println("ZOOM: % f\n", zoom);
            } else {
                Player::s_player->animationSpeed = 15.0f;
                glf::Console::Println("scale %f transition %i\n", Player::s_player->animationSpeed,
                                      reinterpret_cast<int &>(Player::s_player->unknown_52c[0]));
            }
            break;
        case KEY_X:
            if (player->isInSnipingHUD()) {
                float fov = CameraManager::getInstance()->getFOV() + 1.0f;
                if (fov > 50.0f)
                    fov = 50.0f;
                CameraManager::getInstance()->zoom(fov, 0.0f);
                CameraManager::getInstance()->camera->pan(1, 0);
            } else {
                if (event.type == glf::KeyboardEvent::Pressed) {
                    isKeyXPressed = true;
                    if (--timeboom == 0)
                        nembom = false;
                } else if (event.type == glf::KeyboardEvent::Released) {
                    isKeyXPressed = false;
                }
                if (Player::s_player->canAttack()) {
                    if (WeaponManager::getInstance()->hasGrenade(Player::s_player)
                        && (!Player::s_player->isInsideVehicle() || Player::s_player->isInTurret())
                        && isKeyCPressed) {
                        if (event.type == glf::KeyboardEvent::Pressed) {
                            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionPressed, 22));
                            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionHeld, 22));
                        } else if (event.type == glf::KeyboardEvent::Released) {
                            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionReleased, 22));
                            isKeyCPressed = false;
                            isKeyXPressed = false;
                            nembom = true;
                            timeboom = 3;
                        }
                    }
                }
                if (event.type == glf::KeyboardEvent::Released && !nembom && !isKeyCPressed && GS3DStuff::isInGame()
                    && !StateMachine::s_isInInGameMenu)
                    Player::s_player->switchWeapon(1, true);
            }
            break;
        case KEY_C:
            if (player->isInSnipingHUD()) {
                float fov = CameraManager::getInstance()->getFOV() - 1.0f;
                if (fov < 6.0f)
                    fov = 6.0f;
                CameraManager::getInstance()->zoom(fov, 0.0f);
            } else {
                if (event.type == glf::KeyboardEvent::Pressed) {
                    isKeyCPressed = true;
                    if (--timeboom == 0)
                        nembom = false;
                } else if (event.type == glf::KeyboardEvent::Released) {
                    isKeyCPressed = false;
                }
                if (Player::s_player->canAttack()) {
                    if (WeaponManager::getInstance()->hasGrenade(Player::s_player)
                        && (!Player::s_player->isInsideVehicle() || Player::s_player->isInTurret())
                        && isKeyXPressed) {
                        if (event.type == glf::KeyboardEvent::Pressed) {
                            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionPressed, 22));
                            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionHeld, 22));
                        } else if (event.type == glf::KeyboardEvent::Released) {
                            EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionReleased, 22));
                            isKeyXPressed = false;
                            isKeyCPressed = false;
                            nembom = true;
                            timeboom = 3;
                        }
                    }
                }
                if (event.type == glf::KeyboardEvent::Released && !nembom && !isKeyXPressed && GS3DStuff::isInGame()
                    && !StateMachine::s_isInInGameMenu)
                    Player::s_player->switchWeapon(-1, true);
                if (Player::s_player->getVehicle() && getNitros(Player::s_player) > 0
                    && (Player::s_player->getVehicle()->driveFlags & 16) && isKeyWPressed) {
                    const int metatype = Player::s_player->getVehicle()->metatype;
                    if (GameObjectManager::isCar(metatype)
                        || GameObjectManager::isBike(Player::s_player->getVehicle()->metatype)) {
                        EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionPressed, 23));
                        EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionReleased, 23));
                        if (event.type == glf::KeyboardEvent::Released)
                            isKeyWPressed = false;
                    }
                }
            }
            break;
        case KEY_W:
            if (event.type == glf::KeyboardEvent::Pressed) {
                if (player->unknown_77e)
                    EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionPressed, 21));
                else if (!player->isInsideVehicle())
                    player->startSprinting();
            } else if (event.type == glf::KeyboardEvent::Released) {
                if (player->unknown_77e)
                    EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionReleased, 21));
                else if (!player->isInsideVehicle())
                    player->stopSprinting();
            }
            if (event.type == glf::KeyboardEvent::Pressed) {
                if (!isKeyCPressed)
                    isKeyWPressed = true;
            } else if (event.type == glf::KeyboardEvent::Released) {
                isKeyWPressed = false;
            }
            break;
        case KEY_F:
        case KEY_ATTACK:
            if (CHudManager::getInstance()->AttackButtonVisible()) {
                if (Player::s_player->getWeapon()->isMelee() && event.type == glf::KeyboardEvent::Released)
                    Player::s_player->meleeAttack();
                else if (event.type == glf::KeyboardEvent::Pressed)
                    EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionPressed, 0));
                else if (event.type == glf::KeyboardEvent::Released)
                    EventManager::getInstance()->raise(EvVirtualButton(EvVirtualButton::ActionReleased, 0));
            }
            break;
        }
    }
};
