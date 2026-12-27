#ifndef RIO_HUD_CHUDMANAGER_H
#define RIO_HUD_CHUDMANAGER_H

// Adapted from gangstar-mv-decomp src/game/hud/CHudManager.cpp. The Rio manager adds
// the jetpack HUD, grenades, nitro, consumables, item pickups and the Xperia keyboard.
// Members named button_NN and slider_NN are placeholders by offset. Button names
// come from the functions that use them.

#include "../characters/Player.h"

void operator delete(void *memory) throw();

#define HUD_MANAGER_SOURCE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/HUD/CHudManager.cpp"

namespace glitch {
namespace core {

template <typename T>
class rect {
public:
    rect() : left(0), top(0), right(0), bottom(0) {}
    rect(const rect<T> &other) : left(other.left), top(other.top), right(other.right), bottom(other.bottom) {}

    T left;
    T top;
    T right;
    T bottom;
};

}
}

typedef glitch::core::rect<float> Region;

extern bool isKeyEnabled;
extern int i_HScreen;

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
    virtual bool canDraw() const = 0;

    void setDrawOrder(int order) { drawOrder = order; } // Meaning inferred.

private:
    int drawOrder;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

class ASprite;

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite *sprite, int frame, bool hand);
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual Region getTouchRegion();
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    virtual bool canDraw() const;

    void SetElemRegion(float left, float top, float right, float bottom);
    void calculateFrameRegion(Region &region, int frame) const;
    void setAlpha() const;
    void resetAlpha() const;
    void drawNumber(int number, int x, int y, int spacing) const;
    void drawBigNumber(int number, int x, int y, int spacing) const;
    void blink(bool enabled, bool force);
    void lock(bool locked);
    void setWasInRegionLastFrame(bool value);
    void SetFrame(int frame);

    // Makes a faded element opaque again and restarts its fade delay.
    void poke()
    {
        fadeElapsed = 0;
        alpha = 255;
    }

    static int s_dt;

    bool keepsPosition;
    unsigned char unknown_11[47];
    int fadeElapsed;
    unsigned char unknown_44[16];
    int alpha;
    Region touchRegion;
};

class AnalogStick : public HudElement {
public:
    enum Mode {
        MODE_DRIVING = 0,
        MODE_WALKING = 2
    };

    AnalogStick(ASprite *sprite, int frame, int unknown);
    void switchMode(Mode mode);

private:
    unsigned char unknown_68[52];
};

class Wheel : public HudElement {
public:
    Wheel(ASprite *sprite, int frame);

private:
    unsigned char unknown_68[28];
};

class EvVButton {
public:
    struct ButtonType {
        enum Type {
            FIRST = 0,
            LAST = 29
        };
    };
};

class VirtualButton : public HudElement {
public:
    VirtualButton(ASprite *sprite, int frame, EvVButton::ButtonType::Type type, bool hand,
                  void (*update)(void *) = 0, void (*draw)(const void *) = 0);

private:
    unsigned char unknown_68[20];
};

class SprintButton : public VirtualButton {
public:
    SprintButton(ASprite *sprite, int frame, int secondFrame, int thirdFrame, EvVButton::ButtonType::Type type,
                 bool hand);

private:
    unsigned char unknown_7c[32];
};

class AnimatedButton : public VirtualButton {
public:
    AnimatedButton(ASprite *sprite, int animation, EvVButton::ButtonType::Type type, bool hand);
    void setAnim(int animation);

private:
    int unknown_7c;
};

class SlideControl : public HudElement {
public:
    enum SlideControlMode {
        MODE_0 = 0,
        MODE_1 = 1
    };

    SlideControl(ASprite *sprite, int frame, int secondFrame, SlideControlMode mode);

private:
    unsigned char unknown_68[48];
};

class Radio : public HudElement {
public:
    Radio(ASprite *sprite, const int *frames);

private:
    unsigned char unknown_68[200];
};

class Background : public HudElement {
public:
    Background(ASprite *sprite, int frame);

private:
    unsigned char unknown_68[8];
};

class HudScreen : public HudElement {
public:
    HudScreen();

    bool active;

private:
    unsigned char unknown_69[55];
};

class Map;

class MiniMap : public HudElement {
public:
    MiniMap(ASprite *sprite, int frame, int secondFrame, int thirdFrame, int fourthFrame);
    void setMap(Map *map);
    void cleanCarForMapTracking();
    void registerForMapTracking(LevelObject *object, bool flag);
    void deregisterForMapTracking(LevelObject *object);

    unsigned char unknown_68[28];
    LevelObject *followedObject; // Meaning taken from the Miami Vindication source.
    unsigned char unknown_88[48];
};

class Gauge : public HudElement {
public:
    void triggerFlash(int period, int duration);

    unsigned char unknown_68[57];
    bool flashRequested;
    unsigned char unknown_a2[42];
};

class HealthBar : public Gauge {
public:
    HealthBar(ASprite *sprite, int frame, int secondFrame, int thirdFrame, int fourthFrame);

private:
    int unknown_cc;
};

class AbsorbtionBar : public Gauge {
public:
    AbsorbtionBar(ASprite *sprite, int frame, int secondFrame, int thirdFrame, int fourthFrame);

private:
    int unknown_cc;
};

class ArmorBar : public Gauge {
public:
    ArmorBar(ASprite *sprite, int frame, int secondFrame, int thirdFrame, int fourthFrame);

private:
    int unknown_cc;
};

class CarBar : public Gauge {
public:
    CarBar(ASprite *sprite, int frame, int secondFrame, int thirdFrame);

private:
    int unknown_cc;
};

class ThrowBar : public Gauge {
public:
    ThrowBar(ASprite *sprite, int frame, int secondFrame, int thirdFrame);

    float percent;
};

class SpyGauge : public Gauge {
public:
    SpyGauge(ASprite *sprite, int frame, int secondFrame, int thirdFrame, int fourthFrame, int fifthFrame);
    void useSpyBG();
    void useDriveBadBG();
    void useDriveWellBG();

private:
    unsigned char unknown_cc[12];
};

class Cash : public HudElement {
public:
    Cash(ASprite *sprite, int frame, int delay, int duration, int unknown);
    void setCash(int amount);

private:
    unsigned char unknown_68[60];
};

class WantedMeter : public HudElement {
public:
    WantedMeter(ASprite *sprite, int frame, int secondFrame);

private:
    unsigned char unknown_68[16];
};

class HitWarning : public HudElement {
public:
    HitWarning(ASprite *sprite, int frame);

private:
    unsigned char unknown_68[32];
};

class WeaponSelector : public HudElement {
public:
    WeaponSelector(ASprite *sprite, int frame, int secondFrame, int thirdFrame);
    void setWeapon(Weapon *weapon);
    void replaceByDefault();

private:
    unsigned char unknown_68[104];
};

class ConsumableSelector : public HudElement {
public:
    ConsumableSelector(ASprite *sprite, int frame, int secondFrame, int thirdFrame);
    void setConsumable(ConsumableType::Enum type);

private:
    unsigned char unknown_68[96];
};

class Item;
class CHudManager;

// The modes of the manager share this interface.
class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;

    void addElements(unsigned long long mask) { visibilityBits |= mask; }
    void removeElements(unsigned long long mask) { visibilityBits &= ~mask; }
    bool hasElements(unsigned long long mask) const { return (visibilityBits & mask) == mask; }

    bool visible;
    unsigned long long visibilityBits;
    CHudManager *manager;
};

class CWalkingHud : public IHud {
public:
    explicit CWalkingHud(CHudManager *manager);
    ~CWalkingHud();
    virtual void show();
    virtual void hide();

    void hide_XPERIA();
    void nearCar();
    void notNearCar();
    bool isNearCar() const;
    void nearCover(bool inCover);
    void notNearCover();
    bool isNearCover() const;
    void nearSwappableWeapon(Item *item);
    void notNearSwappableWeapon();
    bool isNearSwappableWeapon() const;
    void nearShop();
    void notNearShop();
    bool isNearShop() const;
    void nearItem();
    void notNearItem();
    bool isNearItem() const;
    void nearInteraction();
    void notNearInteraction();
    bool isNearInteraction() const;
    void setInteractionIcon(int icon);
    void showMinisave(bool show);
    void showSpyGauge(bool show);
    void showCash(bool show);
    void showSprint(bool show);
    void showGetup(bool show);
};

class CDrivingHud : public IHud {
public:
    explicit CDrivingHud(CHudManager *manager);
    ~CDrivingHud();
    virtual void show();
    virtual void hide();

    void hide_XPERIA();
    void showMinisave(bool show);
    void showSpyGauge(bool show);
    void showCash(bool show);
    void toggleAttackButton(bool show);
    void toggleCarButton(bool show);
    void toggleDrivingButtons(bool show);
};

class CFlyingHud : public IHud {
public:
    explicit CFlyingHud(CHudManager *manager);
    ~CFlyingHud();
    virtual void show();
    virtual void hide();

    void hide_XPERIA();
    void toggleAttackButton(bool show);
    void toggleCarButton(bool show);
    void toggleDrivingButtons(bool show);
};

class CSniperHud : public IHud {
public:
    explicit CSniperHud(CHudManager *manager);
    ~CSniperHud();
    virtual void show();
    virtual void hide();

    void setMode(int value) { mode = value; }

    int mode; // 1 for weapon type 27, 2 for weapon type 31.
};

class CCameraHud : public IHud {
public:
    explicit CCameraHud(CHudManager *manager);
    ~CCameraHud();
    virtual void show();
    virtual void hide();
};

class CJetpackingHud : public IHud {
public:
    explicit CJetpackingHud(CHudManager *manager);
    ~CJetpackingHud();
    virtual void show();
    virtual void hide();
};

class ITimer {
public:
    virtual ~ITimer();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime() const; // Name inferred.
};

class IDevice {
public:
    unsigned char unknown_00[28];
    ITimer *timer;
};

namespace glf {

class SimpleButton {
public:
    bool WasPressed() const;
    bool WasReleased() const;
};

class Keyboard {
public:
    unsigned char unknown_00[102];
    SimpleButton swapWeaponKey; // Meaning inferred from its use here.
};

enum InputEventType {
    TOUCH_PRESSED = 214,
    TOUCH_RELEASED = 216
};

class Gamepad {
public:
    void RaiseTouchEvent(int id, InputEventType type, unsigned int unknown, float x, float y, bool flag);
};

class InputManager {
public:
    Keyboard *GetKeyboard(unsigned int index);
    Gamepad *GetGamepad(unsigned int index);
};

class App {
public:
    static App *GetInstance();
    InputManager *GetInputMgr();
};

}

class Application : public glf::App {
public:
    static Application *GetInstance() { return s_application; }
    void GetScreenScaleFactors(float &x, float &y) const;
    void RegisterForUpdate(IUpdatable *object);
    void UnRegisterForUpdate(IUpdatable *object);
    void RegisterForDrawingOnHUD(IDrawable *object);
    void UnRegisterForDrawingOnHUD(IDrawable *object);

    static Application *s_application;

    unsigned char unknown_00[96956];
    IDevice *device;
};

class GS3DStuff {
public:
    static bool isInGame();
};

class TouchScreenBase {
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
    virtual long getTouchIDInitiatedInRegion(const Region &region) const;
    virtual long getTouchIDInRegion(const Region &region) const;

    unsigned int getTouchIDList(long *ids, unsigned int capacity) const;

    static TouchScreenBase *s_touchScreenBase;
};

class Weapon {
public:
    int getWeaponType() const;
    int getAmmoType() const;

    unsigned char unknown_00[80];
    int type;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }

    Weapon *getWeaponOfClass(Character *owner, int weaponClass) const;
    bool areAmmoUnlimited(WeaponInfos &infos) const;
    int getAmmo(int type, WeaponInfos &infos);

private:
    int unknown_00;
};

class InGameTextLayout {
public:
    void setNewObjective(int text, int unknown);
    void setMissionComplete(int text, int unknown);
    void setBigMessage(const char *text, int unknown);
    void setObjective(int text, int unknown);
    void setMissionTitle(int text);
};

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
    static MenuMgr *getInstance()
    {
        static MenuMgr mgr;
        return &mgr;
    }

    int unknown_00;
    InGameTextLayout *inGameText;
};

namespace glitch {
namespace video {

class ITexture;
void intrusive_ptr_add_ref(const ITexture *texture);
void intrusive_ptr_release(const ITexture *texture);

}
}

namespace boost {

// Player.h declares intrusive_ptr without the copy constructor that textures need.
template <>
class intrusive_ptr<glitch::video::ITexture> {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    glitch::video::ITexture *px;
};

}

namespace glitch {
namespace video {

class ITexture {
public:
    virtual ~ITexture();
    void removeFromTextureManager() const;

    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            delete this;
        } else if (references == 1) {
            // Only the texture manager still refers to this texture.
            boost::intrusive_ptr<ITexture> linked(linkedTexture);
            removeFromTextureManager();
        }
    }

private:
    mutable int references;
    unsigned char unknown_08[72];
    boost::intrusive_ptr<ITexture> linkedTexture; // Meaning inferred.
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { texture->grab(); }
inline void intrusive_ptr_release(const ITexture *texture) { texture->drop(); }

}
}

// The matrix class of the glitch engine; Player.h declares CMatrix4 without the constructor
// that is needed here.
class SpriteTransform {
public:
    SpriteTransform()
    {
        definitelyIdentity = false;
        __builtin_memset(M, 0, sizeof(M));
        M[0] = M[5] = M[10] = M[15] = 1.0f;
    }
    SpriteTransform &operator=(const SpriteTransform &other)
    {
        __builtin_memcpy(this, &other, 65); // The 16 elements and the flag.
        return *this;
    }

    void makeIdentity()
    {
        __builtin_memset(M, 0, sizeof(M));
        M[0] = M[5] = M[10] = M[15] = 1.0f;
        definitelyIdentity = true;
    }

    void setScale(const Vector3 &scale)
    {
        M[0] = scale.X;
        M[5] = scale.Y;
        M[10] = scale.Z;
        definitelyIdentity = false;
    }

    float M[16];
    bool definitelyIdentity;
};

class ASprite {
public:
    explicit ASprite(const char *path);
    virtual ~ASprite();
    void MakeImage(int image, unsigned int flags);
    static void CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture> texture);

    static SpriteTransform s_global_transform;

    unsigned char unknown_04[12];
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    unsigned char unknown_14[17];
    bool unknown_25;
    unsigned char unknown_26[18];
};

namespace std {

template <typename Iterator, typename Size>
void __introsort_loop(Iterator first, Iterator last, Size depth);

template <typename Iterator>
void __insertion_sort(Iterator first, Iterator last);

template <typename Iterator, typename T>
inline void __unguarded_linear_insert(Iterator last, T value)
{
    Iterator next = last;
    --next;
    while (value < *next) {
        *last = *next;
        last = next;
        --next;
    }
    *last = value;
}

template <typename Iterator>
inline void __unguarded_insertion_sort(Iterator first, Iterator last)
{
    for (Iterator it = first; it != last; ++it)
        std::__unguarded_linear_insert(it, *it);
}

template <typename Iterator>
inline void __final_insertion_sort(Iterator first, Iterator last)
{
    if (last - first > 16) {
        std::__insertion_sort(first, first + 16);
        std::__unguarded_insertion_sort(first + 16, last);
    } else {
        std::__insertion_sort(first, last);
    }
}

inline int __lg(int value) { return sizeof(int) * 8 - 1 - __builtin_clz(value); }

template <typename Iterator>
inline void sort(Iterator first, Iterator last)
{
    if (first != last) {
        std::__introsort_loop(first, last, std::__lg(last - first) * 2);
        std::__final_insertion_sort(first, last);
    }
}

}

class CHudManager : public IUpdatable {
public:
    enum SteeringMode {
        STEERING_1 = 0x1,
        STEERING_2 = 0x2,
        STEERING_80000 = 0x80000,
        STEERING_800000 = 0x800000
    };

    enum ThrottleMode {
        THROTTLE_C004 = 0xc004,
        THROTTLE_70000 = 0x70000,
        THROTTLE_300008 = 0x300008
    };

    CHudManager();
    virtual ~CHudManager();
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    static void displayOnMinimap(LevelObject *object, bool display, bool flag);
    static void updateGrenadeButton(void *button);
    static void drawGrenadeButton(const void *button);
    static void updateNitroButton(void *button);
    static void drawNitroButton(const void *button);
    static void updateNitroIndicatorButton(void *button);
    static void drawNitroIndicatorButton(const void *button);

    virtual void update(double elapsed);
    virtual bool canUpdate() const { return true; }

    void setSteeringMode(SteeringMode mode);
    void setThrottleMode(ThrottleMode mode);
    void init();
    void load();
    void free();
    void driving();
    void flying();
    void walking();
    void jetpacking();
    void sniping();
    void nearCar();
    void notNearCar();
    bool isNearCar() const;
    void nearCover(bool inCover);
    void notNearCover();
    bool isNearCover() const;
    void showGetup();
    void hideGetup();
    void nearSwappableWeapon(Item *item);
    void notNearSwappableWeapon();
    bool isNearSwappableWeapon() const;
    void nearShop();
    void notNearShop();
    bool isNearShop() const;
    void nearItem();
    void notNearItem();
    bool isNearItem() const;
    void nearInteraction();
    void notNearInteraction();
    bool isNearInteraction() const;
    void setInteractionIcon(int icon);
    void showMinisave();
    void hideMinisave();
    void showSprint();
    void hideSprint(bool restartTimer);
    void show();
    void hide();
    void show_XPERIA();
    void hide_XPERIA();
    void blink_XPERIA(int component);
    bool EnterVehileVisible();
    bool AttackButtonVisible();
    bool isVisible() const;
    void lock();
    void unlock();
    bool isLocked() const;
    void enable();
    void disable();
    void regDrawableComponents();
    void unregDrawableComponents();
    void regUpdatableComponents();
    void unregUpdatableComponents();
    void setHUDWeapon(Weapon *weapon);
    void setHUDConsumable(ConsumableType::Enum type);
    void lockWeaponSelector(bool locked);
    void replaceWeaponSelectorByDefault();
    bool isMinimapVisible();
    bool isWeaponVisible() const;
    bool isInWalkHud() const;
    bool isInDriveHud() const;
    bool isInFlyHud() const;
    bool isInSniperHud() const;
    bool isInCameraHud() const;
    bool isInJetpackHud() const;
    void showSpyGauge(bool show);
    void useDriveWellBGInSpyGauge();
    void useDriveBadBGInSpyGauge();
    void useSpyBGInSpyGauge();
    void showCash(bool show);
    void toggleRadioCB(bool enabled);
    void blink(int component);
    void toggleAttackButton(bool show);
    void toggleCarButton(bool show);
    void toggleDrivingButtons(bool show);
    void activateScreen();
    void deactivateScreen();
    bool isScreenActive() const;
    void pokeHealthBar(bool flash);
    void pokeAbsorbtionBar(bool flash);
    void pokeArmorBar(bool flash);
    void pokeCarBar(bool flash);
    void pokeThrowBar(bool flash);
    float getThrowBarPercent() const;
    void pokeWeaponSelector();
    void pokeCash();
    void setCash(int amount);
    void toggleSnipingScope(bool show);
    bool isVehicleButtonActive() const;
    bool isCoverButtonActive() const;
    bool isGetupButtonActive() const;
    void setMinimap(Map *map);
    void setMissionObjective(int text, int unknown);
    void setBigMessage(int text, int unknown);
    void setBigMessage(const char *text, int unknown);
    void setMessage(int text, int unknown);
    void setMissionTitle(int text);
    void ScaleMe(float x, float y);
    void toggleGrenadeButton(bool show);
    void toggleThrowBar(bool show);
    void toggleWeaponSelector(bool show);
    void toggleConsumableSelector(bool show);
    void toggleNitroIndicatorButton(bool show);
    void toggleNitroButton(bool show);
    void toggleVehicleBar(bool show);
    void toggleHealthBar(bool show);

private:
    static int getNitros(Player *player) // Name inferred; the count is stored encoded.
    {
        player->decode();
        return player->nitros;
    }

    IHud *activeHud;                                      // +4
    CWalkingHud *walkingHud;                              // +8
    CDrivingHud *drivingHud;                              // +12
    CFlyingHud *flyingHud;                                // +16
    CSniperHud *sniperHud;                                // +20
    CCameraHud *cameraHud;                                // +24
    CJetpackingHud *jetpackHud;                           // +28
    SteeringMode steeringMode;                            // +32
    ThrottleMode throttleMode;                            // +36
    Vector3 scale;                                        // +40
    ASprite *sprite;                                   // +52
    AnalogStick *stick;                                // +56
    Wheel *wheel;                                      // +60
    VirtualButton *button_40;                          // +64
    VirtualButton *button_44;                          // +68
    VirtualButton *button_48;                          // +72
    VirtualButton *button_4c;                          // +76
    VirtualButton *button_50;                          // +80
    VirtualButton *button_54;                          // +84
    VirtualButton *enterVehicleButton;                 // +88
    VirtualButton *useItemButton;                      // +92
    VirtualButton *enterShopButton;                    // +96
    VirtualButton *attackButton;                       // +100
    SlideControl *slider_68;                           // +104
    SlideControl *slider_6c;                           // +108
    SlideControl *slider_70;                           // +112
    VirtualButton *button_74;                          // +116
    VirtualButton *button_78;                          // +120
    VirtualButton *button_7c;                          // +124
    VirtualButton *button_80;                          // +128
    VirtualButton *coverButton;                        // +132
    VirtualButton *getupButton;                        // +136
    VirtualButton *grenadeButton;                      // +140
    VirtualButton *nitroButton;                        // +144
    VirtualButton *nitroIndicatorButton;               // +148
    VirtualButton *swapWeaponButton;                   // +152
    SprintButton *sprintButton;                        // +156
    VirtualButton *button_a0;                          // +160
    Radio *radio;                                      // +164
    AnimatedButton *minisaveButton;                    // +168
    HudElement *snipingScope;                          // +172
    Background *scopeBackground;                       // +176
    VirtualButton *button_b4;                          // +180
    VirtualButton *scopeAttackButton;                  // +184
    HudScreen *screen;                                 // +188
    VirtualButton *interactionButton;                  // +192
    AnimatedButton *radioButton;                       // +196
    MiniMap *minimap;                                  // +200
    HealthBar *healthBar;                              // +204
    AbsorbtionBar *absorbtionBar;                      // +208
    ArmorBar *armorBar;                                // +212
    CarBar *carBar;                                    // +216
    ThrowBar *throwBar;                                // +220
    SpyGauge *spyGauge;                                // +224
    Cash *cashIcon;                                    // +228
    Cash *cash;                                        // +232
    VirtualButton *button_ec;                          // +236
    WantedMeter *wantedMeter;                          // +240
    HitWarning *hitWarning;                            // +244
    WeaponSelector *weaponSelector;                    // +248
    ConsumableSelector *consumableSelector;            // +252
    std::vector<HudElement *, GameAllocator<HudElement *> > elements; // +256
    ITouchable *defaultReceiver;                          // +268
    unsigned int sprintHiddenTime;                        // +272
    bool locked;                                          // +276
    bool shown;                                           // +277
};

#endif
