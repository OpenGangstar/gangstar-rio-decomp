// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "TouchScreenBase.h"

// Passes the input of the Xperia pads to the vehicle, frees the slots of ended touches and measures the movement of the
// others since the last update.
void TouchScreenBase::update(double time)
{
    currentTime = time;
    if (XPERIAisSTU && Player::s_player) {
        if (Player::s_player->getVehicle()) {
            if (m_AccelerationTurnXpe != 0)
                Player::s_player->getVehicle()->turn = m_AccelerationTurnXpe * 0.5f;
            if (m_AccelerationLeanXpe != 0)
                Player::s_player->getVehicle()->lean = m_AccelerationLeanXpe * 0.5f;
            if (m_KeyboardTurnXpe != 0)
                Player::s_player->getVehicle()->keyboardTurn = m_KeyboardTurnXpe;
        }
    }

    for (int i = 0; i < TOUCH_COUNT; ++i) {
        TouchPoint &slot = points[i];
        if (!slot.hasPoints && slot.lastTouchTime + 0.5 < currentTime) {
            if (slot.active) {
                slot.active = false;
                slot.externalId = -1;
                if (slotCount == i)
                    slotCount = i - 1;
            }
        } else if (slot.active) {
            slotCount = i + 1;
            if (slotCount > TOUCH_COUNT - 1)
                slotCount = TOUCH_COUNT - 1;
            slot.displacement.x = slot.current.x - slot.updated.x;
            slot.displacement.y = slot.current.y - slot.updated.y;
            slot.updated = slot.current;
        }
    }
}
