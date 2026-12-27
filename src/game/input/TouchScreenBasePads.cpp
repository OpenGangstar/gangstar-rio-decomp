// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include "TouchScreenBase.h"

// The two touch pads of the Xperia Play arrive with their own type. The right one drives the menu, the walking stick
// and the vehicles; the left one turns the camera. Both functions test the type of each pad again inside the first
// condition: with a plain else, the blocks come out in another order.

void TouchScreenBase::touchBegan(const glf::Point<short> &point, long id, int type)
{
    _trace("Finger pression detected");
    if (type == TOUCH_RIGHT_PAD || type == TOUCH_LEFT_PAD) {
        if (type == TOUCH_RIGHT_PAD) {
            i_firstPonnt_X_RighTouchPad = point.x;
            i_firstPonnt_Y_RighTouchPad = point.y;
            if (StateMachine::s_isInInGameMenu || StateMachine::s_isInMainMenu) {
                gameswf::ASValue arguments[2] = { -606 - point.y, point.x };
                if (MenuMgr::getInstance()->unknown_18)
                    MenuMgr::getInstance()->unknown_18->renderFX->getRootHandle().invokeMethod("UpdateMenuAchievOnPress", arguments, 2);
                else if (MenuMgr::getInstance()->unknown_10)
                    MenuMgr::getInstance()->unknown_10->renderFX->getRootHandle().invokeMethod("UpdateMenuAchievOnPress", arguments, 2);
            } else if (Player::s_player->getVehicle()) {
                const int vehicleType = Player::s_player->getVehicle()->vehicleType;
                if (GameObjectManager::sGom.vehicleTypes[vehicleType].category == 7) {
                    m_AccelerationTurnXpe = static_cast<short>(point.x / 72) - 2;
                    if (m_AccelerationTurnXpe == 0)
                        Player::s_player->getVehicle()->turn = 0.0f;
                    m_AccelerationLeanXpe = static_cast<short>(point.y / 72) - 2;
                    if (m_AccelerationLeanXpe == 0)
                        Player::s_player->getVehicle()->lean = 0.0f;
                } else if (GameObjectManager::sGom.isAirplane(Player::s_player->getVehicle()->vehicleType)) {
                    m_AccelerationTurnXpe = static_cast<short>(point.x / 72) - 2;
                    if (m_AccelerationTurnXpe == 0)
                        Player::s_player->getVehicle()->turn = 0.0f;
                    m_AccelerationLeanXpe = static_cast<short>(point.y / 72) - 2;
                    if (m_AccelerationLeanXpe == 0)
                        Player::s_player->getVehicle()->lean = 0.0f;
                } else {
                    m_AccelerationTurnXpe = static_cast<short>(point.x / 72) - 2;
                    if (m_AccelerationTurnXpe == 0)
                        Player::s_player->getVehicle()->turn = 0.0f;
                }
                glf::Console::Println("HUYHUY:TouchScreenBase::touchBegan->TOUCHPAD_XPERIA_L->getVehicle()=true %d", m_KeyboardTurnXpe);
            }
        } else if (type == TOUCH_LEFT_PAD) {
            i_firstPoint_X = point.x;
            i_firstPoint_Y = point.y;
            xpe_firstTouch.x = i_firstPoint_X;
            xpe_firstTouch.y = i_firstPoint_Y;
        }
        return;
    }

    if (slotCount < id) {
        const int count = id + 1;
        slotCount = count >= TOUCH_COUNT ? TOUCH_COUNT - 1 : count;
    }
    TouchPoint &slot = points[id];
    if (!slot.active) {
        slot.first = point;
        slot.updated = slot.first;
        slot.swipeDirection = 0;
        slot.numPoints = 1;
    }
    slot.type = type;
    slot.previous = slot.current;
    slot.current = point;
    slot.hasPoints = true;
    slot.active = true;
    slot.lastTouchTime = currentTime;
}

void TouchScreenBase::touchMoved(const glf::Point<short> &point, long id, int type)
{
    _trace("Finger movement detected");
    if (type == TOUCH_RIGHT_PAD || type == TOUCH_LEFT_PAD) {
        if (type == TOUCH_RIGHT_PAD) {
            if (StateMachine::s_isInInGameMenu || StateMachine::s_isInMainMenu) {
                gameswf::ASValue arguments[2] = { -606 - point.y, point.x };
                if (MenuMgr::getInstance()->unknown_18)
                    MenuMgr::getInstance()->unknown_18->renderFX->getRootHandle().invokeMethod("UpdateMenuAchievOnMove", arguments, 2);
                else if (MenuMgr::getInstance()->unknown_10)
                    MenuMgr::getInstance()->unknown_10->renderFX->getRootHandle().invokeMethod("UpdateMenuAchievOnMove", arguments, 2);
            } else if (Player::s_player->getVehicle()) {
                const int vehicleType = Player::s_player->getVehicle()->vehicleType;
                if (GameObjectManager::sGom.vehicleTypes[vehicleType].category == 7) {
                    m_AccelerationTurnXpe = static_cast<short>(point.x / 72) - 2;
                    if (m_AccelerationTurnXpe == 0)
                        Player::s_player->getVehicle()->turn = 0.0f;
                    m_AccelerationLeanXpe = static_cast<short>(point.y / 72) - 2;
                    if (m_AccelerationLeanXpe == 0)
                        Player::s_player->getVehicle()->lean = 0.0f;
                } else if (GameObjectManager::sGom.isAirplane(Player::s_player->getVehicle()->vehicleType)) {
                    m_AccelerationTurnXpe = static_cast<short>(point.x / 72) - 2;
                    if (m_AccelerationTurnXpe == 0)
                        Player::s_player->getVehicle()->turn = 0.0f;
                    m_AccelerationLeanXpe = 2 - static_cast<short>(point.y / 72);
                    if (m_AccelerationLeanXpe == 0)
                        Player::s_player->getVehicle()->lean = 0.0f;
                } else {
                    m_AccelerationTurnXpe = static_cast<short>(point.x / 72) - 2;
                    if (m_AccelerationTurnXpe == 0)
                        Player::s_player->getVehicle()->turn = 0.0f;
                }
            } else {
                // The pad acts as the walking stick.
                float radius = 101.0f;
                leftTouchId = id;
                int dy = point.y - 180;
                int dx = point.x - 180;
                if (dy == 0 && dx != 0) {
                    const int length = dx < 0 ? -dx : dx;
                    if (length > radius) {
                        const float sign = dx > 0 ? 1.0f : -1.0f;
                        m_intensity = 1.0f;
                        dx = static_cast<int>(sign * radius);
                    } else {
                        const float offset = dx;
                        const float fraction = offset / radius;
                        m_intensity = fraction > 0.0f ? fraction : -offset / radius;
                    }
                    m_angle = dx > 0 ? -1.5707964f : 1.5707964f;
                } else if (dx == 0 && dy != 0) {
                    const int length = dy < 0 ? -dy : dy;
                    if (length > radius) {
                        const float sign = dy > 0 ? 1.0f : -1.0f;
                        m_intensity = 1.0f;
                        dy = static_cast<int>(sign * radius);
                    } else {
                        const float offset = dy;
                        const float fraction = offset / radius;
                        m_intensity = fraction > 0.0f ? fraction : -offset / radius;
                    }
                    m_angle = dy > 0 ? 0.0f : 3.1415927f;
                } else {
                    const float offsetX = dx;
                    const float offsetY = dy;
                    // Two statements, y first; retail squares in this order.
                    double squares = static_cast<double>(offsetY) * offsetY;
                    squares += static_cast<double>(offsetX) * offsetX;
                    const float length = sqrt(squares);
                    if (length > radius) {
                        const float scale = radius / length;
                        m_intensity = 1.0f;
                        dy = static_cast<int>(offsetY * scale);
                        dx = static_cast<int>(offsetX * scale);
                    } else {
                        m_intensity = length / radius;
                    }
                    m_angle = -static_cast<float>(atan2(static_cast<float>(dx), static_cast<float>(dy)));
                }
                EventManager::getInstance()->raise(EvStickMove(m_angle, m_intensity));
            }
        } else if (type == TOUCH_LEFT_PAD) {
            if (!Application::GetInstance()->getPowerAConnected()) {
                const float x = point.x - i_firstPoint_X;
                const float y = point.y - i_firstPoint_Y;
                int turnX = 0;
                int turnY = 0;
                const int absoluteX = static_cast<int>(x) < 0 ? -static_cast<int>(x) : static_cast<int>(x);
                if (absoluteX != 1)
                    turnX = static_cast<int>(x * 2.0f);
                const int absoluteY = static_cast<int>(y) < 0 ? -static_cast<int>(y) : static_cast<int>(y);
                if (absoluteY != 1)
                    turnY = static_cast<int>(y * 2.0f);
                CHudManager::getInstance()->unknown_bc->unknown_6a = true;
                CameraManager::getInstance()->camera->rotate(turnX, turnY);
                i_firstPoint_X = point.x;
                i_firstPoint_Y = point.y;
                xpe_vecTouch = TouchVector((xpe_firstTouch.x - point.x) * 4, (xpe_firstTouch.y - point.y) * 4);
                const int touchX = point.x;
                const int touchY = point.y;
                xpe_firstTouch.x = touchX;
                xpe_firstTouch.y = touchY;
            } else {
                const float x = point.x;
                const float y = point.y;
                i_firstPoint_X = 0;
                i_firstPoint_Y = 0;
                CHudManager::getInstance()->unknown_bc->unknown_6a = true;
                CameraManager::getInstance()->camera->rotate(static_cast<int>(x * 20.0f), static_cast<int>(y * 20.0f));
                xpe_vecTouch = TouchVector((xpe_firstTouch.x - point.x) * 4, (xpe_firstTouch.y - point.y) * 4);
                const int touchX = point.x;
                const int touchY = point.y;
                xpe_firstTouch.x = touchX;
                xpe_firstTouch.y = touchY;
            }
        }
        return;
    }

    TouchPoint &slot = points[id];
    if (!slot.active)
        return;
    slot.previous = slot.current;
    slot.current = point;
    slot.lastTouchTime = currentTime;
    ++slot.numPoints;
    const int dx = slot.first.x - slot.current.x;
    const int dy = slot.first.y - slot.current.y;
    if (dx * dx + dy * dy >= 144 && slot.swipeDirection == 0) {
        if (slot.first.x < slot.current.x)
            slot.swipeDirection = 2;
        else
            slot.swipeDirection = 1;
    }
}
