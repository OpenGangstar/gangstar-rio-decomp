// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/hud/HudScreen.h"

// Not matching: 612 bytes, retail 600. Retail has no sign check in front of the unused square root,
// so its result was still used when GCC removed dead library calls. With -fno-tree-builtin-call-dce the size is equal
// and only the position of the square root block differs (24 of 150 words), but no other function supports that flag.
// Returns the object under the point, characters first.
LevelObject *HudScreen::tappedTarget(glf::Point<short> &point, const glitch::core::vector3d<float> &) const
{
    const glitch::core::position2d<int> cursor(point.x, point.y);
    glitch::scene::ISceneCollisionManager *manager =
        Application::GetInstance()->device->sceneManager->collisionManager;
    const glitch::core::line3d<float> ray =
        manager->getRayFromScreenCoordinates(cursor, CameraManager::getInstance()->getCamera());
    glitch::core::vector3d<float> direction = ray.end - ray.start;
    direction.normalize();
    if (gDebugScreenTargeting) {
        boxes.clear();
        tboxes.clear();
        _ray = ray;
    }
    LevelObject *target = getClickedTarget(ray, true);
    if (!target)
        target = getClickedTarget(ray, false);
    if (target && target->isDead())
        target = 0;
    return target;
}
