// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Application::UpdateKeys, partly adapted from gangstar-mv-decomp src/game/app/Application.cpp. Member and
// key names are inferred from use; unknown_ members and virtual functions are named after their offset.
#include <stddef.h>

namespace glitch {

namespace core {

template <typename T>
struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X;
    T Y;
    T Z;
};

}

class IDevice {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028();
    virtual void closeDevice();
};

}

namespace glf {

void AndroidNoBackWarning();

class Console {
public:
    static void Println(const char *format, ...);
};

class SimpleButton {
public:
    bool IsDown() const;
    bool WasPressed() const;
    bool WasReleased() const;

private:
    unsigned short m_state;
};

struct Cursor {
    unsigned char unknown_00[6];
    short x;
    short y;
};

class InputDevice {
public:
    template <class T>
    struct InputPrimitiveArray {
        // Reports the first out-of-range index, then clamps it.
        T &operator[](unsigned int idx)
        {
            static bool sCheck = false;
            if (idx >= mNum && !sCheck) {
                Console::Println("%s(%d): %s - %s", "../../lib/glf/include/glf/input/inputDevice.h", 230,
                                 __FUNCTION__, "idx >= mNum");
                sCheck = true;
            }
            if (idx > mNum)
                idx = mNum;
            return mData[idx];
        }

        unsigned int mNum;
        T *mData;
    };
};

class Keyboard : public InputDevice {
public:
    // Key codes that UpdateKeys reads. Those named after their number have no visible purpose.
    enum Code {
        KeyZoomIn = 12,
        KeyMenuAlternative = 16,
        KeyBackXperia = 32,
        KeyZoomOut = 33,
        KeyCloseDevice = 52,
        KeyBack = 54,
        Key57 = 57,
        Key64 = 64,
        KeyReportScene = 65,
        Key72 = 72,
        KeyMenu = 80,
        KeyRewindScripts = 81,
        KeyGoToCheckpoint = 83,
        KeyRaiseWantedLevel = 84,
        KeyLowerWantedLevel = 85,
        KeyBackOther = 86
    };

    const SimpleButton &GetKey(int key) const { return m_keys[key]; }

private:
    unsigned char unknown_00[74];
    SimpleButton m_keys[95]; // The full count is not known.
};

class Mouse : public InputDevice {
public:
    unsigned char unknown_00[20];
    InputPrimitiveArray<Cursor> cursors;
    unsigned char unknown_1c[46];
    SimpleButton right;
    SimpleButton middle;
    SimpleButton left;
    SimpleButton wheelDown;
    SimpleButton wheelUp;
};

class InputManager {
public:
    Keyboard *GetKeyboard(unsigned int index);
    Mouse *GetMouse(unsigned int index);
};

class App {
public:
    virtual ~App();
    static App *GetInstance();
    InputManager *GetInputMgr();

private:
    unsigned char unknown_00004[96916];
};

}

namespace Android {
void minimizeActivity();
}

class IEvent {
public:
    IEvent(int id) : m_id(id) {}
    virtual ~IEvent() {}
    virtual const char *getName() const; // Name unknown; keeps the vtable in its own file.

private:
    int m_id;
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

class EvVirtualButton : public IEvent {
public:
    EvVirtualButton(int action, int button, int value = -1)
        : IEvent(13), m_action(action), m_button(button), m_value(value), unknown_14(0)
    {
    }
    virtual ~EvVirtualButton() {}
    virtual const char *getName() const;

private:
    int m_action;
    int m_button;
    int m_value;
    int unknown_14;
};

class EventManager {
public:
    static EventManager *getInstance();
    void raise(const IEvent &event);
    void updateEvents(glf::InputManager &input);
};

namespace gameswf {

class ASValue {
public:
    ASValue(bool boolean) : m_type(BOOLEAN), m_flags(0) { m_value.boolean = boolean; }
    ~ASValue() { dropRefs(); }
    void dropRefs();

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2 };

    unsigned char m_type;
    unsigned char m_flags;
    union {
        bool boolean;
        int number[2]; // An unaligned double.
        void *object;
    } m_value;
};

class CharacterHandle {
public:
    ~CharacterHandle();
    // The return type is unknown; the argument order shows that there is one.
    int invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};

}

class MenuLayout {
public:
    virtual void unknown_v000();

    gameswf::RenderFX *m_renderFX;
};

class InGameTextLayout : public MenuLayout {
};

class MainMenuLayout : public MenuLayout {
public:
    void popConfirmScreen();
};

class CustomShopLayout : public MenuLayout {
public:
    void NativeBackKeyInClothshop();
};

class InGameMenuLayout : public MenuLayout {
};

class WeaponShopLayout : public MenuLayout {
public:
    void NativeBackKeyInshop();
};

class CarRentalShopLayout : public MenuLayout {
public:
    void NativeBackKeyinCarShop();
};

class CashShopLayout : public MenuLayout {
public:
    void NativeBackKeyinBoostShop();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *m_inGameText;
    int unknown_08;
    int unknown_0c;
    MainMenuLayout *m_mainMenu;
    CustomShopLayout *m_customShop;
    InGameMenuLayout *m_inGameMenu;
    WeaponShopLayout *m_weaponShop;
    int unknown_20;
    int unknown_24;
    CarRentalShopLayout *m_carRentalShop;
    int unknown_2c;
    CashShopLayout *m_cashShop;
    unsigned char unknown_34[196];
    bool unknown_f8;
};

class GS3DStuff {
public:
    static bool isInGame();
    static void streamingInit();
};

class GSInGameMenu {
public:
    void zoom(int amount);
    void _replacement();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State>
    State *getStateT();

    static bool s_isInMainMenu;
    static bool s_isInInGameMenu;
    static bool s_isInShopMenu;
    static bool s_isInClothesShop;
    static bool s_isInWeaponShopMenu;
    static bool s_isInCarRentalMenu;
    static bool s_isInRepairShop;
    static bool s_isInBoostShopMenu;
    static bool s_isInCashShopMenu;
    static bool s_isInSplashScreen;
    static bool s_isDisclaimerPopup;
};

template <>
GSInGameMenu *StateMachine::getStateT<GSInGameMenu>();

class LevelObject {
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
    virtual void unknown_v084();
    virtual void moveTo(const LevelObject *target);
    virtual void unknown_v08c(); virtual void unknown_v090(); virtual void unknown_v094();
    virtual void unknown_v098(); virtual void unknown_v09c(); virtual void unknown_v0a0();
    virtual void unknown_v0a4(); virtual void unknown_v0a8(); virtual void unknown_v0ac();
    virtual void unknown_v0b0(); virtual void unknown_v0b4(); virtual void unknown_v0b8();
    virtual void unknown_v0bc(); virtual void unknown_v0c0(); virtual void unknown_v0c4();
    virtual void unknown_v0c8(); virtual void unknown_v0cc(); virtual void unknown_v0d0();
    virtual void unknown_v0d4(); virtual void unknown_v0d8(); virtual void unknown_v0dc();
    virtual void unknown_v0e0(); virtual void unknown_v0e4(); virtual void unknown_v0e8();
    virtual void unknown_v0ec(); virtual void unknown_v0f0(); virtual void unknown_v0f4();
    virtual void unknown_v0f8(); virtual void unknown_v0fc(); virtual void unknown_v100();
    virtual void unknown_v104(); virtual void unknown_v108(); virtual void unknown_v10c();
    virtual void unknown_v110(); virtual void unknown_v114(); virtual void unknown_v118();
    virtual void unknown_v11c(); virtual void unknown_v120(); virtual void unknown_v124();
    virtual void unknown_v128(); virtual void unknown_v12c(); virtual void unknown_v130();
    virtual void unknown_v134(); virtual void unknown_v138(); virtual void unknown_v13c();
    virtual class Vehicle *getVehicle() const;
};

class Vehicle : public LevelObject {
public:
    unsigned char unknown_04[132];
    float m_throttle;
};

class Character : public LevelObject {
public:
    virtual void unknown_v144(); virtual void unknown_v148(); virtual void unknown_v14c();
    virtual void unknown_v150(); virtual void unknown_v154(); virtual void unknown_v158();
    virtual void unknown_v15c(); virtual void unknown_v160(); virtual void unknown_v164();
    virtual void unknown_v168(); virtual void unknown_v16c(); virtual void unknown_v170();
    virtual void unknown_v174(); virtual void unknown_v178(); virtual void unknown_v17c();
    virtual void unknown_v180();
    virtual bool isSniping() const;
    virtual void unknown_v188();
    virtual void move(float x, float y);
    virtual void unknown_v190(); virtual void unknown_v194(); virtual void unknown_v198();
    virtual void unknown_v19c(); virtual void unknown_v1a0(); virtual void unknown_v1a4();
    virtual void unknown_v1a8(); virtual void unknown_v1ac(); virtual void unknown_v1b0();
    virtual void unknown_v1b4(); virtual void unknown_v1b8(); virtual void unknown_v1bc();
    virtual void unknown_v1c0(); virtual void unknown_v1c4(); virtual void unknown_v1c8();
    virtual void unknown_v1cc(); virtual void unknown_v1d0(); virtual void unknown_v1d4();
    virtual void unknown_v1d8();
    virtual void enterVehicle(Vehicle *vehicle, bool immediately);

    void turnToward(glitch::core::vector3d<float> direction);
    void aiSetDestination(LevelObject *destination);
};

class Player : public Character {
public:
    static Player *s_player;

    unsigned char unknown_004[1316];
    float m_cameraDistance;
};

class ICamera {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual glitch::core::vector3d<float> getDirection() const;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    float getFOV() const;
    void zoom(float fieldOfView, float duration);

    int unknown_00;
    int unknown_04;
    int m_mode;
    unsigned char unknown_0c[16];
    ICamera *m_camera;
};

class CControlManager {
public:
    void enterSniping(bool unknown);
    void exitSniping(bool unknown_0, bool unknown_1);
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void report() const;
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    void setWantedLevel(int level);
    void forceWantedLevel(int level);

    int unknown_00;
    int m_level;
};

class Script {
public:
    enum eType { TypeDefault = 0 };
    enum { StateRunning = 2 }; // Role inferred.

    void runNow();

    unsigned char unknown_00[28];
    int m_state;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    LevelObject *getFirstAvailableCheckpoint() const;
    Vehicle *getVehicleToSteal() const;
    bool isInBdaeCinematic() const;
    bool isInCinematic() const;
    void skipCutscene();
    void rewindRunningScripts(int count);
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class Race {
public:
    LevelObject *getCheckpoint() const;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    int unknown_04;
    Race *m_race;
};

extern bool isSlideChange;
extern bool XPERIAisSTU;
extern bool isKeyEnabled;
extern bool g_WaitingDialog;
extern bool isSO_01D;
extern int keyReleased_CtoF;
extern bool IsPopupShow;
extern int s_PopupReviewShowed;
extern bool isPlayerDie;
extern bool isGotoVehicle;
extern bool isInSniping;

class Application : public glf::App {
public:
    bool UpdateKeys();
    void SetDrawAll(bool drawAll);
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

private:
    unsigned char unknown_17a98[36];
    glitch::IDevice *m_device;
    unsigned char unknown_17ac0[52];
    CControlManager *m_controlManager;
};

// Polls the mouse and the keys. The mouse zooms the camera, turns and moves the player and raises the wheel
// and button events; after that at most one key is handled. Returns whether a key was handled.
bool Application::UpdateKeys()
{
    glf::InputManager *input = GetInputMgr();
    glf::Keyboard *keyboard = input->GetKeyboard(0);
    glf::Mouse *mouse = input->GetMouse(0);
    EventManager *events = EventManager::getInstance();

    if (mouse->wheelUp.WasPressed())
        events->raise(EvMouseWheel(1));
    else if (mouse->wheelDown.WasPressed())
        events->raise(EvMouseWheel(-1));

    if (Player::s_player) {
        if (mouse->wheelUp.WasPressed()) {
            if (Player::s_player->isSniping()) {
                float fieldOfView = CameraManager::getInstance()->getFOV() + 1.0f;
                if (fieldOfView > 50.0f)
                    fieldOfView = 50.0f;
                CameraManager::getInstance()->zoom(fieldOfView, 0.0f);
            } else {
                float distance = Player::s_player->m_cameraDistance - 1.0f;
                if (distance < 1.0f)
                    distance = 1.0f;
                Player::s_player->m_cameraDistance = distance;
            }
        } else if (mouse->wheelDown.WasPressed()) {
            if (Player::s_player->isSniping()) {
                float fieldOfView = CameraManager::getInstance()->getFOV() - 1.0f;
                if (fieldOfView < 6.0f)
                    fieldOfView = 6.0f;
                CameraManager::getInstance()->zoom(fieldOfView, 0.0f);
            } else {
                float distance = Player::s_player->m_cameraDistance + 1.0f;
                if (distance > 50.0f)
                    distance = 50.0f;
                Player::s_player->m_cameraDistance = distance;
            }
        } else if (mouse->left.WasPressed()) {
            if (Player::s_player->isSniping())
                CameraManager::getInstance()->zoom(50.0f, 0.0f);
            else
                Player::s_player->m_cameraDistance = 1.0f;
        }

        static bool s_isMoving = false;
        if (CameraManager::getInstance()->m_mode == 0 || CameraManager::getInstance()->m_mode == 5) {
            if (mouse->middle.WasReleased()) {
                Player::s_player->turnToward(CameraManager::getInstance()->m_camera->getDirection());
            } else if (mouse->middle.IsDown() && mouse->right.IsDown()) {
                Player::s_player->turnToward(CameraManager::getInstance()->m_camera->getDirection());
                Player::s_player->move(0.0f, 1.0f);
                s_isMoving = true;
            } else if (s_isMoving) {
                Player::s_player->move(0.0f, 0.0f);
                s_isMoving = false;
            }
        } else if (CameraManager::getInstance()->m_mode == 1 || CameraManager::getInstance()->m_mode == 2
                   || CameraManager::getInstance()->m_mode == 7) {
            if (mouse->middle.IsDown() && mouse->right.IsDown()) {
                if (Player::s_player->getVehicle()) {
                    Player::s_player->getVehicle()->m_throttle = 1.0f;
                    s_isMoving = true;
                }
            } else if (s_isMoving) {
                if (Player::s_player->getVehicle())
                    Player::s_player->getVehicle()->m_throttle = 0.0f;
                s_isMoving = false;
            }
        }
    }

    short x = mouse->cursors[0].x;
    short y = mouse->cursors[0].y;
    // Retail asks for the same press twice, so the second event is never sent.
    if (mouse->left.WasPressed())
        events->raise(EvMouseButton(1, true, x, y));
    else if (mouse->left.WasPressed())
        events->raise(EvMouseButton(1, false, x, y));
    events->updateEvents(*input);

    glf::App::GetInstance();
    if (isSlideChange) {
        glf::App::GetInstance();
        isSlideChange = false;
        glf::App::GetInstance();
        gameswf::ASValue isOpen(XPERIAisSTU ? isKeyEnabled : false);
        if (StateMachine::s_isInInGameMenu)
            MenuMgr::getInstance()->m_inGameMenu->m_renderFX->getRootHandle().invokeMethod("slideChange", &isOpen, 1);
        else if (StateMachine::s_isInMainMenu)
            MenuMgr::getInstance()->m_mainMenu->m_renderFX->getRootHandle().invokeMethod("slideChange", &isOpen, 1);
        else if (StateMachine::s_isInShopMenu) {
            if (MenuMgr::getInstance()->m_customShop)
                MenuMgr::getInstance()->m_customShop->m_renderFX->getRootHandle().invokeMethod("slideChange", &isOpen, 1);
            else if (MenuMgr::getInstance()->m_weaponShop)
                MenuMgr::getInstance()->m_weaponShop->m_renderFX->getRootHandle().invokeMethod("slideChange", &isOpen, 1);
            else if (MenuMgr::getInstance()->m_carRentalShop)
                MenuMgr::getInstance()->m_carRentalShop->m_renderFX->getRootHandle().invokeMethod("slideChange", &isOpen, 1);
        } else if (MenuMgr::getInstance()->m_inGameText)
            MenuMgr::getInstance()->m_inGameText->m_renderFX->getRootHandle().invokeMethod("slideChange", &isOpen, 1);
    }

    if (keyboard->GetKey(glf::Keyboard::Key72).WasPressed())
        return true;
    if (keyboard->GetKey(glf::Keyboard::KeyCloseDevice).WasPressed()) {
        GetInstance()->m_device->closeDevice();
        return true;
    }
    if (keyboard->GetKey(glf::Keyboard::KeyReportScene).WasPressed()) {
        SceneNodeManager::getInstance()->report();
        return true;
    }
    if (keyboard->GetKey(glf::Keyboard::Key64).WasPressed())
        return true;
    if (keyboard->GetKey(glf::Keyboard::KeyRaiseWantedLevel).WasPressed()) {
        const int level = WantedLevelManager::getInstance()->m_level + 1;
        if (level <= 5)
            WantedLevelManager::getInstance()->setWantedLevel(level);
        return true;
    }
    if (keyboard->GetKey(glf::Keyboard::KeyLowerWantedLevel).WasPressed()) {
        const int level = WantedLevelManager::getInstance()->m_level - 1;
        if (level >= 0)
            WantedLevelManager::getInstance()->forceWantedLevel(level);
        return true;
    }
    if (keyboard->GetKey(glf::Keyboard::KeyGoToCheckpoint).WasPressed()) {
        LevelObject *checkpoint = ScriptManager::getInstance()->getFirstAvailableCheckpoint();
        Vehicle *vehicle = ScriptManager::getInstance()->getVehicleToSteal();
        Player *player = Player::s_player;
        if (checkpoint && player) {
            if (player->getVehicle()) {
                player->getVehicle()->moveTo(checkpoint);
                GS3DStuff::streamingInit();
            } else {
                player->moveTo(checkpoint);
                player->aiSetDestination(0);
                GS3DStuff::streamingInit();
            }
        } else if (vehicle && player) {
            player->enterVehicle(vehicle, true);
            // The second test of the player is redundant, but it decides where the compiler puts this branch.
            if (player)
                player->aiSetDestination(0);
            GS3DStuff::streamingInit();
        } else if (player && player->getVehicle() && StoryManager::getInstance()->m_race
                   && StoryManager::getInstance()->m_race->getCheckpoint()) {
            player->getVehicle()->moveTo(StoryManager::getInstance()->m_race->getCheckpoint());
            GS3DStuff::streamingInit();
        } else if (ScriptManager::getInstance()->isInBdaeCinematic() || ScriptManager::getInstance()->isInCinematic()) {
            ScriptManager::getInstance()->skipCutscene();
        }
        return true;
    }
    if (keyboard->GetKey(glf::Keyboard::KeyMenu).WasPressed())
        return true;
    if (keyboard->GetKey(glf::Keyboard::KeyRewindScripts).WasPressed()) {
        ScriptManager::getInstance()->rewindRunningScripts(-1);
        return true;
    }
    if (keyboard->GetKey(glf::Keyboard::Key57).WasPressed())
        return true;
    if (keyboard->GetKey(glf::Keyboard::KeyMenu).WasPressed())
        return true;

    if (keyboard->GetKey(glf::Keyboard::KeyBack).WasReleased()
        || (keyboard->GetKey(glf::Keyboard::KeyBackXperia).WasReleased() && isSO_01D)
        || (keyboard->GetKey(glf::Keyboard::KeyBackOther).WasReleased() && !isSO_01D)) {
        if (g_WaitingDialog)
            return true;
        if ((keyboard->GetKey(glf::Keyboard::KeyBackOther).WasReleased() && !isSO_01D)
            || (keyboard->GetKey(glf::Keyboard::KeyBackXperia).WasReleased() && isSO_01D))
            keyReleased_CtoF = 86;

        if (IsPopupShow) {
            if (StateMachine::s_isInInGameMenu) {
                if (StateMachine::s_isInShopMenu) {
                    if (StateMachine::s_isInClothesShop)
                        MenuMgr::getInstance()->m_customShop->NativeBackKeyInClothshop();
                    else if (StateMachine::s_isInCarRentalMenu)
                        MenuMgr::getInstance()->m_carRentalShop->NativeBackKeyinCarShop();
                    else if (StateMachine::s_isInBoostShopMenu || StateMachine::s_isInCashShopMenu)
                        MenuMgr::getInstance()->m_cashShop->NativeBackKeyinBoostShop();
                    else
                        MenuMgr::getInstance()->m_weaponShop->NativeBackKeyInshop();
                } else {
                    MenuMgr::getInstance()->m_inGameMenu->m_renderFX->getRootHandle().invokeMethod("release_device_btn_back", 0, 0);
                }
            } else if (StateMachine::s_isInWeaponShopMenu) {
                MenuMgr::getInstance()->m_weaponShop->m_renderFX->getRootHandle().invokeMethod("release_device_btn_back", 0, 0);
            } else if (StateMachine::s_isInCarRentalMenu && !StateMachine::s_isInRepairShop) {
                MenuMgr::getInstance()->m_carRentalShop->m_renderFX->getRootHandle().invokeMethod("release_device_btn_back", 0, 0);
            } else if (StateMachine::s_isInClothesShop) {
                MenuMgr::getInstance()->m_customShop->m_renderFX->getRootHandle().invokeMethod("release_device_btn_back", 0, 0);
            } else if (StateMachine::s_isInMainMenu && s_PopupReviewShowed == 1) {
                MenuMgr::getInstance()->m_mainMenu->m_renderFX->getRootHandle().invokeMethod("release_device_btn_back_review", 0, 0);
            } else {
                MenuMgr::getInstance()->m_inGameText->m_renderFX->getRootHandle().invokeMethod("release_device_btn_back", 0, 0);
            }
            IsPopupShow = false;
            return true;
        }

        if (StateMachine::s_isInShopMenu) {
            if (StateMachine::s_isInClothesShop)
                MenuMgr::getInstance()->m_customShop->NativeBackKeyInClothshop();
            else if (StateMachine::s_isInCarRentalMenu)
                MenuMgr::getInstance()->m_carRentalShop->NativeBackKeyinCarShop();
            else if (StateMachine::s_isInBoostShopMenu || StateMachine::s_isInCashShopMenu)
                MenuMgr::getInstance()->m_cashShop->NativeBackKeyinBoostShop();
            else
                MenuMgr::getInstance()->m_weaponShop->NativeBackKeyInshop();
            return true;
        }

        if (MenuMgr::getInstance()->m_inGameText && StateMachine::s_isInMainMenu
            && !StateMachine::s_isDisclaimerPopup) {
            if (!MenuMgr::getInstance()->unknown_f8) {
                MenuMgr::getInstance()->m_mainMenu->popConfirmScreen();
                keyReleased_CtoF = 39;
            } else {
                MenuMgr::getInstance()->unknown_f8 = false;
                MenuMgr::getInstance()->m_mainMenu->popConfirmScreen();
            }
            return true;
        }

        if (MenuMgr::getInstance()->m_inGameText && GS3DStuff::isInGame() && !StateMachine::s_isInInGameMenu
            && !StateMachine::s_isDisclaimerPopup) {
            if (Player::s_player->isSniping()) {
                GetInstance()->m_controlManager->exitSniping(true, false);
                return true;
            }
            if (keyboard->GetKey(glf::Keyboard::KeyBack).WasReleased() && !isPlayerDie && !isGotoVehicle) {
                Script *open = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TypeDefault);
                Script *close = ScriptManager::getInstance()->getScriptFromName("CloseInGameMenu", Script::TypeDefault);
                if (open->m_state != Script::StateRunning && close->m_state != Script::StateRunning) {
                    EventManager::getInstance()->raise(EvVirtualButton(2, 0));
                    ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TypeDefault)->runNow();
                }
            }
        } else if (MenuMgr::getInstance()->m_inGameMenu && !GS3DStuff::isInGame()
                   && StateMachine::s_isInInGameMenu) {
            MenuMgr::getInstance()->m_inGameMenu->m_renderFX->getRootHandle().invokeMethod("release_device_btn_back", 0, 0);
        } else if (StateMachine::s_isInSplashScreen && !keyboard->GetKey(glf::Keyboard::KeyBackOther).WasReleased()
                   && !keyboard->GetKey(glf::Keyboard::KeyBackXperia).WasReleased()) {
            Android::minimizeActivity();
        } else if (ScriptManager::getInstance()->isInCinematic() || StateMachine::s_isDisclaimerPopup) {
            glf::AndroidNoBackWarning();
        }
        return true;
    }

    if (keyboard->GetKey(glf::Keyboard::KeyMenu).WasReleased()
        || keyboard->GetKey(glf::Keyboard::KeyMenuAlternative).WasReleased()) {
        if (StateMachine::s_isInMainMenu || isPlayerDie || IsPopupShow || isGotoVehicle)
            return true;
        if (MenuMgr::getInstance()->m_inGameText && GS3DStuff::isInGame() && !StateMachine::s_isInInGameMenu) {
            if (Player::s_player->isSniping())
                isInSniping = true;
            Script *open = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TypeDefault);
            Script *close = ScriptManager::getInstance()->getScriptFromName("CloseInGameMenu", Script::TypeDefault);
            if (open->m_state != Script::StateRunning && close->m_state != Script::StateRunning) {
                if (!Player::s_player->isSniping())
                    EventManager::getInstance()->raise(EvVirtualButton(2, 0));
                ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TypeDefault)->runNow();
            }
        } else if (MenuMgr::getInstance()->m_inGameText && !GS3DStuff::isInGame()
                   && StateMachine::s_isInInGameMenu) {
            Script *open = ScriptManager::getInstance()->getScriptFromName("OpenInGameMenu", Script::TypeDefault);
            Script *close = ScriptManager::getInstance()->getScriptFromName("CloseInGameMenu", Script::TypeDefault);
            if (Player::s_player->isSniping()) {
                if (open->m_state != Script::StateRunning && close->m_state != Script::StateRunning)
                    ScriptManager::getInstance()->getScriptFromName("CloseInGameMenu", Script::TypeDefault)->runNow();
                SetDrawAll(true);
                GetInstance()->m_controlManager->enterSniping(true);
            } else {
                if (open->m_state != Script::StateRunning && close->m_state != Script::StateRunning)
                    ScriptManager::getInstance()->getScriptFromName("CloseInGameMenu", Script::TypeDefault)->runNow();
                SetDrawAll(true);
            }
        }
        return true;
    }

    if (keyboard->GetKey(glf::Keyboard::KeyZoomIn).IsDown()) {
        if (StateMachine::s_isInInGameMenu && !MenuMgr::getInstance()->m_cashShop && !StateMachine::s_isInShopMenu) {
            GSInGameMenu *menu = StateMachine::getInstance()->getStateT<GSInGameMenu>();
            menu->zoom(4000);
            menu->_replacement();
        }
        return true;
    }
    if (keyboard->GetKey(glf::Keyboard::KeyZoomOut).IsDown()) {
        if (StateMachine::s_isInInGameMenu && !MenuMgr::getInstance()->m_cashShop && !StateMachine::s_isInShopMenu) {
            GSInGameMenu *menu = StateMachine::getInstance()->getStateT<GSInGameMenu>();
            menu->zoom(-4000);
            menu->_replacement();
        }
        return true;
    }
    return false;
}
