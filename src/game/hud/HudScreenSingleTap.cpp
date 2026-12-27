// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "HudScreen.h"

// Locks the tapped target, or releases the locked one if it was tapped again.
void HudScreen::singleTap()
{
    if (!CameraManager::getInstance()->camera)
        return;
    if (Player::s_player->isInSnipingHUD())
        return;
    LevelObject *target = tappedTarget(touchPoint, CameraManager::getInstance()->camera->getPosition());
    if (target) {
        const bool isLocked = Player::s_player->targetLocked && target == Player::s_player->target;
        if (isLocked) {
            delete g_currentTargetDebuggerTab;
            g_currentTargetDebuggerTab = 0;
            Player::s_player->leaveCombat();
        } else {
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
            if (Player::s_player->unknown_884) {
                if (Player::s_player->hasFlags(Character::FLAG_HARD_LOCK))
                    return;
            }
            CameraManager::getInstance()->releaseTouch = true;
            CameraManager::getInstance()->enterMode(0, Player::s_player, g_cameraSmoothHardlockingSwitchTime,
                                                    Player::s_player->isCovered() ? 4 : 0);
        }
    } else if (Player::s_player->target) {
        delete g_currentTargetDebuggerTab;
        g_currentTargetDebuggerTab = 0;
        Player::s_player->leaveCombat();
    }
}
