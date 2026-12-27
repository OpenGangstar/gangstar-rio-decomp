// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication and West Coast Hustle reconstructions of the same class.
#include "Gauge.h"

class Timer {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual unsigned int getTime();
};

class Device {
public:
    unsigned char unknown_00[28];
    Timer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    bool IsSecondScreenOn() const;
    bool IsRenderingOnSecondScreen() const;
    void GetSecondScreenSafeArea(int &x, int &y) const;

    unsigned char unknown_00000[0x17abc];
    Device *device;

private:
    static Application *s_application;
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[40];
    float scaleX;
    float scaleY;
};

Gauge::Gauge(ASprite *sprite, int frame, int fillFrame, int overlayFrame, int barFrame)
    : HudElement(sprite, frame, true), barOffset(0), blinkElapsed(0.0), flashOn(false), flashing(false),
      flashPeriod(250), flashDuration(-1), fillFrame(fillFrame), overlayFrame(overlayFrame), barFrame(barFrame)
{
    fadeDelay = 6000;
    fadeDuration = 1000;
    minimumAlpha = 0;
    const SpriteFrame *spriteFrame = this->sprite->GetFrame(this->fillFrame);
    const SpriteFrameModule *frameModule = this->sprite->GetFModule(spriteFrame->firstModule);
    const SpriteModule *module = this->sprite->GetModule(frameModule->module);
    fillWidth = module->width;
    fillHeight = module->height;
    if (barFrame != -1) {
        calculateFrameRegion(barRegion, barFrame);
        barOffset = static_cast<int>(barRegion.left - frameModule->x);
        fillWidth -= barOffset;
        fillClip.right = fillWidth;
    }
}

Gauge::~Gauge()
{
}

void Gauge::update(double elapsed)
{
    if (flashing) {
        const unsigned int now = Application::GetInstance()->device->timer->getTime();
        if (flashDuration == -1 || now < flashDuration + flashStart)
            flash(elapsed);
        else
            flashOn = false;
    } else {
        flashOn = false;
    }
}

void Gauge::setPercentage(float percentage)
{
    const float width = fillWidth;
    fillClip.right = static_cast<int>(width - width * percentage);
}

void Gauge::setBarWidthScale(float scale)
{
    const float width = barRegion.right - barRegion.left;
    fillWidth = static_cast<int>(scale * width);
    const SpriteFrame *spriteFrame = sprite->GetFrame(fillFrame);
    const SpriteFrameModule *frameModule = sprite->GetFModule(spriteFrame->firstModule);
    barOffset = static_cast<int>(barRegion.right - fillWidth - frameModule->x);
    fillClip.right = fillWidth;
}

// Toggles the fill every flash period; a full cycle resets the accumulated time.
void Gauge::flash(double elapsed)
{
    poke();
    blinkElapsed = elapsed + blinkElapsed;
    if (blinkElapsed >= flashPeriod * 2) {
        flashOn = false;
        blinkElapsed = 0.0;
    } else if (blinkElapsed >= flashPeriod) {
        flashOn = true;
    }
}

void Gauge::triggerFlash(int period, int duration)
{
    flashDuration = duration;
    flashPeriod = period;
    flashing = period != 0;
    flashStart = Application::GetInstance()->device->timer->getTime();
}

// The shift of a module of the frame when the sprite is scaled. The first call in draw2d has the factors in the other order.
static inline float grow(const float &scale, int value) { return (scale - 1.0f) * value; }
void Gauge::draw2d() const
{
    setAlpha();
    int safeX = 0;
    int safeY = 0;
    float scaleY = 1.0f;
    float scaleX = 1.0f;
    if (Application::GetInstance()->IsSecondScreenOn()) {
        const CHudManager *hud = CHudManager::getInstance();
        scaleX = hud->scaleX;
        scaleY = hud->scaleY;
        if (Application::GetInstance()->IsRenderingOnSecondScreen())
            Application::GetInstance()->GetSecondScreenSafeArea(safeX, safeY);
    }
    const SpriteFrame *spriteFrame = sprite->GetFrame(frame);
    const SpriteFrameModule *frameModule = sprite->GetFModule(spriteFrame->firstModule);
    sprite->setClip(backgroundClip.left, backgroundClip.top, backgroundClip.right, backgroundClip.bottom);
    sprite->PaintFrame(frame, static_cast<int>(barOffset * scaleX - safeX + frameModule->x * (scaleX - 1.0f)),
                       static_cast<int>(safeY * scaleY + frameModule->y * (scaleY - 1.0f)), 0);
    sprite->setClip(0, 0, -1, -1);
    if (!flashOn) {
        if (fillClip.right == -1)
            sprite->setClip(static_cast<int>(fillClip.left * scaleX), fillClip.top, fillClip.right, fillClip.bottom);
        else
            sprite->setClip(static_cast<int>(fillClip.left * scaleX), fillClip.top,
                            static_cast<int>(fillClip.right * scaleX), fillClip.bottom);
        sprite->PaintFrame(fillFrame, static_cast<int>(barOffset * scaleX - safeX + grow(scaleX, frameModule->x)),
                           static_cast<int>(safeY * scaleY + grow(scaleY, frameModule->y)), 0);
        sprite->setClip(0, 0, -1, -1);
    }
    if (overlayFrame >= 0)
        sprite->PaintFrame(overlayFrame,
                           static_cast<int>(barOffset * scaleX - safeX + grow(scaleX, frameModule->x)),
                           static_cast<int>(safeY * scaleY + grow(scaleY, frameModule->y)), 0);
    resetAlpha();
}
