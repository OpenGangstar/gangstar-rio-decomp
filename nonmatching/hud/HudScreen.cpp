// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/hud/HudScreen.h"

// Not matching: 416 bytes, retail 408. Retail builds the second box color in a register and scales
// the loop index on every pass.
// Handles the taps once no further tap can follow, and draws the boxes of the
// last target search when that is enabled.
void HudScreen::update(double)
{
    if (!enabled)
        return;
    if (tapCount > 0 && Application::GetInstance()->device->timer->getTime() - touchTime > 225) {
        if (tapCount > 1)
            doubleTap();
        else
            singleTap();
        tapCount = 0;
    }
    if (gDebugScreenTargeting) {
        GS3DStuff::draw3DLineBuffered(_ray.start, _ray.end, glitch::video::SColor(255, 255, 255, 255));
        for (unsigned int i = 0; i < boxes.size(); ++i) {
            GS3DStuff::draw3DBoxBuffered(boxes[i], glitch::video::SColor(255, 0, 0, 255));
            GS3DStuff::draw3DBoxBuffered(tboxes[i], glitch::video::SColor(0, 0, 255, 255));
        }
    }
}

// Not matching: 612 bytes, retail 600. Retail has no sign check in front of the unused square root,
// so its result was still used when GCC removed dead library calls.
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

// Not matching: 720 bytes, retail 716. Retail returns early behind the sniping check and places the
// branch that releases the target before the debugger tabs.
// Locks the tapped target, or releases the locked one if it was tapped again.
void HudScreen::singleTap()
{
    if (!CameraManager::getInstance()->camera || Player::s_player->isInSnipingHUD())
        return;
    LevelObject *target = tappedTarget(touchPoint, CameraManager::getInstance()->camera->getPosition());
    if (target) {
        if (!Player::s_player->targetLocked || target != Player::s_player->target) {
            delete g_currentTargetDebuggerTab;
            g_currentTargetDebuggerTab = 0;
            Player::s_player->lockTarget(target, true);
            LevelObject *locked = Player::s_player->target;
            if (locked->type->flags & ObjectType::FLAG_CHARACTER)
                g_currentTargetDebuggerTab =
                    new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/HUD/Elements/Screen.cpp", 436, 1)
                        CharacterTab(static_cast<Character *>(locked), ">", "<");
            else if (locked->type->isVehicle)
                g_currentTargetDebuggerTab =
                    new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/HUD/Elements/Screen.cpp", 441, 1)
                        VehicleTab(static_cast<Vehicle *>(locked), ">", "<");
            if (!g_cameraSmoothHardlocking)
                return;
            if (Player::s_player->unknown_884 && Player::s_player->hasFlags(Character::FLAG_HARD_LOCK))
                return;
            CameraManager::getInstance()->releaseTouch = true;
            CameraManager::getInstance()->enterMode(0, Player::s_player, g_cameraSmoothHardlockingSwitchTime,
                                                    Player::s_player->isCovered() ? 4 : 0);
            return;
        }
    } else if (!Player::s_player->target) {
        return;
    }
    delete g_currentTargetDebuggerTab;
    g_currentTargetDebuggerTab = 0;
    Player::s_player->leaveCombat();
}
