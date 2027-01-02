// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Radio::processTouch (0x436ea0, 416 bytes): 15 of 104 words differ. Retail places the last comparison of
// the tab region before the block that tests TAB_HOVERED; this version places it after that block, where
// the assembler output then uses conditional instructions instead of a branch.
// Separate returns in contains() change nothing; -fno-early-inlining gives 412 bytes.
// Round 12, three attempts. The cause is the estimate of the block that tests TAB_HOVERED (-fdump-rtl-bbro): 594 of
// 10000 is above the limit of 500 for the third round of block placement, so the block goes before the last comparison (297),
// which retail places first. Retail must reach it in less than 42 percent of the cases in which FLAG_USED is not set, here
// 50 percent. Joined conditions with "else" raise the estimate to 892 (same 15 words), two separate conditions
// give 428 bytes, and contains() with "used" weighs every comparison 61 percent, which turns all branches round (412).
// Round 13, six attempts. The cause is confirmed: when the test of TAB_HOVERED is the body of a helper that is called in
// the "else" and not expanded early, its block is estimated at 345 (29 percent, because it starts with a call), and all
// blocks stand in the order of retail. But GCC then keeps the call ("call is unlikely and code size would grow": 7
// instructions, growth 2 to 4), which gives 404 or 412 bytes. The helper must be expanded late and without growth. The whole block
// in a late helper estimates the test at 61 percent (49 words), separate returns give 380 bytes, one helper with a result
// for both buttons 412, and one helper without a result in both branches 396.
class LevelObject;

class ASprite;

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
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

// The retail names of the members and of contains() are unknown.
namespace glitch { namespace core {
template <class T> class rect {
public:
    rect() : left(0.0f), top(0.0f), right(0.0f), bottom(0.0f) {}
    bool contains(T x, T y) const
    {
        if (!(x >= left && y >= top && x <= right && y <= bottom))
            return false;
        return true;
    }

    T left;
    T top;
    T right;
    T bottom;
};
} }

typedef glitch::core::rect<float> TouchRegion;

// The virtual functions follow the retail vtable slot for slot.
class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    virtual ~HudElement();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual bool isLocked() const;
    virtual TouchRegion getTouchRegion();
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

    void calculateFrameRegion(glitch::core::rect<float> &region, int frame) const;

protected:
    enum { FLAG_VISIBLE = 1, FLAG_USED = 2 };

    unsigned char unknown_10[20];
    unsigned int flags;
    int unknown_28;
    ASprite *sprite;
    int frame;
    int unknown_34;
    int unknown_38;
    int unknown_3c;
    int unknown_40;
    unsigned char unknown_44[16];
    int flashTime;
};

// The file format does not align the 16-bit fields.
struct SpriteFrame {
    unsigned char unknown_00[20];
    short firstModule;
} __attribute__((packed));

struct FModule {
    unsigned char index;
    unsigned char flags;
    short x;
    short y;
} __attribute__((packed));

class SlideSelector : public HudElement {
public:
    enum eEventType { EVENT_SLIDE = 2 };
    enum eEventAction { ACTION_NONE, ACTION_PREVIEW, ACTION_COMMIT };

    SlideSelector(ASprite *sprite, int frame, int unknown_1, int unknown_2);
    virtual ~SlideSelector();
    virtual void update(double elapsed);
    virtual bool isVisible() const;
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;
    virtual int getNextIcon(int icon) = 0;
    virtual int getPrevIcon(int icon) = 0;
    virtual void notify(eEventType type, eEventAction action) = 0;

    short getModuleWidth(int frame);

protected:
    TouchRegion region;
    int savedIcon;
    int icon;
    int unknown_70;
    unsigned char unknown_74[60];
    TouchRegion unknown_b0;
};

class ASprite {
public:
    int GetAnimIdx(const char *label);
    int GetFrameFromAFrame(int animation, int index) const;
    const SpriteFrame *GetFrame(int frame) const;
    const FModule *GetFModule(int module) const;
};

namespace glf {
template <class T> struct Point {
    T x;
    T y;
};
}

class TouchScreenBase {
public:
    virtual void slot_000();
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual void slot_018();
    virtual void slot_01c();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_02c();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual const glf::Point<short> *getTouchPoint(long touch);

    static TouchScreenBase *s_touchScreenBase;
};

namespace vox {
class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};
}

void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
inline void *operator new(unsigned int size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }

class SoundManager {
public:
    explicit SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    const char *getStationIconLabel(int station) const;
    void changeRadioStation(int station, bool unknown);
    void playRadio(int station);
    void stopRadio();
    int getStationCount() const { return stationCount; }
    int getCurrentStation() const { return currentStation; }

    static SoundManager *s_soundManager;

private:
    unsigned char unknown_000[192];
    int currentStation;
    unsigned char unknown_0c4[96];
    int stationCount;
    unsigned char unknown_128[48];
};

class Vehicle {
public:
    static bool s_radioOn;
};

class Radio : public SlideSelector {
public:
    Radio(ASprite *sprite, const int *frames);
    virtual ~Radio() {}
    virtual void update(double elapsed);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;
    virtual int getNextIcon(int icon);
    virtual int getPrevIcon(int icon);
    virtual void notify(eEventType type, eEventAction action);

    void showRadio();
    void hideRadio();
    void setStation(int station);

private:
    enum {
        RADIO_OFF = 0x1,
        POWER_PRESSED = 0x4,
        POWER_HOVERED = 0x8,
        TAB_PRESSED = 0x10,
        TAB_HOVERED = 0x20,
        HIDING = 0x40,
        SHOWING = 0x80,
        HIDDEN = 0x100
    };

    void animateSlide(double elapsed);
    int translateStationToFrame(int station) const;
    int translateFrameToStation(int frame) const;

    unsigned int radioFlags;
    int onFrame;
    int offFrame;
    int unknown_cc;
    int unknown_d0;
    int unknown_d4;
    int unknown_d8;
    int unknown_dc;
    TouchRegion powerRegion;
    TouchRegion tabRegion;
    TouchRegion slideRegion;  // name inferred
    double slideTime;
    double slideSpeed;
    double slideDuration;
    int slideOffset;
    int unknown_12c;
};

void Radio::processTouch(long touch)
{
    if (!(flags & FLAG_VISIBLE))
        return;
    if (radioFlags & HIDDEN) {
        radioFlags |= TAB_PRESSED | TAB_HOVERED;
        flags |= FLAG_USED;
        return;
    }

    const glf::Point<short> *point = TouchScreenBase::s_touchScreenBase->getTouchPoint(touch);
    if (powerRegion.contains(point->x, point->y))
        radioFlags |= POWER_HOVERED;
    else
        radioFlags &= ~POWER_HOVERED;
    if (tabRegion.contains(point->x, point->y))
        radioFlags |= TAB_HOVERED;
    else
        radioFlags &= ~TAB_HOVERED;

    if (!(flags & FLAG_USED)) {
        if (radioFlags & POWER_HOVERED) {
            radioFlags |= POWER_PRESSED;
            flags |= FLAG_USED;
        } else if (radioFlags & TAB_HOVERED) {
            radioFlags |= TAB_PRESSED;
            flags |= FLAG_USED;
        }
    }
    if (!(radioFlags & POWER_PRESSED) && !(radioFlags & TAB_PRESSED) && !(radioFlags & RADIO_OFF))
        SlideSelector::processTouch(touch);
}
