// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "HudElement.h"

extern int i_moveHud;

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

    unsigned char unknown_00000[0x17abc];
    Device *device;

private:
    static Application *s_application;
};

class CHudManager {
public:
    static CHudManager *getInstance();
    bool isInSniperHud() const;
    bool isInCameraHud() const;
};

void HudElement::hide()
{
    flags &= ~(FLAG_VISIBLE | FLAG_USED);
    wasInRegionLastFrame = false;
}

void HudElement::show()
{
    flags |= FLAG_VISIBLE;
}

bool HudElement::isVisible() const
{
    return flags & FLAG_VISIBLE;
}

bool HudElement::isBlinking() const
{
    return (flags & FLAG_BLINKING) != 0;
}

bool HudElement::isLocked() const
{
    return (flags & FLAG_LOCKED) != 0;
}

void HudElement::reset()
{
    flags &= ~FLAG_USED;
}

void HudElement::setHand(bool hand)
{
    if (hand)
        flags |= FLAG_HAND;
    else
        flags &= ~FLAG_HAND;
}

void HudElement::processTouch(long)
{
    if (isVisible() && !isLocked())
        flags |= FLAG_USED;
}

void HudElement::processTouchRelease()
{
    if (isVisible() && !isLocked()) {
        flags &= ~FLAG_USED;
        fadeTimer = 0;
        alpha = 255;
    }
}

bool HudElement::isUsed() const
{
    return (flags & FLAG_USED) != 0;
}

void HudElement::setUsed(bool used)
{
    if (used)
        flags |= FLAG_USED;
    else
        flags &= ~FLAG_USED;
}

void HudElement::update(double)
{
}

bool HudElement::canUpdate() const
{
    return GS3DStuff::isInGame();
}

void HudElement::draw() const
{
}

bool HudElement::canDraw() const
{
    return GS3DStuff::isInGame();
}

HudElement::HudElement(ASprite *sprite, int frame, bool hand)
    : keepsPosition(false), offsetX(0), offsetY(0), flags(FLAG_HAND), wasInRegionLastFrame(false), sprite(sprite),
      frame(frame), minimumAlpha(100), fadeDelay(0), fadeDuration(0), fadeTimer(0), alpha(0), touchRegion()
{
    if (hand)
        flags = FLAG_FADES | FLAG_HAND;
    SetFrame(frame);
    originX = static_cast<int>(touchRegion.left);
    originY = static_cast<int>(touchRegion.top);
    colors[0].set(alpha, 255, 255, 255);
    colors[1].set(alpha, 255, 255, 255);
    colors[2].set(alpha, 255, 255, 255);
    colors[3].set(alpha, 255, 255, 255);
}

HudElement::~HudElement()
{
}

Region HudElement::getTouchRegion()
{
    return touchRegion;
}

void HudElement::SetElemRegion(float left, float top, float right, float bottom)
{
    touchRegion.left = left;
    touchRegion.top = top;
    touchRegion.right = right;
    touchRegion.bottom = bottom;
}

void HudElement::ReSetElemRegion(float scaleX, float scaleY)
{
    touchRegion.left = touchRegion.left * scaleX;
    touchRegion.top = touchRegion.top * scaleY;
    touchRegion.right = touchRegion.right * scaleX;
    touchRegion.bottom = touchRegion.bottom * scaleY;
}

// Finds the rectangle around all modules of a sprite frame.
void HudElement::calculateFrameRegion(Region &region, int frame) const
{
    if (sprite && frame >= 0) {
        const SpriteFrame *spriteFrame = sprite->GetFrame(frame);
        int index = spriteFrame->firstModule;
        const SpriteFrameModule *frameModule = sprite->GetFModule(index);
        const SpriteModule *module = sprite->GetModule(frameModule->module);
        int left = frameModule->x;
        int top = frameModule->y;
        int right = frameModule->x + module->width;
        int bottom = frameModule->y + module->height;
        for (int i = 1; i < spriteFrame->moduleCount; i++) {
            index++;
            frameModule = sprite->GetFModule(index);
            if (left >= frameModule->x)
                left = frameModule->x;
            if (top >= frameModule->y)
                top = frameModule->y;
            module = sprite->GetModule(frameModule->module);
            if (right < frameModule->x + module->width)
                right = frameModule->x + module->width;
            if (bottom < frameModule->y + module->height)
                bottom = frameModule->y + module->height;
        }
        region.left = left;
        region.top = top;
        region.right = right;
        region.bottom = bottom;
    }
}

// Picks the alpha and the tint of the element for this frame: translucent,
// blinking, or fading out after a delay. The sniper and camera HUDs keep an
// alpha of 200.
void HudElement::setAlpha() const
{
    const unsigned int time = Application::GetInstance()->device->timer->getTime();
    if (flags & FLAG_TRANSLUCENT) {
        colors[0].set(160, 255, 255, 255);
        colors[1].set(160, 255, 255, 255);
        colors[2].set(160, 255, 255, 255);
        colors[3].set(160, 255, 255, 255);
    } else if (flags & FLAG_BLINKING) {
        if (time & 0x100) {
            alpha = 255;
            colors[0].set(255, 51, 255, 255);
            colors[1].set(255, 51, 255, 255);
            colors[2].set(255, 51, 255, 255);
            colors[3].set(255, 51, 255, 255);
        } else {
            if (CHudManager::getInstance()->isInSniperHud() || CHudManager::getInstance()->isInCameraHud())
                alpha = 200;
            else
                alpha = minimumAlpha;
            colors[0].set(alpha, 255, 255, 255);
            colors[1].set(alpha, 255, 255, 255);
            colors[2].set(alpha, 255, 255, 255);
            colors[3].set(alpha, 255, 255, 255);
        }
    } else if ((flags & (FLAG_USED | FLAG_FADES)) == FLAG_FADES) {
        if (fadeTimer < fadeDelay) {
            fadeTimer += s_dt;
            alpha = 255;
            return;
        }
        const float step = (fadeDuration == 0 ? 255.0f : 255.0f / fadeDuration) * s_dt;
        alpha = static_cast<int>(alpha - step);
        if (minimumAlpha > 0
            && (CHudManager::getInstance()->isInSniperHud() || CHudManager::getInstance()->isInCameraHud())) {
            if (alpha <= 200)
                alpha = 200;
        } else if (minimumAlpha >= alpha) {
            alpha = minimumAlpha;
        }
        colors[0].set(alpha, 255, 255, 255);
        colors[1].set(alpha, 255, 255, 255);
        colors[2].set(alpha, 255, 255, 255);
        colors[3].set(alpha, 255, 255, 255);
    } else {
        alpha = 255;
        return;
    }
    ASprite::s_global_color = colors;
}

void HudElement::resetAlpha() const
{
    ASprite::s_global_color = 0;
}

void HudElement::draw2d() const
{
    if (!(flags & FLAG_VISIBLE))
        return;
    setAlpha();
    // The hint reproduces the retail block order; the meaning of these frames is unknown.
    if (__builtin_expect(frame == 219 || frame == 213 || frame == 211 || frame == 212, 0))
        i_moveHud = 0;
    sprite->PaintFrame(frame, 0, i_moveHud * !keepsPosition, 0);
    resetAlpha();
}

int HudElement::getDrawingLayer() const
{
    return 1;
}

void HudElement::blink(bool enabled, bool force)
{
    if ((isVisible() || force) && enabled)
        flags |= FLAG_BLINKING;
    else
        flags &= ~FLAG_BLINKING;
}

void HudElement::lock(bool locked)
{
    if (locked)
        flags |= FLAG_LOCKED;
    else
        flags &= ~FLAG_LOCKED;
}

void HudElement::setWasInRegionLastFrame(bool value)
{
    wasInRegionLastFrame = value;
}

void HudElement::SetFrame(int newFrame)
{
    frame = newFrame;
    calculateFrameRegion(touchRegion, newFrame);
}

void HudElement::setXY(int x, int y)
{
    const int width = static_cast<int>(touchRegion.right - touchRegion.left);
    const int height = static_cast<int>(touchRegion.bottom - touchRegion.top);
    offsetX = x - originX;
    offsetY = y - originY;
    touchRegion.left = x;
    touchRegion.top = y;
    touchRegion.right = x + width;
    touchRegion.bottom = y + height;
}

void HudElement::getXY(int &x, int &y) const
{
    x = offsetX + originX;
    y = offsetY + originY;
}
