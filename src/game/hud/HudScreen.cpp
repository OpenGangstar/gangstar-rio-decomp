// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same class.
#include "HudScreen.h"

extern "C" int abs(int value);

HudScreen::HudScreen()
    : HudElement(0, 0, true), enabled(false), touched(false), dragging(false), tapCount(0), touchTime(0),
      displacement(0, 0)
{
    CHudManager::getInstance()->screen = this;
    setupScreenZones();
}

HudScreen::~HudScreen()
{
}

void HudScreen::processTouch(long id)
{
    if (!enabled)
        return;
    if (id != -1) {
        const glf::Point<short> *point = TouchScreenBase::s_touchScreenBase->getTouchPoint(id);
        TouchScreenBase::s_touchScreenBase->getTouchType(id);
        const glf::Point<short> current(*point);
        touchPoint.x = current.x;
        touchPoint.y = current.y;
        const glf::Point<short> moved = TouchScreenBase::s_touchScreenBase->getTouchDisplacement(id);
        displacement.x = moved.x;
        displacement.y = moved.y;
        if (abs(displacement.x) + abs(displacement.y) > 9) {
            dragging = true;
            drag();
        } else if (tapCount == 0) {
            touchTime = Application::GetInstance()->device->timer->getTime();
        }
        const glf::Point<short> last(*point);
        previousPoint.x = last.x;
        previousPoint.y = last.y;
    }
    touched = true;
}

void HudScreen::processTouchRelease()
{
    if (!enabled)
        return;
    if (dragging) {
        endDrag();
        dragging = false;
    } else {
        ++tapCount;
    }
    touched = false;
}

bool HudScreen::isUsed() const
{
    return touched;
}

void HudScreen::resetTouch()
{
    dragging = false;
}

bool HudScreen::isInsideScreenZone(LevelObject *object, glitch::core::rect<int> zone) const
{
    glitch::scene::ISceneCollisionManager *manager =
        Application::GetInstance()->device->sceneManager->collisionManager;
    const glitch::core::position2d<int> screen = manager->getScreenCoordinatesFrom3DPosition(
        object->GetPosition(), CameraManager::getInstance()->getCamera());
    const glitch::core::rect<int> box(screen.X - 10, screen.Y - 10, screen.X + 10, screen.Y + 10);
    return zone.isRectCollided(box);
}

bool HudScreen::isInsideScreenInnerZone(LevelObject *object) const
{
    return isInsideScreenZone(object, innerZone);
}

bool HudScreen::isInsideScreenOuterZone(LevelObject *object) const
{
    return isInsideScreenZone(object, outerZone);
}

// Returns the far end of the view ray through a fixed point of the screen.
glitch::core::vector3d<float> HudScreen::getCameraFarPoint()
{
    int width;
    int height;
    Application::GetInstance()->GetScreenDimensions(width, height);
    const glitch::core::position2d<int> point(width >> 1, height >> 2);
    glitch::scene::ISceneCollisionManager *manager =
        Application::GetInstance()->device->sceneManager->collisionManager;
    const glitch::core::line3d<float> ray =
        manager->getRayFromScreenCoordinates(point, CameraManager::getInstance()->getCamera());
    return ray.end;
}

// Centres two zones on the screen: a quarter by half, and half by three quarters.
void HudScreen::setupScreenZones()
{
    int width;
    int height;
    Application::GetInstance()->GetScreenDimensions(width, height);
    const int centerX = width >> 1;
    const int centerY = height >> 1;

    innerZone.left = static_cast<int>(static_cast<float>(centerX) - static_cast<float>(centerX * 25) * 0.01f);
    innerZone.top = static_cast<int>(static_cast<float>(centerY) - static_cast<float>(centerY * 50) * 0.01f);
    innerZone.right = static_cast<int>(static_cast<float>(centerX) + static_cast<float>(centerX * 25) * 0.01f);
    innerZone.bottom = static_cast<int>(static_cast<float>(centerY) + static_cast<float>(centerY * 50) * 0.01f);

    outerZone.left = static_cast<int>(static_cast<float>(centerX) - static_cast<float>(centerX * 50) * 0.01f);
    outerZone.top = static_cast<int>(static_cast<float>(centerY) - static_cast<float>(centerY * 75) * 0.01f);
    outerZone.right = static_cast<int>(static_cast<float>(centerX) + static_cast<float>(centerX * 50) * 0.01f);
    outerZone.bottom = static_cast<int>(static_cast<float>(centerY) + static_cast<float>(centerY * 75) * 0.01f);
}

void HudScreen::drag()
{
    if (!CameraManager::getInstance()->camera)
        return;
    if (touchPoint.x == previousPoint.x && touchPoint.y == previousPoint.y)
        return;
    CameraManager::getInstance()->camera->rotate(displacement.x, displacement.y);
}

// Returns to the normal camera after a free look around a locked target.
void HudScreen::endDrag()
{
    if (g_cameraSmoothHardlocking && Player::s_player->targetLocked && !Player::s_player->isInSnipingHUD() &&
        (!Player::s_player->unknown_884 || !Player::s_player->hasFlags(Character::FLAG_HARD_LOCK))) {
        CameraManager::getInstance()->releaseTouch = true;
        CameraManager::getInstance()->enterMode(0, Player::s_player, g_cameraSmoothHardlockingFreelookTime,
                                                Player::s_player->isCovered() ? 4 : 0);
    }
}

// Resets the camera behind the player or the vehicle.
void HudScreen::doubleTap()
{
    if (CameraManager::getInstance()->mode == 1 || CameraManager::getInstance()->mode == 2 ||
        CameraManager::getInstance()->mode == 7) {
        Vehicle *vehicle = Player::s_player->getVehicle();
        Lock::getInstance()->setTarget(0, true);
        if (vehicle && vehicle->getVelDirec() == 0) {
            if (GameObjectManager::sGom.vehicleTypes[vehicle->metatype].category == 7) {
                CameraManager::getInstance()->releaseTouch = true;
                CameraManager::getInstance()->enterMode(2, vehicle, 0.3f, 0);
            } else if (!GameObjectManager::isJetpack(vehicle->metatype)) {
                CameraManager::getInstance()->releaseTouch = true;
                CameraManager::getInstance()->enterMode(1, vehicle, 0.3f, 0);
            } else {
                CameraManager::getInstance()->releaseTouch = true;
                CameraManager::getInstance()->enterMode(7, vehicle, 0.3f, 0);
            }
        }
    } else if (CameraManager::getInstance()->isActiveCamera(0) &&
               !(Player::s_player->characterFlags & Character::FLAG_FIRST)) {
        CameraManager::getInstance()->releaseTouch = true;
        CameraManager::getInstance()->enterMode(0, Player::s_player, 0.3f, Player::s_player->isCovered() ? 4 : 0);
    }
}

void HudScreen::debug(glitch::video::IVideoDriver *)
{
}
