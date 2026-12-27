// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: show only: 1704 bytes, retail 1700. Retail keeps the call for element56 inline after its test; GCC moves it to the end of the function here, like the other calls.
// The other functions here also exist in src/game and match.
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/hud/CDrivingHud.cpp.
// Class views are partial; unknown slots follow the retail vtables.
class HudElement {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void hide();
    virtual void show();
};

class LevelObject {
public:
    unsigned char unknown_00[80];
    int metatype;
};

class Player {
public:
    enum { FLAG_IN_VEHICLE = 256 };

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
    virtual LevelObject *getVehicle() const;

    static Player *s_player;

    bool hasFlags(unsigned long long mask) const { return (flags & mask) == mask; }

    unsigned char unknownData_04[1796];
    void *unknown_708;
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
    virtual bool isDrivingHud() const = 0;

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
    if (Player::s_player->hasFlags(Player::FLAG_IN_VEHICLE))
    if (!Player::s_player->unknown_708) {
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
