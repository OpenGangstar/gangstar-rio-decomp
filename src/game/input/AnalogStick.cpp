// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication and West Coast Hustle reconstructions of the same class.
#include "AnalogStick.h"

extern "C" double sqrt(double value);
extern "C" double atan2(double y, double x);

extern int i_moveHud;

AnalogStick::AnalogStick(ASprite *sprite, int frame, int knobFrame)
    : HudElement(sprite, frame, true), direction(0.0f), right(false), up(false), strength(0.0f), knobX(0.0f),
      knobY(0.0f), knobCenterX(0.0f), knobCenterY(0.0f), drawPositionX(0.0f), drawPositionY(0.0f), mode(MODE_FREE),
      knobFrame(knobFrame)
{
    Region knobRegion;
    calculateFrameRegion(knobRegion, knobFrame);
    knobCenterX = (knobRegion.right - knobRegion.left) * 0.5f;
    knobCenterY = (knobRegion.bottom - knobRegion.top) * 0.5f;
    radius = static_cast<int>(knobCenterX);
}

void AnalogStick::switchMode(Mode newMode)
{
    mode = newMode;
}

void AnalogStick::update(double)
{
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::GetInstance()->GetScreenScaleFactors(scaleX, scaleY);
    if (!(flags & FLAG_VISIBLE))
        return;
    Region region;
    const float &x = scaleX;
    const float &y = scaleY;
    region.left = x * touchRegion.left;
    region.top = y * touchRegion.top;
    region.right = x * touchRegion.right;
    region.bottom = y * touchRegion.bottom;
    long id = TouchScreenBase::s_touchScreenBase->getTouchIDInitiatedInRegion(region);
    if (id != -1)
        processTouch(id);
    else
        processTouchRelease();
}

void AnalogStick::draw2d() const
{
    if (!(flags & FLAG_VISIBLE))
        return;
    setAlpha();
    sprite->PaintFrame(frame, 0, i_moveHud, 0);
    sprite->PaintFrame(knobFrame, static_cast<int>(knobX), static_cast<int>(i_moveHud + knobY), 0);
    resetAlpha();
}

void AnalogStick::reset()
{
    flags &= ~FLAG_USED;
    direction = 0.0f;
    strength = 0.0f;
    knobX = 0.0f;
    knobY = 0.0f;
}

// Moves the knob to the touch, limited to the radius of the stick, and raises
// the move event of the current mode.
void AnalogStick::processTouch(long id)
{
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::GetInstance()->GetScreenScaleFactors(scaleX, scaleY);
    if (flags & FLAG_VISIBLE) {
        TouchScreenBase *screen = TouchScreenBase::s_touchScreenBase;
        const glf::Point<short> *current = screen->getTouchPoint(id);
        const int type = screen->getTouchType(id);
        if (!current || type == 1 || type == 2)
            return;
        const glf::Point<short> *first = screen->getFirstTouchPoint(id);
        if (!first)
            first = current;

        // Retail offsets both coordinates by the x coordinate of the first touch.
        const float positionY = current->y - first->x + knobCenterY;
        drawPositionX = knobCenterX + (current->x - first->x);
        drawPositionY = positionY;

        int dx;
        int dy;
        dy = static_cast<int>((first->y - current->y) / scaleX);
        dx = static_cast<int>((current->x - first->x) / scaleY);
        if (mode == MODE_LEFT_RIGHT)
            dy = 0;
        else if (mode == MODE_UP_DOWN)
            dx = 0;
        right = dx > 0;
        up = dy > 0;
        if ((dx | dy) == 0)
            return;

        if (dy == 0 && dx != 0) {
            const int limit = radius;
            const int length = dx < 0 ? -dx : dx;
            if (limit < length) {
                const float sign = right ? 1.0f : -1.0f;
                dx = static_cast<int>(sign * static_cast<float>(limit));
                strength = 1.0f;
            } else {
                const float offset = static_cast<float>(dx);
                const float extent = static_cast<float>(limit);
                const float fraction = offset / extent;
                strength = fraction > 0.0f ? fraction : -offset / extent;
            }
            direction = dx > 0 ? -1.5707964f : 1.5707964f;
        } else if (dx == 0 && dy != 0) {
            const int limit = radius;
            const int length = dy < 0 ? -dy : dy;
            if (limit < length) {
                const float sign = up ? 1.0f : -1.0f;
                dy = static_cast<int>(sign * static_cast<float>(limit));
                strength = 1.0f;
            } else {
                const float offset = static_cast<float>(dy);
                const float extent = static_cast<float>(limit);
                const float fraction = offset / extent;
                strength = fraction > 0.0f ? fraction : -offset / extent;
            }
            direction = dy > 0 ? 0.0f : 3.1415927f;
        } else {
            const float stickRadius = radius;
            const float offsetX = dx;
            const float offsetY = dy;
            double squares = static_cast<double>(offsetY) * offsetY;
            squares += static_cast<double>(offsetX) * offsetX;
            const float length = sqrt(squares);
            if (length > stickRadius) {
                const float scale = stickRadius / length;
                strength = 1.0f;
                dy = static_cast<int>(offsetY * scale);
                dx = static_cast<int>(offsetX * scale);
            } else {
                strength = length / stickRadius;
            }
            direction = -static_cast<float>(atan2(static_cast<float>(dx), static_cast<float>(dy)));
        }

        if (mode == MODE_LEFT_RIGHT)
            EventManager::getInstance()->raise(EvLeftRightStickMove(right, strength));
        else if (mode == MODE_UP_DOWN)
            EventManager::getInstance()->raise(EvUpDownStickMove(up, strength));
        else
            EventManager::getInstance()->raise(EvStickMove(direction, strength));
        knobX = dx;
        knobY = -dy;
    }
    if (isVisible() && !isLocked())
        flags |= FLAG_USED;
}
