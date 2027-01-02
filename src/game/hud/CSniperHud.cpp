// FLAGS: -O3 -fno-strict-aliasing --param large-unit-insns=100 --param inline-unit-growth=5
// The inlining limits are fitted, a stand-in for the size of the original file: without the first CSniperHud::show has 988
// bytes in place of 868.
// The unit growth limit keeps MenuMgr::getInstance out of line in show, as in retail.

class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void unknown_0c();
    virtual void hide();
    virtual void show();
};

class CHudManager {
public:
    unsigned char unknown_00[56];
    HudElement *element_38;
    unsigned char unknown_3c[28];
    HudElement *element_58;
    unsigned char unknown_5c[4];
    HudElement *element_60;
    HudElement *element_64;
    unsigned char unknown_68[64];
    HudElement *element_a8;
    unsigned char unknown_ac[28];
    HudElement *element_c8;
    HudElement *element_cc;
    unsigned char unknown_d0[4];
    HudElement *element_d4;
    HudElement *element_d8;
    HudElement *element_dc;
    HudElement *element_e0;
    HudElement *element_e4;
    unsigned char unknown_e8[8];
    HudElement *element_f0;
    HudElement *element_f4;
    HudElement *element_f8;
};

class InGameTextLayout {
public:
    void showSniper(bool visible, int unknown);
};

class MenuMgr {
public:
    static MenuMgr *getInstance()
    {
        static MenuMgr mgr;
        return &mgr;
    }

    MenuMgr();
    ~MenuMgr();
    InGameTextLayout *getInGameTextLayout() { return textLayout; }

private:
    unsigned char unknown_00[4];
    InGameTextLayout *textLayout;
    unsigned char unknown_08[4]; // the full size is unknown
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

class CSniperHud : public IHud {
public:
    explicit CSniperHud(CHudManager *hudManager);
    ~CSniperHud();
    virtual void show();
    virtual void hide();

private:
    int unknown_14;
};

CSniperHud::CSniperHud(CHudManager *hudManager) : IHud(hudManager), unknown_14(0)
{
    visibilityBits = 0x60001d00ULL;
}

CSniperHud::~CSniperHud()
{
}

void CSniperHud::show()
{
    visible = true;
    if (visibilityBits & (1ULL << 0))
        manager->element_38->show();
    if (visibilityBits & (1ULL << 5))
        manager->element_58->show();
    if (visibilityBits & (1ULL << 26))
        manager->element_60->show();
    if (visibilityBits & (1ULL << 6))
        manager->element_64->show();
    if (visibilityBits & (1ULL << 7))
        manager->element_c8->show();
    if (visibilityBits & (1ULL << 10))
        manager->element_cc->show();
    if (visibilityBits & (1ULL << 29))
        manager->element_d4->show();
    if (visibilityBits & (1ULL << 27))
        manager->element_d8->show();
    if (visibilityBits & (1ULL << 13))
        manager->element_e4->show();
    if (visibilityBits & (1ULL << 12))
        manager->element_f0->show();
    if (visibilityBits & (1ULL << 8))
        manager->element_f8->show();
    if (visibilityBits & (1ULL << 25))
        manager->element_e0->show();
    if (visibilityBits & (1ULL << 28))
        manager->element_f4->show();
    if (visibilityBits & (1ULL << 32))
        manager->element_a8->show();
    if (visibilityBits & (1ULL << 30))
        MenuMgr::getInstance()->getInGameTextLayout()->showSniper(true, unknown_14);
}

void CSniperHud::hide()
{
    visible = false;
    manager->element_38->hide();
    manager->element_58->hide();
    manager->element_60->hide();
    manager->element_64->hide();
    manager->element_c8->hide();
    manager->element_cc->hide();
    manager->element_d4->hide();
    manager->element_d8->hide();
    manager->element_dc->hide();
    manager->element_e4->hide();
    manager->element_f0->hide();
    manager->element_f8->hide();
    manager->element_e0->hide();
    manager->element_f4->hide();
    manager->element_a8->hide();
    MenuMgr::getInstance()->getInGameTextLayout()->showSniper(false, unknown_14);
}
