// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=1 --param inline-unit-growth=20
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// Radio::processTouchRelease() has 440 bytes in place of 276.
// Adapted from gangstar-mv-decomp src/game/audio/Radio.cpp; Rio replaces the
// swipe button by a slide selector, so most of the logic follows Rio.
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
    bool contains(T x, T y) const { return x >= left && y >= top && x <= right && y <= bottom; }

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

struct FModule {
    unsigned char index;
    unsigned char flags;
    unsigned char x[2];
    unsigned char y[2];
};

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
    float unknown_100;
    float unknown_104;
    float unknown_108;
    float unknown_10c;
    double slideTime;
    double slideSpeed;
    double slideDuration;
    int slideOffset;
    int unknown_12c;
};

void Radio::update(double elapsed)
{
    if (!(flags & FLAG_VISIBLE))
        return;
    if (radioFlags & HIDDEN)
        return;
    if (radioFlags & (HIDING | SHOWING))
        animateSlide(elapsed);
    else
        SlideSelector::update(elapsed);
}

void Radio::hideRadio()
{
    radioFlags &= ~SHOWING;
    radioFlags |= HIDING;
    short width = getModuleWidth(onFrame);
    region.top = tabRegion.top;
    region.bottom = tabRegion.bottom;
    region.left = tabRegion.left - width;
    region.right = tabRegion.right - width;
    radioFlags &= ~(TAB_PRESSED | TAB_HOVERED);
    slideTime = 0.0;
}

void Radio::showRadio()
{
    radioFlags &= ~(HIDING | HIDDEN);
    radioFlags |= SHOWING;
    calculateFrameRegion(region, onFrame);
    region.right = tabRegion.right;
    region.bottom = tabRegion.bottom;
    radioFlags &= ~(TAB_PRESSED | TAB_HOVERED);
    slideTime = 0.0;
}

void Radio::processTouchRelease()
{
    if (radioFlags & POWER_PRESSED) {
        // Fitted branch hint: without it Radio::processTouchRelease has 280 bytes in place of 276.
        if (__builtin_expect((radioFlags & POWER_HOVERED) != 0, true)) {
            if (radioFlags & RADIO_OFF) {
                radioFlags &= ~RADIO_OFF;
                Vehicle::s_radioOn = true;
                SoundManager::getInstance()->playRadio(-1);
                frame = onFrame;
            } else {
                radioFlags |= RADIO_OFF;
                Vehicle::s_radioOn = false;
                SoundManager::getInstance()->stopRadio();
                frame = offFrame;
            }
        }
        radioFlags &= ~(POWER_PRESSED | POWER_HOVERED);
    } else if (radioFlags & TAB_PRESSED) {
        if (radioFlags & TAB_HOVERED) {
            if (radioFlags & HIDDEN)
                showRadio();
            else
                hideRadio();
        }
    } else if (!(radioFlags & RADIO_OFF)) {
        SlideSelector::processTouchRelease();
    }

    if (isVisible() && !isLocked()) {
        flags &= ~FLAG_USED;
        unknown_40 = 0;
        flashTime = 255;
    }
}

void Radio::setStation(int station)
{
    savedIcon = icon = translateStationToFrame(station);
}

int Radio::getNextIcon(int icon)
{
    int station = translateFrameToStation(icon);
    int count = SoundManager::getInstance()->getStationCount();
    ++station;
    if (station >= count)
        station = 0;
    return translateStationToFrame(station);
}

int Radio::getPrevIcon(int icon)
{
    int station = translateFrameToStation(icon);
    int count = SoundManager::getInstance()->getStationCount();
    if (--station < 0)
        station = count - 1;
    return translateStationToFrame(station);
}

void Radio::notify(eEventType type, eEventAction action)
{
    if (type != EVENT_SLIDE)
        return;
    switch (action) {
    case ACTION_PREVIEW:
        SoundManager::getInstance()->changeRadioStation(translateFrameToStation(icon), true);
        savedIcon = icon;
        break;
    case ACTION_NONE:
    case ACTION_COMMIT:
        SoundManager::getInstance()->changeRadioStation(translateFrameToStation(icon), true);
        savedIcon = icon;
        break;
    }
}

int Radio::translateStationToFrame(int station) const
{
    int animation = sprite->GetAnimIdx(SoundManager::getInstance()->getStationIconLabel(station));
    return sprite->GetFrameFromAFrame(animation, 0);
}

int Radio::translateFrameToStation(int frame) const
{
    int count = SoundManager::getInstance()->getStationCount();
    int found = -1;
    for (int station = 0; station < count; ++station) {
        if (translateStationToFrame(station) == frame)
            found = station;
    }
    return found;
}
