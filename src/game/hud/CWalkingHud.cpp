// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp, src/game/hud/CWalkingHud.cpp, which follows
// gangstar-wch-decomp. Rio adds item, weapon swap, get-up and interaction buttons.
// Element names that the callers do not show are placeholders by offset.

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
    virtual void getTouchRegion(); // The return type is not needed here.
    virtual void reset();
};

class VirtualButton : public HudElement {
public:
    void setFrame(int frame);
};

class Item;

// Shows the weapon that the player can pick up; the type is inferred.
class SwapWeaponButton : public HudElement {
public:
    void setItem(Item *newItem)
    {
        weapon = -1;
        item = newItem;
    }

private:
    unsigned char unknown_04[104];
    int weapon;
    Item *item;
};

class CHudManager {
public:
    unsigned char unknown_00[56];
    HudElement *stick;
    unsigned char unknown_3c[28];
    HudElement *enterCarButton;
    HudElement *useItemButton;
    HudElement *enterShopButton;
    HudElement *element_64;
    unsigned char unknown_68[28];
    VirtualButton *coverButton;
    HudElement *getupButton;
    HudElement *element_8c;
    unsigned char unknown_90[8];
    SwapWeaponButton *swapWeaponButton;
    HudElement *sprintButton;
    unsigned char unknown_a0[8];
    HudElement *minisaveButton;
    unsigned char unknown_ac[20];
    VirtualButton *interactionButton;
    unsigned char unknown_c4[4];
    HudElement *minimap;
    HudElement *element_cc;
    HudElement *element_d0;
    HudElement *element_d4;
    HudElement *element_d8;
    HudElement *element_dc;
    HudElement *spyGauge;
    HudElement *element_e4;
    unsigned char unknown_e8[8];
    HudElement *element_f0;
    HudElement *element_f4;
    HudElement *element_f8;
    HudElement *element_fc;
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
    explicit IHud(CHudManager *manager) : visible(false), manager(manager) {}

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
    virtual bool isWalkingHud() const { return true; }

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
    bool isNearShop() const;
    void notNearShop();
    void nearItem();
    bool isNearItem() const;
    void notNearItem();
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

extern bool isNearShop_XPERIA;

CWalkingHud::CWalkingHud(CHudManager *manager)
    : IHud(manager)
{
    visibilityBits = 0x40230403dc1ULL;
}

CWalkingHud::~CWalkingHud()
{
}

void CWalkingHud::show()
{
    manager->stick->reset();
    visible = true;
    if (visibilityBits & (1ULL << 0))
        manager->stick->show();
    if (visibilityBits & (1ULL << 5))
        manager->enterCarButton->show();
    if (visibilityBits & (1ULL << 9))
        manager->coverButton->show();
    if (visibilityBits & (1ULL << 38))
        manager->getupButton->show();
    if (visibilityBits & (1ULL << 39))
        manager->element_8c->show();
    if (visibilityBits & (1ULL << 34))
        manager->sprintButton->show();
    if (visibilityBits & (1ULL << 26))
        manager->enterShopButton->show();
    if (visibilityBits & (1ULL << 6))
        manager->element_64->show();
    if (visibilityBits & (1ULL << 7))
        manager->minimap->show();
    if (visibilityBits & (1ULL << 10))
        manager->element_cc->show();
    if (visibilityBits & (1ULL << 29))
        manager->element_d4->show();
    if (visibilityBits & (1ULL << 42))
        manager->element_d0->show();
    if (visibilityBits & (1ULL << 27))
        manager->element_d8->show();
    if (visibilityBits & (1ULL << 33))
        manager->element_dc->show();
    if (visibilityBits & (1ULL << 13))
        manager->element_e4->show();
    if (visibilityBits & (1ULL << 12))
        manager->element_f0->show();
    if (visibilityBits & (1ULL << 8))
        manager->element_f8->show();
    if (visibilityBits & (1ULL << 22))
        manager->element_fc->show();
    if (visibilityBits & (1ULL << 25))
        manager->spyGauge->show();
    if (visibilityBits & (1ULL << 28))
        manager->element_f4->show();
    if (visibilityBits & (1ULL << 32))
        manager->minisaveButton->show();
    if (visibilityBits & (1ULL << 35))
        manager->swapWeaponButton->show();
    if (visibilityBits & (1ULL << 36))
        manager->useItemButton->show();
    if (visibilityBits & (1ULL << 37))
        manager->interactionButton->show();
}

void CWalkingHud::hide()
{
    visible = false;
    manager->stick->hide();
    manager->enterCarButton->hide();
    manager->coverButton->hide();
    manager->getupButton->hide();
    manager->element_8c->hide();
    manager->sprintButton->hide();
    manager->enterShopButton->hide();
    manager->element_64->hide();
    manager->minimap->hide();
    manager->element_cc->hide();
    manager->element_d4->hide();
    manager->element_d0->hide();
    manager->element_d8->hide();
    manager->element_dc->hide();
    manager->element_e4->hide();
    manager->element_f0->hide();
    manager->element_f8->hide();
    manager->element_fc->hide();
    manager->spyGauge->hide();
    manager->element_f4->hide();
    manager->minisaveButton->hide();
    manager->swapWeaponButton->hide();
    manager->useItemButton->hide();
    manager->interactionButton->hide();
}

// Leaves the elements that the hardware controls do not replace.
void CWalkingHud::hide_XPERIA()
{
    visible = false;
    manager->stick->hide();
    manager->enterCarButton->hide();
    manager->coverButton->hide();
    manager->getupButton->hide();
    manager->sprintButton->hide();
    manager->enterShopButton->hide();
    manager->element_64->hide();
    manager->element_d8->hide();
    manager->spyGauge->hide();
    manager->element_f4->hide();
    manager->minisaveButton->hide();
    manager->swapWeaponButton->hide();
    manager->useItemButton->hide();
    manager->interactionButton->hide();
}

void CWalkingHud::nearCar()
{
    if (isVisible())
        manager->enterCarButton->show();
    visibilityBits |= 1ULL << 5;
}

void CWalkingHud::notNearCar()
{
    manager->enterCarButton->hide();
    visibilityBits &= ~(1ULL << 5);
}

bool CWalkingHud::isNearCar() const
{
    return manager->enterCarButton->isVisible();
}

void CWalkingHud::nearCover(bool inCover)
{
    if (isVisible()) {
        manager->coverButton->setFrame(inCover ? 180 : 179);
        manager->coverButton->show();
    }
    visibilityBits |= 1ULL << 9;
}

void CWalkingHud::notNearCover()
{
    manager->coverButton->hide();
    visibilityBits &= ~(1ULL << 9);
}

bool CWalkingHud::isNearCover() const
{
    return manager->coverButton->isVisible();
}

void CWalkingHud::nearSwappableWeapon(Item *item)
{
    if (isVisible()) {
        manager->swapWeaponButton->setItem(item);
        manager->swapWeaponButton->show();
    }
    visibilityBits |= 1ULL << 35;
}

void CWalkingHud::notNearSwappableWeapon()
{
    manager->swapWeaponButton->hide();
    visibilityBits &= ~(1ULL << 35);
}

bool CWalkingHud::isNearSwappableWeapon() const
{
    return manager->swapWeaponButton->isVisible();
}

void CWalkingHud::nearShop()
{
    isNearShop_XPERIA = true;
    if (isVisible())
        manager->enterShopButton->show();
    visibilityBits |= 1ULL << 26;
}

bool CWalkingHud::isNearShop() const
{
    bool isNear = isNearShop_XPERIA;
    if (!isNear)
        isNear = manager->enterShopButton->isVisible();
    return isNear;
}

void CWalkingHud::notNearShop()
{
    isNearShop_XPERIA = false;
    manager->enterShopButton->hide();
    visibilityBits &= ~(1ULL << 26);
}

void CWalkingHud::nearItem()
{
    if (isVisible())
        manager->useItemButton->show();
    visibilityBits |= 1ULL << 36;
}

bool CWalkingHud::isNearItem() const
{
    return manager->useItemButton->isVisible();
}

void CWalkingHud::notNearItem()
{
    manager->useItemButton->hide();
    visibilityBits &= ~(1ULL << 36);
}

void CWalkingHud::nearInteraction()
{
    if (isVisible())
        manager->interactionButton->show();
    visibilityBits |= 1ULL << 36;
}

void CWalkingHud::notNearInteraction()
{
    manager->interactionButton->hide();
    visibilityBits &= ~(1ULL << 36);
}

bool CWalkingHud::isNearInteraction() const
{
    return manager->interactionButton->isVisible();
}

void CWalkingHud::setInteractionIcon(int icon)
{
    manager->interactionButton->setFrame(icon);
}

void CWalkingHud::showMinisave(bool show)
{
    if (show) {
        if (isVisible())
            manager->minisaveButton->show();
        visibilityBits |= 1ULL << 32;
    } else {
        manager->minisaveButton->hide();
        visibilityBits &= ~(1ULL << 32);
    }
}

void CWalkingHud::showSpyGauge(bool show)
{
    if (show) {
        manager->spyGauge->show();
        visibilityBits |= 1ULL << 25;
    } else {
        manager->spyGauge->hide();
        visibilityBits &= ~(1ULL << 25);
    }
}

void CWalkingHud::showCash(bool show)
{
    if (show)
        visibilityBits |= 1ULL << 13;
    else
        visibilityBits &= ~(1ULL << 13);
}

void CWalkingHud::showSprint(bool show)
{
    if (show) {
        if (isVisible())
            manager->sprintButton->show();
        visibilityBits |= 1ULL << 34;
    } else {
        manager->sprintButton->hide();
        visibilityBits &= ~(1ULL << 34);
    }
}

void CWalkingHud::showGetup(bool show)
{
    if (show) {
        if (isVisible())
            manager->getupButton->show();
        visibilityBits |= 1ULL << 38;
    } else {
        manager->getupButton->hide();
        visibilityBits &= ~(1ULL << 38);
    }
}
