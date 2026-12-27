// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// FLAGS: --param large-unit-insns=1 --param inline-unit-growth=20
// Retail calls some singleton accessors out of line here. The parameters stand in for
// the inlining budget of the original translation unit; their values are not known.

#include "CHudManager.h"

void CHudManager::drawGrenadeButton(const void *button)
{
    const HudElement *element = static_cast<const HudElement *>(button);
    if (Player::s_player) {
        Weapon *weapon = WeaponManager::getInstance()->getWeaponOfClass(Player::s_player, 4);
        if (weapon && !WeaponManager::getInstance()->areAmmoUnlimited(*Player::s_player->weaponInfos)) {
            int ammo = WeaponManager::getInstance()->getAmmo(weapon->getAmmoType(), *Player::s_player->weaponInfos);
            if (ammo > 0) {
                Region region;
                element->calculateFrameRegion(region, 208);
                int x = region.left;
                int y = region.top;
                element->setAlpha();
                element->drawNumber(ammo, x, y, -2);
                element->resetAlpha();
            }
        }
    }
}

void CHudManager::updateGrenadeButton(void *button)
{
    if (Player::s_player) {
        Weapon *weapon = WeaponManager::getInstance()->getWeaponOfClass(Player::s_player, 4);
        if (weapon) {
            int frame;
            if (weapon->type == 268)
                frame = 211;
            else if (weapon->type == 326)
                frame = 212;
            else if (weapon->type == 248)
                frame = 213;
            else
                frame = 208;
            static_cast<HudElement *>(button)->SetFrame(frame);
        }
    }
}

void CHudManager::hide_XPERIA()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->hide_XPERIA();
    else if (activeHud->isFlyingHud())
        static_cast<CFlyingHud *>(activeHud)->hide_XPERIA();
    else if (activeHud->isDrivingHud())
        static_cast<CDrivingHud *>(activeHud)->hide_XPERIA();
    if (shown && !CHudManager::getInstance()->isMinimapVisible())
        CHudManager::getInstance()->show();
}
