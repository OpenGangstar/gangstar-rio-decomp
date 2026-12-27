// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 20 of 99 words differ, first at +0x5c. Retail places the block that raises
// EvUpDownStickReleased before the one that raises EvLeftRightStickReleased; this source gives
// the opposite order. The blocks themselves are the same.
#include "../../src/game/input/AnalogStick.h"

// Raises the release event of the current mode and centres the knob.
void AnalogStick::processTouchRelease()
{
    if (flags & FLAG_VISIBLE) {
        if (flags & FLAG_USED) {
            if (mode == MODE_LEFT_RIGHT)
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
