// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/hud/CDrivingHud.cpp.
// Class views are partial; unknown slots follow the retail vtables.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

#include "HudElement.h"

class LevelObject {
public:
    unsigned char unknown_00[80];
    int metatype;
};

class BoundingBox;
class Character;
class Rtti;
class Vector3;
class Vehicle;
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
namespace video {
class IVideoDriver;
}
}

class Player {
public:
    enum { FLAG_IN_VEHICLE = 256 };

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
    virtual LevelObject *getVehicle() const;

    static Player *s_player;

    bool hasFlags(unsigned long long mask) const { return (flags & mask) == mask; }

    unsigned char unknownData_04[1796];
    int unknown_708; // retail tests it as a number, which sets the order of the blocks of show
    unsigned char unknown_70c[428];
    unsigned long long flags;
};

class DrivingControlHandler {
public:
    void enableAccelerometer();
};

struct ControlManager {
    unsigned char unknown_00[8];
    DrivingControlHandler *drivingHandler;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[97012];
    ControlManager *controlManager;
};

void activateAccelerometer(bool enable);

// The elements carry their offsets as names.
class CHudManager {
public:
    unsigned char unknown_00[36];
    int throttleMode;
    unsigned char unknown_28[16];
    HudElement *element56;
    HudElement *element60;
    HudElement *element64;
    HudElement *element68;
    HudElement *element72;
    HudElement *element76;
    HudElement *element80;
    HudElement *element84;
    unsigned char unknown_58[16];
    HudElement *element104;
    unsigned char unknown_6c[4];
    HudElement *element112;
    HudElement *element116;
    HudElement *element120;
    HudElement *element124;
    HudElement *element128;
    unsigned char unknown_84[12];
    HudElement *element144;
    HudElement *element148;
    unsigned char unknown_98[12];
    HudElement *element164;
    HudElement *element168;
    unsigned char unknown_ac[24];
    HudElement *element196;
    HudElement *element200;
    HudElement *element204;
    unsigned char unknown_d0[4];
    HudElement *element212;
    HudElement *element216;
    HudElement *element220;
    HudElement *element224;
    HudElement *element228;
    unsigned char unknown_e8[8];
    HudElement *element240;
    HudElement *element244;
    HudElement *element248;
};

class IHud {
public:
    explicit IHud(CHudManager *manager) : visible(false), manager(manager) {}
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const { return visible; }
    virtual bool isWalkingHud() const { return false; }
    virtual bool isDrivingHud() const { return false; }
    virtual bool isFlyingHud() const { return false; }

protected:

    bool visible;
    unsigned long long visibilityBits;
    CHudManager *manager;
};

class CDrivingHud : public IHud {
public:
    explicit CDrivingHud(CHudManager *manager);
    ~CDrivingHud();
    virtual void show();
    virtual void hide();
    virtual bool isDrivingHud() const;
    void hide_XPERIA();
    void showSpyGauge(bool show);
    void showMinisave(bool show);
    void showCash(bool show);
    void toggleAttackButton(bool show);
    void toggleCarButton(bool show);
    void toggleDrivingButtons(bool show);
};

bool CDrivingHud::isDrivingHud() const
{
    return true;
}

CDrivingHud::CDrivingHud(CHudManager *manager) : IHud(manager)
{
    visibilityBits = 0x19b03998ULL;
}

CDrivingHud::~CDrivingHud()
{
}

void CDrivingHud::show()
{
    visible = true;
    if (Player::s_player->hasFlags(Player::FLAG_IN_VEHICLE) && Player::s_player->unknown_708 == 0) {
        if (visibilityBits & (1ULL << 0))
            manager->element56->show();
        if (visibilityBits & (1ULL << 1))
            manager->element60->show();
        if (visibilityBits & (1ULL << 2)) {
            manager->element72->show();
            manager->element76->show();
        }
        if (visibilityBits & (1ULL << 3)) {
            manager->element80->show();
            manager->element84->show();
        }
        if (visibilityBits & (1ULL << 15))
            manager->element64->show();
        if (visibilityBits & (1ULL << 18))
            manager->element104->show();
        if (visibilityBits & (1ULL << 19))
            manager->element112->show();
        if (visibilityBits & (1ULL << 17))
            manager->element116->show();
        if (visibilityBits & (1ULL << 21))
            manager->element124->show();
        if (visibilityBits & (1ULL << 41))
            manager->element144->show();
    }
    if (visibilityBits & (1ULL << 14))
        manager->element68->show();
    if (visibilityBits & (1ULL << 16))
        manager->element120->show();
    if (visibilityBits & (1ULL << 20))
        manager->element128->show();
    if (visibilityBits & (1ULL << 7))
        manager->element200->show();
    if (visibilityBits & (1ULL << 8))
        manager->element248->show();
    if (visibilityBits & (1ULL << 12))
        manager->element240->show();
    if (visibilityBits & (1ULL << 10))
        manager->element204->show();
    if (visibilityBits & (1ULL << 29))
        manager->element212->show();
    if (visibilityBits & (1ULL << 27))
        manager->element216->show();
    if (visibilityBits & (1ULL << 13))
        manager->element228->show();
    if (visibilityBits & (1ULL << 24))
        manager->element164->show();
    if (visibilityBits & (1ULL << 25))
        manager->element224->show();
    if (visibilityBits & (1ULL << 28))
        manager->element244->show();
    if (visibilityBits & (1ULL << 32))
        manager->element168->show();
    if (visibilityBits & (1ULL << 4)) {
        if (Player::s_player->getVehicle()) {
            switch (Player::s_player->getVehicle()->metatype) {
            case 404:
            case 496:
            case 11:
                manager->element196->show();
                break;
            }
        }
    }
    if (visibilityBits & (1ULL << 23)) {
        activateAccelerometer(true);
        Application::GetInstance()->controlManager->drivingHandler->enableAccelerometer();
    }
}

void CDrivingHud::hide()
{
    visible = false;
    manager->element56->hide();
    manager->element64->hide();
    manager->element68->hide();
    manager->element60->hide();
    manager->element72->hide();
    manager->element80->hide();
    manager->element84->hide();
    manager->element76->hide();
    manager->element104->hide();
    manager->element112->hide();
    manager->element116->hide();
    manager->element120->hide();
    manager->element124->hide();
    manager->element128->hide();
    manager->element200->hide();
    manager->element248->hide();
    manager->element240->hide();
    manager->element204->hide();
    manager->element212->hide();
    manager->element216->hide();
    manager->element220->hide();
    manager->element228->hide();
    manager->element164->hide();
    manager->element224->hide();
    manager->element244->hide();
    manager->element196->hide();
    manager->element168->hide();
    manager->element144->hide();
    manager->element148->hide();
}

void CDrivingHud::hide_XPERIA()
{
    visible = false;
    manager->element56->hide();
    manager->element64->hide();
    manager->element68->hide();
    manager->element60->hide();
    manager->element72->hide();
    manager->element80->hide();
    manager->element84->hide();
    manager->element76->hide();
    manager->element104->hide();
    manager->element112->hide();
    manager->element116->hide();
    manager->element120->hide();
    manager->element124->hide();
    manager->element128->hide();
    manager->element216->hide();
    manager->element220->hide();
    manager->element224->hide();
    manager->element244->hide();
}

void CDrivingHud::showSpyGauge(bool show)
{
    if (show) {
        manager->element224->show();
        visibilityBits |= 1ULL << 25;
    } else {
        manager->element224->hide();
        visibilityBits &= ~(1ULL << 25);
    }
}

void CDrivingHud::showMinisave(bool show)
{
    if (show) {
        if (isVisible())
            manager->element168->show();
        visibilityBits |= 1ULL << 32;
    } else {
        manager->element168->hide();
        visibilityBits &= ~(1ULL << 32);
    }
}

void CDrivingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 1ULL << 13;
    else
        visibilityBits &= ~(1ULL << 13);
}

void CDrivingHud::toggleAttackButton(bool show)
{
    if (!visible)
        return;
    if (show) {
        switch (manager->throttleMode) {
        case 0x70000:
            visibilityBits |= 1ULL << 16;
            manager->element120->show();
            break;
        case 0x300008:
            visibilityBits |= 1ULL << 20;
            manager->element128->show();
            break;
        case 0xc004:
            visibilityBits |= 1ULL << 14;
            manager->element68->show();
            break;
        }
    } else {
        switch (manager->throttleMode) {
        case 0x70000:
            visibilityBits &= ~(1ULL << 16);
            manager->element120->hide();
            break;
        case 0x300008:
            visibilityBits &= ~(1ULL << 20);
            manager->element128->hide();
            break;
        case 0xc004:
            visibilityBits &= ~(1ULL << 14);
            manager->element68->hide();
            break;
        }
    }
}

void CDrivingHud::toggleCarButton(bool show)
{
    if (!visible)
        return;
    if (show) {
        if (visibilityBits & (1ULL << 15))
            manager->element64->show();
        if (visibilityBits & (1ULL << 17))
            manager->element116->show();
        if (visibilityBits & (1ULL << 21))
            manager->element124->show();
    } else {
        manager->element64->hide();
        manager->element116->hide();
        manager->element124->hide();
    }
}

void CDrivingHud::toggleDrivingButtons(bool show)
{
    if (!visible)
        return;
    if (show) {
        if (visibilityBits & (1ULL << 0))
            manager->element56->show();
        if (visibilityBits & (1ULL << 1))
            manager->element60->show();
        if (visibilityBits & (1ULL << 2)) {
            manager->element72->show();
            manager->element76->show();
        }
        if (visibilityBits & (1ULL << 3)) {
            manager->element80->show();
            manager->element84->show();
        }
        if (visibilityBits & (1ULL << 18))
            manager->element104->show();
        if (visibilityBits & (1ULL << 19))
            manager->element112->show();
        if (visibilityBits & (1ULL << 41))
            manager->element144->show();
    } else {
        manager->element56->hide();
        manager->element60->hide();
        manager->element72->hide();
        manager->element76->hide();
        manager->element80->hide();
        manager->element84->hide();
        manager->element104->hide();
        manager->element112->hide();
        manager->element144->hide();
        manager->element148->hide();
    }
}
