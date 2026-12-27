// FLAGS: -O3 -fno-strict-aliasing
// Adapted from the matched Miami Vindication CFlyingHud.cpp. Rio adds the car
// and driving button groups, and hides some buttons in an airplane. The names
// of the HUD elements come from Miami.
class LevelObject {
public:
    virtual ~LevelObject();

    unsigned char unknown_04[76];
    int metatype;
};

class Vehicle : public LevelObject {
};

// Only the position of getVehicle() in the virtual table is used.
class Player : public LevelObject {
public:
    virtual void unknownSlot008();
    virtual void unknownSlot00c();
    virtual void unknownSlot010();
    virtual void unknownSlot014();
    virtual void unknownSlot018();
    virtual void unknownSlot01c();
    virtual void unknownSlot020();
    virtual void unknownSlot024();
    virtual void unknownSlot028();
    virtual void unknownSlot02c();
    virtual void unknownSlot030();
    virtual void unknownSlot034();
    virtual void unknownSlot038();
    virtual void unknownSlot03c();
    virtual void unknownSlot040();
    virtual void unknownSlot044();
    virtual void unknownSlot048();
    virtual void unknownSlot04c();
    virtual void unknownSlot050();
    virtual void unknownSlot054();
    virtual void unknownSlot058();
    virtual void unknownSlot05c();
    virtual void unknownSlot060();
    virtual void unknownSlot064();
    virtual void unknownSlot068();
    virtual void unknownSlot06c();
    virtual void unknownSlot070();
    virtual void unknownSlot074();
    virtual void unknownSlot078();
    virtual void unknownSlot07c();
    virtual void unknownSlot080();
    virtual void unknownSlot084();
    virtual void unknownSlot088();
    virtual void unknownSlot08c();
    virtual void unknownSlot090();
    virtual void unknownSlot094();
    virtual void unknownSlot098();
    virtual void unknownSlot09c();
    virtual void unknownSlot0a0();
    virtual void unknownSlot0a4();
    virtual void unknownSlot0a8();
    virtual void unknownSlot0ac();
    virtual void unknownSlot0b0();
    virtual void unknownSlot0b4();
    virtual void unknownSlot0b8();
    virtual void unknownSlot0bc();
    virtual void unknownSlot0c0();
    virtual void unknownSlot0c4();
    virtual void unknownSlot0c8();
    virtual void unknownSlot0cc();
    virtual void unknownSlot0d0();
    virtual void unknownSlot0d4();
    virtual void unknownSlot0d8();
    virtual void unknownSlot0dc();
    virtual void unknownSlot0e0();
    virtual void unknownSlot0e4();
    virtual void unknownSlot0e8();
    virtual void unknownSlot0ec();
    virtual void unknownSlot0f0();
    virtual void unknownSlot0f4();
    virtual void unknownSlot0f8();
    virtual void unknownSlot0fc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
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

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void unknownSlot0c();
    virtual void hide();
    virtual void show();
};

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
