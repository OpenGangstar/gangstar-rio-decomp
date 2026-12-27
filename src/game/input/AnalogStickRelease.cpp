// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "AnalogStick.h"

// Raises the release event of the current mode and centres the knob.
void AnalogStick::processTouchRelease()
{
    if (flags & FLAG_VISIBLE) {
        if (flags & FLAG_USED) {
            // The hint only reproduces retail's block order; the usual source forms put this event's block earlier.
            if (__builtin_expect(mode == MODE_LEFT_RIGHT, false))
                EventManager::getInstance()->raise(EvLeftRightStickReleased(right, strength));
            else if (mode == MODE_UP_DOWN)
                EventManager::getInstance()->raise(EvUpDownStickReleased(up, strength));
            else
                EventManager::getInstance()->raise(EvStickReleased(direction, strength));
        }
        knobX = 0.0f;
        knobY = 0.0f;
    }
    if (isVisible() && !isLocked()) {
        flags &= ~FLAG_USED;
        poke();
    }
}
