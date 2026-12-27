// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "HudScreen.h"

// Retail has both members out of line too, for the other classes of its unit. The instance of normalize() delays its
// expansion until after the pass that guards dead library calls, so the unused square root stays as in retail. The
// instance of the destructor decides the order of the cold blocks.
template glitch::core::vector3d<float> &glitch::core::vector3d<float>::normalize();
template boost::intrusive_ptr<glitch::scene::ICameraSceneNode>::~intrusive_ptr();

// Returns the object under the point, characters first.
LevelObject *HudScreen::tappedTarget(glf::Point<short> &point, const glitch::core::vector3d<float> &) const
{
    const glitch::core::position2d<int> cursor(point.x, point.y);
    glitch::scene::ISceneCollisionManager *manager =
        Application::GetInstance()->device->sceneManager->collisionManager;
    const glitch::core::line3d<float> ray =
        manager->getRayFromScreenCoordinates(cursor, CameraManager::getInstance()->getCamera());
    const glitch::core::vector3d<float> end = ray.end;
    glitch::core::vector3d<float> direction = end - ray.start;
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
