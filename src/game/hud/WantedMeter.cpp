// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/hud/WantedMeter.cpp. Rio draws the
// stars as one clipped frame instead of five animated objects, so only the
// class skeleton is shared.

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

// The sprite tables are unaligned.
struct SpriteFrame {
    unsigned char unknown_00[20];
    short firstFModule;
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;
    short x;
    short y;
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown_00[6];
    short width;
    short height;
} __attribute__((packed));

class ASprite {
public:
    const SpriteFrame *GetFrame(int frame) const;
    const SpriteFModule *GetFModule(int fmodule) const;
    const SpriteModule *GetModule(int module) const;
    void PaintFrame(int frame, int x, int y, int flags) const;

    void setClip(int left, int top, int right, int bottom)
    {
        clipLeft = left;
        clipTop = top;
        clipRight = right;
        clipBottom = bottom;
    }

private:
    unsigned char unknown_00[40];
    int clipLeft;
    int clipTop;
    int clipRight;
    int clipBottom;
};

struct HudTouchRegion;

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

private:
    int unknown_04;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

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
    virtual HudTouchRegion getTouchRegion();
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

protected:
    unsigned char unknown_10[20];
    unsigned int flags;  // bit 0 is set while the element is active
    int unknown_28;
    ASprite *sprite;
    int frame;
    unsigned char unknown_34[52];
};

class Application {
public:
    bool IsSecondScreenOn() const;
    bool IsRenderingOnSecondScreen() const;
    void GetSecondScreenSafeArea(int &x, int &y) const;

    static Application *s_application;
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[40];
    float scaleX;
    float scaleY;
};

class WantedLevelManager {
public:
    WantedLevelManager();
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager;
        return sWlm;
    }
    int getWantedLevel() const { return wantedLevel; }

private:
    int unknown_00;
    int wantedLevel;
    unsigned char unknown_08[120];

    static WantedLevelManager *sWlm;
};

class WantedMeter : public HudElement {
public:
    WantedMeter(ASprite *sprite, int emptyFrame, int fullFrame);
    virtual ~WantedMeter();
    virtual void update(double elapsed);
    virtual void draw2d() const;

private:
    int fullFrame;
    int unknown_6c;
    int starWidth;
    float clipScale;
};

WantedMeter::WantedMeter(ASprite *sprite, int emptyFrame, int fullFrame)
    : HudElement(sprite, emptyFrame, true), fullFrame(fullFrame), unknown_6c(0), starWidth(0), clipScale(100.0f)
{
    const SpriteFrame *frameData = this->sprite->GetFrame(fullFrame);
    const SpriteFModule *first = this->sprite->GetFModule(frameData->firstFModule);
    const SpriteModule *module = this->sprite->GetModule(first->module);
    starWidth = static_cast<short>(module->width / 5);
}

WantedMeter::~WantedMeter() {}

void WantedMeter::update(double) {}

// Moves a sprite position to the second screen: the safe area offset, plus the growth of the position by the scale.
// The name is inferred. draw2d uses it for y only; the operand order of the retail code shows the same formula inline for x.
inline int place(int offset, float scale, int position)
{
    return static_cast<int>(offset * scale + position * (scale - 1.0f));
}

void WantedMeter::draw2d() const
{
    // Compared as a signed number: GCC then expects the element to be shown, and shares one epilogue as retail does.
    if (static_cast<int>(flags & 1) > 0) {
        int offsetX = 0;
        int offsetY = 0;
        float scaleY = 1.0f;
        float scaleX = 1.0f;
        if (Application::s_application->IsSecondScreenOn()) {
            const CHudManager *hud = CHudManager::getInstance();
            scaleX = hud->scaleX;
            scaleY = hud->scaleY;
            if (Application::s_application->IsRenderingOnSecondScreen())
                Application::s_application->GetSecondScreenSafeArea(offsetX, offsetY);
        }
        int level = WantedLevelManager::getInstance()->getWantedLevel();
        const SpriteFrame *frameData = sprite->GetFrame(fullFrame);
        const SpriteFModule *first = sprite->GetFModule(frameData->firstFModule);
        float width = level * starWidth;
        sprite->setClip(0, 0, static_cast<int>(width), -1);
        sprite->PaintFrame(frame, static_cast<int>(offsetX * scaleX + first->x * (scaleX - 1.0f)),
                           place(offsetY, scaleY, first->y), 0);
        sprite->setClip(0, 0, static_cast<int>(width * clipScale), -1);
        sprite->PaintFrame(fullFrame, static_cast<int>(offsetX * scaleX + first->x * (scaleX - 1.0f)),
                           place(offsetY, scaleY, first->y), 0);
        sprite->setClip(0, 0, -1, -1);
    }
}
