// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

#include "HudElement.h"

namespace glf {
class Rtti;
}
namespace glitch {
namespace scene {
class ISceneNode;
}
}

// FLAGS: -O3 -fno-strict-aliasing
// Adapted from the matched Miami Vindication CFlyingHud.cpp. Rio adds the car
// and driving button groups, and hides some buttons in an airplane. The names
// of the HUD elements come from Miami.
class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);

    unsigned char unknown_04[76];
    int metatype;
};

class Vehicle : public LevelObject {
};

class BoundingBox;
class Character;
class Vector3;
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
namespace video {
class IVideoDriver;
}
}

// Only the position of getVehicle() in the virtual table is used.
class Player : public LevelObject {
public:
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

    static Player *s_player;
};

class GameObjectManager {
public:
    static bool isAirplane(int metatype);
};

class DrivingControlHandler {
public:
    void enableAccelerometer();
};

class CControlManager {
public:
    int unknown_00;
    int unknown_04;
    DrivingControlHandler *driving;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17af4];
    CControlManager *controlManager;
};

void activateAccelerometer(bool active);

class CHudManager {
public:
    unsigned char unknown_00[56];
    HudElement *component56;
    HudElement *component60;
    HudElement *component64;
    HudElement *component68;
    HudElement *component72;
    HudElement *component76;
    HudElement *component80;
    HudElement *component84;
    unsigned char unknown_58[16];
    HudElement *component104;
    HudElement *component108;
    HudElement *component112;
    HudElement *component116;
    HudElement *attackButton;
    HudElement *component124;
    HudElement *component128;
    unsigned char unknown_84[32];
    HudElement *component164;
    unsigned char unknown_a8[28];
    HudElement *component196;
    HudElement *minimap;
    HudElement *healthBar;
    unsigned char unknown_d0[4];
    HudElement *armorBar;
    HudElement *carBar;
    HudElement *throwBar;
    HudElement *spyGauge;
    HudElement *cashIcon;
    unsigned char unknown_e8[8];
    HudElement *wantedMeter;
    HudElement *component244;
    HudElement *weaponSelector;
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;

protected:
    explicit IHud(CHudManager *hudManager) : visible(false), manager(hudManager) {}

    bool visible;
    unsigned long long visibilityBits;
    CHudManager *manager;
};

class CFlyingHud : public IHud {
public:
    explicit CFlyingHud(CHudManager *hudManager);
    ~CFlyingHud();
    virtual void show();
    virtual void hide();
    virtual bool isFlyingHud() const { return true; }

    void hide_XPERIA();
    void showSpyGauge(bool show);
    void showCash(bool show);
    void toggleAttackButton(bool show);
    void toggleCarButton(bool show);
    void toggleDrivingButtons(bool show);
};

CFlyingHud::CFlyingHud(CHudManager *hudManager) : IHud(hudManager)
{
    visibilityBits = 0x190f3990ull;
}

CFlyingHud::~CFlyingHud()
{
}

void CFlyingHud::show()
{
    visible = true;
    if (visibilityBits & (1ull << 0))
        manager->component56->show();
    if (visibilityBits & (1ull << 1))
        manager->component60->show();
    if (visibilityBits & (1ull << 2)) {
        manager->component72->show();
        manager->component76->show();
    }
    if (visibilityBits & (1ull << 3)) {
        manager->component80->show();
        manager->component84->show();
    }
    if (visibilityBits & (1ull << 14))
        manager->component68->show();
    if (visibilityBits & (1ull << 15))
        manager->component64->show();
    if (Player::s_player->getVehicle()
        && GameObjectManager::isAirplane(Player::s_player->getVehicle()->metatype)) {
        if (visibilityBits & (1ull << 18))
            manager->component108->show();
    } else {
        if (visibilityBits & (1ull << 18))
            manager->component104->show();
    }
    if (visibilityBits & (1ull << 19))
        manager->component112->show();
    if (visibilityBits & (1ull << 16))
        manager->attackButton->show();
    if (visibilityBits & (1ull << 17))
        manager->component116->show();
    if (visibilityBits & (1ull << 20))
        manager->component128->show();
    if (visibilityBits & (1ull << 21))
        manager->component124->show();
    if (visibilityBits & (1ull << 7))
        manager->minimap->show();
    if (visibilityBits & (1ull << 8))
        manager->weaponSelector->show();
    if (visibilityBits & (1ull << 12))
        manager->wantedMeter->show();
    if (visibilityBits & (1ull << 10))
        manager->healthBar->show();
    if (visibilityBits & (1ull << 29))
        manager->armorBar->show();
    if (visibilityBits & (1ull << 27))
        manager->carBar->show();
    if (visibilityBits & (1ull << 13))
        manager->cashIcon->show();
    if (visibilityBits & (1ull << 24))
        manager->component164->show();
    if (visibilityBits & (1ull << 25))
        manager->spyGauge->show();
    if (visibilityBits & (1ull << 28))
        manager->component244->show();
    if (Player::s_player->getVehicle()
        && GameObjectManager::isAirplane(Player::s_player->getVehicle()->metatype)) {
        manager->component60->hide();
        manager->component112->hide();
    }
    if (visibilityBits & (1ull << 4)) {
        if (Player::s_player->getVehicle()) {
            int metatype = Player::s_player->getVehicle()->metatype;
            switch (metatype) {
            case 404:
            case 496:
            case 11:
                manager->component196->show();
            }
        }
    }
    if (visibilityBits & (1ull << 23)) {
        activateAccelerometer(true);
        Application::s_application->controlManager->driving->enableAccelerometer();
    }
}

void CFlyingHud::hide()
{
    visible = false;
    manager->component56->hide();
    manager->component64->hide();
    manager->component68->hide();
    manager->component60->hide();
    manager->component72->hide();
    manager->component80->hide();
    manager->component84->hide();
    manager->component76->hide();
    manager->component104->hide();
    manager->component108->hide();
    manager->component112->hide();
    manager->component116->hide();
    manager->attackButton->hide();
    manager->component124->hide();
    manager->component128->hide();
    manager->minimap->hide();
    manager->weaponSelector->hide();
    manager->wantedMeter->hide();
    manager->healthBar->hide();
    manager->armorBar->hide();
    manager->carBar->hide();
    manager->throwBar->hide();
    manager->cashIcon->hide();
    manager->component164->hide();
    manager->spyGauge->hide();
    manager->component244->hide();
    manager->component196->hide();
}

void CFlyingHud::hide_XPERIA()
{
    visible = false;
    manager->component56->hide();
    manager->component64->hide();
    manager->component68->hide();
    manager->component60->hide();
    manager->component72->hide();
    manager->component80->hide();
    manager->component84->hide();
    manager->component76->hide();
    manager->component104->hide();
    manager->component108->hide();
    manager->component112->hide();
    manager->component116->hide();
    manager->attackButton->hide();
    manager->component124->hide();
    manager->component128->hide();
    manager->carBar->hide();
    manager->throwBar->hide();
    manager->cashIcon->hide();
    manager->spyGauge->hide();
    manager->component244->hide();
}

void CFlyingHud::showSpyGauge(bool show)
{
    if (show) {
        manager->spyGauge->show();
        visibilityBits |= 0x02000000ull;
    } else {
        manager->spyGauge->hide();
        visibilityBits &= ~0x02000000ull;
    }
}

void CFlyingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 0x2000ull;
    else
        visibilityBits &= ~0x2000ull;
}

void CFlyingHud::toggleAttackButton(bool show)
{
    if (!visible)
        return;
    if (show) {
        visibilityBits |= 0x10000ull;
        manager->attackButton->show();
    } else {
        visibilityBits &= ~0x10000ull;
        manager->attackButton->hide();
    }
}

void CFlyingHud::toggleCarButton(bool show)
{
    if (!visible)
        return;
    if (show) {
        if (visibilityBits & (1ull << 15))
            manager->component64->show();
        if (visibilityBits & (1ull << 17))
            manager->component116->show();
        if (visibilityBits & (1ull << 21))
            manager->component124->show();
    } else {
        manager->component64->hide();
        manager->component116->hide();
        manager->component124->hide();
    }
}

void CFlyingHud::toggleDrivingButtons(bool show)
{
    if (!visible)
        return;
    if (show) {
        if (visibilityBits & (1ull << 0))
            manager->component56->show();
        if (visibilityBits & (1ull << 1))
            manager->component60->show();
        if (visibilityBits & (1ull << 2)) {
            manager->component72->show();
            manager->component76->show();
        }
        if (visibilityBits & (1ull << 3)) {
            manager->component80->show();
            manager->component84->show();
        }
        if (Player::s_player->getVehicle()
            && GameObjectManager::isAirplane(Player::s_player->getVehicle()->metatype)) {
            if (visibilityBits & (1ull << 18))
                manager->component108->show();
        } else {
            if (visibilityBits & (1ull << 18))
                manager->component104->show();
        }
        if (visibilityBits & (1ull << 19))
            manager->component112->show();
        if (Player::s_player->getVehicle()
            && GameObjectManager::isAirplane(Player::s_player->getVehicle()->metatype)) {
            manager->component60->hide();
            manager->component112->hide();
        }
    } else {
        manager->component56->hide();
        manager->component60->hide();
        manager->component72->hide();
        manager->component76->hide();
        manager->component80->hide();
        manager->component84->hide();
        manager->component104->hide();
        manager->component108->hide();
        manager->component112->hide();
    }
}
