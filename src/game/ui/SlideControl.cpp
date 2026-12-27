// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Adapted from gangstar-mv-decomp src/game/ui/SlideControl.cpp with Rio's layout.

// Sprite tables are unaligned, so their halfwords are read bytewise.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;  // +20
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;  // +0
    short x;                // +2
    short y;                // +4
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown0[6];
    short width;   // +6
    short height;  // +8
} __attribute__((packed));

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
    const SpriteFrame *GetFrame(int frame) const;
    const SpriteFModule *GetFModule(int fmodule) const;
    const SpriteModule *GetModule(int module) const;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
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

struct vector2df {
    vector2df() {}
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df &other) : X(other.X), Y(other.Y) {}

    float X;
    float Y;
};

struct HudTouchRegion {
    HudTouchRegion() {}

    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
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
    void setAlpha() const;
    void resetAlpha() const;

protected:
    unsigned char unknown_10[12];
    int m_x;
    int m_y;
    unsigned int m_flags; // bit 0 visible, bit 1 used
    unsigned char unknown_28[4];
    ASprite *m_sprite;
    int m_frame;
    unsigned char unknown_34[12];
    int m_touchTime;
    unsigned char unknown_44[16];
    int m_alpha;
    HudTouchRegion m_touchRegion;

    void setTouched()
    {
        if (isVisible() && !isLocked())
            m_flags |= 2;
    }
    void releaseTouch()
    {
        if (isVisible() && !isLocked()) {
            m_flags &= ~2u;
            m_touchTime = 0;
            m_alpha = 255;
        }
    }
};

class Application {
public:
    static Application *s_application;
    void GetScreenScaleFactors(float &x, float &y) const;
};

struct TouchPoint {
    short x;
    short y;
};

class TouchScreenBase {
public:
    static TouchScreenBase *s_touchScreenBase;

    // Slot numbers come from retail call sites; unnamed slots are padding.
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030();
    virtual long getTouchIDInitiatedInRegion(const HudTouchRegion &region);
    virtual void unknown_v038();
    virtual const TouchPoint *getTouchPoint(long touch);
    virtual void unknown_v040();
    virtual const TouchPoint *getFirstTouchPoint(long touch);
};

class IEvent {
public:
    explicit IEvent(int id) : m_id(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int m_id;
};

class EventManager {
public:
    static EventManager *getInstance();
    void raise(const IEvent &event);
};

class EvLeftRightStickMove : public IEvent {
public:
    EvLeftRightStickMove(bool right, float amount) : IEvent(9), m_right(right), m_amount(amount) {}
    virtual int getEventID() const;

private:
    bool m_right;
    float m_amount;
};

class EvLeftRightStickReleased : public IEvent {
public:
    EvLeftRightStickReleased(bool right, float amount) : IEvent(10), m_right(right), m_amount(amount) {}
    virtual int getEventID() const;

private:
    bool m_right;
    float m_amount;
};

class EvUpDownStickMove : public IEvent {
public:
    EvUpDownStickMove(bool up, float amount) : IEvent(11), m_up(up), m_amount(amount) {}
    virtual int getEventID() const;

private:
    bool m_up;
    float m_amount;
};

class EvUpDownStickReleased : public IEvent {
public:
    EvUpDownStickReleased(bool up, float amount) : IEvent(12), m_up(up), m_amount(amount) {}
    virtual int getEventID() const;

private:
    bool m_up;
    float m_amount;
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

extern int i_moveHud;

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[96];
    float unknown_60; // scales the horizontal slide amount
};

class SlideControl : public HudElement {
public:
    enum SlideControlMode { Horizontal, Vertical };

    SlideControl(ASprite *sprite, int trackFrame, int knobFrame, SlideControlMode mode);
    virtual ~SlideControl() {}
    virtual void update(double elapsed);
    virtual void reset();
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual void draw2d() const;

private:
    int minimumX;
    int maximumX;
    int minimumY;
    int maximumY;
    SlideControlMode mode;
    float knobOffset;
    float knobX;
    float knobY;
    float knobCenterX;
    float knobCenterY;
    bool releasedUp;
    bool releasedRight;
    bool horizontal;
    int knobFrame;
};

// Stops sliding and recentres the knob.
void SlideControl::reset()
{
    m_flags &= ~2u;
    knobOffset = 0.0f;
    knobX = 0.0f;
    knobY = 0.0f;
}

// Draws the track and the knob with the element's alpha while visible.
void SlideControl::draw2d() const
{
    if (!(m_flags & 1))
        return;

    setAlpha();
    m_sprite->PaintFrame(m_frame, 0, i_moveHud, 0);
    m_sprite->PaintFrame(knobFrame, static_cast<int>(knobX), static_cast<int>(i_moveHud + knobY), 0);
    resetAlpha();
}

// Looks for a touch that began in the control's region, scaled to the screen, and
// processes it or its release. The body is that of AnalogStick::update.
void SlideControl::update(double)
{
    Application *application = Application::s_application;
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (__builtin_expect(!(m_flags & 1), 0))
        return;
    TouchScreenBase *screen = TouchScreenBase::s_touchScreenBase;
    const float &x = scaleX;
    const float &y = scaleY;
    HudTouchRegion region;
    region.UpperLeftCorner.X = x * m_touchRegion.UpperLeftCorner.X;
    region.UpperLeftCorner.Y = y * m_touchRegion.UpperLeftCorner.Y;
    region.LowerRightCorner.X = x * m_touchRegion.LowerRightCorner.X;
    region.LowerRightCorner.Y = y * m_touchRegion.LowerRightCorner.Y;
    long id = screen->getTouchIDInitiatedInRegion(region);
    if (id != -1)
        processTouch(id);
    else
        processTouchRelease();
}

void SlideControl::processTouchRelease()
{
    if (m_flags & 1) {
        if (m_flags & 2) {
            if (mode == Horizontal)
                EventManager::getInstance()->raise(EvLeftRightStickReleased(releasedRight, knobOffset));
            else
                EventManager::getInstance()->raise(EvUpDownStickReleased(releasedUp, knobOffset));
        }
        knobX = 0.0f;
        knobY = 0.0f;
    }
    releaseTouch();
}

// Moves the knob with the touch along the control's axis, up to the travel limit, and
// raises the event with the direction and the fraction of the travel.
void SlideControl::processTouch(long touch)
{
    Application *application = Application::s_application;
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);
    if (m_flags & 1) {
        TouchScreenBase *screen = TouchScreenBase::s_touchScreenBase;
        const TouchPoint *current = screen->getTouchPoint(touch);
        if (!current) {
            glf::Console::Println("SlideControl::processTouch: received invalid touchID: %i\n", touch);
            return;
        }

        const TouchPoint *first = screen->getFirstTouchPoint(touch);
        int x, y;
        if (horizontal) {
            x = static_cast<int>(static_cast<float>(current->x - first->x) / scaleX);
            y = static_cast<int>(static_cast<float>(current->y - first->y) / scaleY);
        } else {
            x = static_cast<int>((current->x - scaleX * knobCenterX) / scaleX);
            y = static_cast<int>((current->y - scaleY * knobCenterY) / scaleY);
        }

        const int mode = this->mode;
        if (mode == Horizontal)
            y = 0;
        else if (mode == Vertical)
            x = 0;
        if (!x && !y)
            return;

        int yOffset;
        float fraction;
        if (mode == Horizontal) {
            int offset;
            if (x < 0) {
                releasedRight = false;
                offset = minimumX;
                if (-x > offset) {
                    offset = -offset;
                    fraction = 1.0f;
                    knobOffset = fraction;
                } else {
                    const float distance = static_cast<float>(x);
                    const float extent = static_cast<float>(offset);
                    fraction = distance / extent;
                    if (!(fraction > 0.0f))
                        fraction = -distance / extent;
                    knobOffset = fraction;
                    offset = x;
                }
            } else {
                releasedRight = true;
                offset = maximumX;
                if (x > offset) {
                    fraction = 1.0f;
                    knobOffset = fraction;
                } else {
                    const float distance = static_cast<float>(x);
                    const float extent = static_cast<float>(offset);
                    fraction = distance / extent;
                    if (!(fraction > 0.0f))
                        fraction = -distance / extent;
                    knobOffset = fraction;
                    offset = x;
                }
            }
            x = offset;
            yOffset = y;
            knobOffset = fraction * MenuMgr::getInstance()->unknown_60;
            if (knobOffset > 1.0f)
                knobOffset = 1.0f;
        } else {
            if (y < 0) {
                releasedUp = true;
                const int distance = -y;
                yOffset = minimumY;
                if (distance > yOffset) {
                    yOffset = -yOffset;
                    fraction = 1.0f;
                    knobOffset = fraction;
                } else {
                    fraction = static_cast<float>(distance) / static_cast<float>(yOffset);
                    knobOffset = fraction;
                    yOffset = y;
                }
            } else {
                releasedUp = false;
                yOffset = maximumY;
                if (y > yOffset) {
                    fraction = 1.0f;
                    knobOffset = fraction;
                } else {
                    fraction = static_cast<float>(y) / static_cast<float>(yOffset);
                    knobOffset = fraction;
                    yOffset = y;
                }
            }
        }

        if (this->mode == Horizontal)
            EventManager::getInstance()->raise(EvLeftRightStickMove(releasedRight, knobOffset));
        else
            EventManager::getInstance()->raise(EvUpDownStickMove(releasedUp, knobOffset));

        knobX = static_cast<float>(x);
        knobY = static_cast<float>(yOffset);
    }
    setTouched();
}

// Reads the track and knob placement from the sprite and derives the knob's travel
// limits and the touch region, which is widened across the direction of travel.
SlideControl::SlideControl(ASprite *sprite, int trackFrame, int knobFrame, SlideControlMode mode)
    : HudElement(sprite, trackFrame, true)
{
    this->mode = mode;
    knobOffset = 0.0f;
    knobX = 0.0f;
    knobY = 0.0f;
    knobCenterX = 0.0f;
    knobCenterY = 0.0f;
    releasedUp = false;
    releasedRight = false;
    this->knobFrame = knobFrame;

    const SpriteFrame *trackSpriteFrame = m_sprite->GetFrame(m_frame);
    const SpriteFModule *track = m_sprite->GetFModule(trackSpriteFrame->firstFModule);
    const SpriteModule *trackModule = m_sprite->GetModule(track->module);
    const SpriteFrame *knobSpriteFrame = m_sprite->GetFrame(this->knobFrame);
    const SpriteFModule *knob = m_sprite->GetFModule(knobSpriteFrame->firstFModule);
    knobX = 0.0f;
    knobY = 0.0f;
    const SpriteModule *knobModule = m_sprite->GetModule(knob->module);
    const float centerY = (knobModule->height >> 1) + knob->y;
    const float centerX = (knobModule->width >> 1) + knob->x;
    knobCenterX = centerX;
    knobCenterY = centerY;

    if (this->mode == Horizontal) {
        horizontal = true;
        const int halfHeightDifference = (trackModule->height - knobModule->height) >> 1;
        minimumX = knob->x - track->x - halfHeightDifference;
        maximumX = track->x + trackModule->width - knob->x - knobModule->width - halfHeightDifference;
    } else {
        horizontal = false;
        const int halfWidthDifference = (trackModule->width - knobModule->width) >> 1;
        minimumY = knob->y - track->y - halfWidthDifference;
        maximumY = track->y + trackModule->height - knob->y - knobModule->height - halfWidthDifference;
    }
}
