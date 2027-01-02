// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=100000 -fno-if-conversion2
//
// Radio::processTouch handles a touch of the radio: the power button, the tab and then the slider of the base class.
//
// Both unusual flags are fitted, and only the matching bytes of this function support them. They are not the flags of
// retail's file: other functions of Radio match without -fno-if-conversion2 and no longer match with it.
// - pressTab() is inferred. Retail places the test of TAB_HOVERED behind the last comparison of the tab region, so that
//   test must count as rare. A call in the "else" has this effect, and "used" makes GCC expand the helper late. Without
//   the parameter (5000 is enough) GCC keeps the call, because it is unlikely and the code would grow.
// - Without -fno-if-conversion2 the last if-conversion pass turns the block that sets TAB_HOVERED into conditional
//   instructions (4 words at +0x174). Retail keeps the branch. The source form that prevents this is not known.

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
    // Name and existence inferred from code generation, see above.
    // Stand-in for callers elsewhere in the retail file: without used 15 of the 104 words of Radio::processTouch differ.
    __attribute__((used)) void pressTab()
    {
        if (radioFlags & TAB_HOVERED) {
            radioFlags |= TAB_PRESSED;
            flags |= FLAG_USED;
        }
    }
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
        } else {
            pressTab();
        }
    }
    if (!(radioFlags & POWER_PRESSED) && !(radioFlags & TAB_PRESSED) && !(radioFlags & RADIO_OFF))
        SlideSelector::processTouch(touch);
}
