// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Adapted from the matched Rio CSniperHud.cpp and CFlyingHud.cpp. The jetpack HUD
// does not exist in the sibling games. Element names come from Miami Vindication.

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual void getTouchRegion();
    virtual void reset();
};

class CHudManager {
public:
    unsigned char unknown_00[56];
    HudElement *component56;
    unsigned char unknown_3c[28];
    HudElement *component88;
    HudElement *component92;
    unsigned char unknown_60[4];
    HudElement *component100;
    unsigned char unknown_68[48];
    HudElement *component152;
    unsigned char unknown_9c[4];
    HudElement *component160;
    HudElement *component164;
    unsigned char unknown_a8[32];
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
    HudElement *component252;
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

class CJetpackingHud : public IHud {
public:
    explicit CJetpackingHud(CHudManager *hudManager);
    ~CJetpackingHud();
    virtual void show();
    virtual void hide();

    void showSpyGauge(bool show);
    void showCash(bool show);
};

CJetpackingHud::CJetpackingHud(CHudManager *hudManager) : IHud(hudManager)
{
    visibilityBits = 0x10231403df1ULL;
}

CJetpackingHud::~CJetpackingHud()
{
}

void CJetpackingHud::show()
{
    manager->component56->reset();
    visible = true;
    if (visibilityBits & (1ULL << 0))
        manager->component56->show();
    if (visibilityBits & (1ULL << 5))
        manager->component88->show();
    if (visibilityBits & (1ULL << 40))
        manager->component160->show();
    if (visibilityBits & (1ULL << 6))
        manager->component100->show();
    if (visibilityBits & (1ULL << 7))
        manager->minimap->show();
    if (visibilityBits & (1ULL << 10))
        manager->healthBar->show();
    if (visibilityBits & (1ULL << 29))
        manager->armorBar->show();
    if (visibilityBits & (1ULL << 27))
        manager->carBar->show();
    if (visibilityBits & (1ULL << 33))
        manager->throwBar->show();
    if (visibilityBits & (1ULL << 13))
        manager->cashIcon->show();
    if (visibilityBits & (1ULL << 12))
        manager->wantedMeter->show();
    if (visibilityBits & (1ULL << 8))
        manager->weaponSelector->show();
    if (visibilityBits & (1ULL << 25))
        manager->spyGauge->show();
    if (visibilityBits & (1ULL << 28))
        manager->component244->show();
    if (visibilityBits & (1ULL << 35))
        manager->component152->show();
    if (visibilityBits & (1ULL << 24))
        manager->component164->show();
    if (visibilityBits & (1ULL << 22))
        manager->component252->show();
    if (visibilityBits & (1ULL << 23)) {
        activateAccelerometer(true);
        Application::s_application->controlManager->driving->enableAccelerometer();
    }
}

void CJetpackingHud::hide()
{
    visible = false;
    manager->component56->hide();
    manager->component88->hide();
    manager->component160->hide();
    manager->component100->hide();
    manager->minimap->hide();
    manager->healthBar->hide();
    manager->armorBar->hide();
    manager->carBar->hide();
    manager->throwBar->hide();
    manager->cashIcon->hide();
    manager->wantedMeter->hide();
    manager->weaponSelector->hide();
    manager->spyGauge->hide();
    manager->component244->hide();
    manager->component92->hide();
    manager->component164->hide();
    manager->component252->hide();
}

void CJetpackingHud::showSpyGauge(bool show)
{
    if (show) {
        manager->spyGauge->show();
        visibilityBits |= 1ULL << 25;
    } else {
        manager->spyGauge->hide();
        visibilityBits &= ~(1ULL << 25);
    }
}

void CJetpackingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 1ULL << 13;
    else
        visibilityBits &= ~(1ULL << 13);
}
