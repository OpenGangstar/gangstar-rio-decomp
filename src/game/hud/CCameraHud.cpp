// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/hud/CCameraHud.cpp, which follows
// gangstar-wch-decomp src/game/hud/CCameraHud.cpp and IHud.h. Rio has other
// manager offsets, one more element (bit 22, inferred) and one more virtual
// function before hide and show in HudElement.

class CHudManager;

class HudElement {
public:
    virtual ~HudElement();
    virtual void unknownSlot2();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const { return visible; }
    virtual bool isWalkingHud() const { return false; }
    virtual bool isDrivingHud() const { return false; }
    virtual bool isFlyingHud() const { return false; }

protected:
    explicit IHud(CHudManager* hudManager) : visible(false), manager(hudManager) {}

    bool visible;                      // +4
    unsigned long long visibilityBits; // +8
    CHudManager* manager;              // +16
};

class CCameraHud : public IHud {
public:
    explicit CCameraHud(CHudManager* manager);
    ~CCameraHud();
    virtual void show();
    virtual void hide();
};

// Only observed manager pointer slots are accessed; concrete component types
// and the rest of CHudManager are deliberately left undeclared.
static inline HudElement* component(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
}

CCameraHud::CCameraHud(CHudManager* hudManager) : IHud(hudManager)
{
    visibilityBits = 0xa0401500ULL;
}

CCameraHud::~CCameraHud() {}

void CCameraHud::show()
{
    visible = true;
    if (visibilityBits & (1ULL << 0)) component(manager, 56)->show();
    if (visibilityBits & (1ULL << 5)) component(manager, 88)->show();
    if (visibilityBits & (1ULL << 26)) component(manager, 96)->show();
    if (visibilityBits & (1ULL << 6)) component(manager, 100)->show();
    if (visibilityBits & (1ULL << 7)) component(manager, 200)->show();
    if (visibilityBits & (1ULL << 10)) component(manager, 204)->show();
    if (visibilityBits & (1ULL << 29)) component(manager, 212)->show();
    if (visibilityBits & (1ULL << 27)) component(manager, 216)->show();
    if (visibilityBits & (1ULL << 13)) component(manager, 228)->show();
    if (visibilityBits & (1ULL << 12)) component(manager, 240)->show();
    if (visibilityBits & (1ULL << 8)) component(manager, 248)->show();
    if (visibilityBits & (1ULL << 22)) component(manager, 252)->show();
    if (visibilityBits & (1ULL << 25)) component(manager, 224)->show();
    if (visibilityBits & (1ULL << 28)) component(manager, 244)->show();
    if (visibilityBits & (1ULL << 31)) {
        component(manager, 176)->show();
        component(manager, 180)->show();
        component(manager, 184)->show();
    }
    if (visibilityBits & (1ULL << 32)) component(manager, 168)->show();
}

void CCameraHud::hide()
{
    visible = false;
    component(manager, 56)->hide();
    component(manager, 88)->hide();
    component(manager, 96)->hide();
    component(manager, 100)->hide();
    component(manager, 200)->hide();
    component(manager, 204)->hide();
    component(manager, 212)->hide();
    component(manager, 216)->hide();
    component(manager, 220)->hide();
    component(manager, 228)->hide();
    component(manager, 240)->hide();
    component(manager, 248)->hide();
    component(manager, 252)->hide();
    component(manager, 224)->hide();
    component(manager, 244)->hide();
    component(manager, 176)->hide();
    component(manager, 180)->hide();
    component(manager, 184)->hide();
    component(manager, 168)->hide();
}
