// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

void Character::onMonitoredAnimationInterupt(Character *character)
{
    character->resetAnimationToMonitor();
    switch (character->mainAnimation.clip.action) {
    case 67:
        character->resetMass();
        character->resetCollisions();
        character->getBody()->fixtures->shape->SetZMax(1.85f);
        character->getBody()->height = 1.85f;
        character->collidingVehicle = 0;
        character->unknown_88c = 0;
        break;
    case 70:
        // The hint moves the change of the shape out of line, as in retail.
        if (__builtin_expect(character->collidingVehicle || character->unknown_88c, false)) {
            if (character->isPlaying(31) || character->isPlaying(25) || character->isPlaying(26) || character->isPlaying(34)
                || character->isPlaying(37)) {
                character->getBody()->fixtures->shape->SetZMax(0.1f);
                character->getBody()->height = 0.1f;
            }
        }
        character->stopShooting();
        character->setMass(0.01f);
        break;
    case 71:
        if (character->isPlaying(220)) {
            character->collidingVehicle = 0;
            character->unknown_88c = 0;
            character->isMeleeFlinching = false;
        }
        character->applyDamage(0, 14, 0, -1);
        break;
    case 119:
        if (character->getWeapon())
            character->getWeapon()->cleanupWeapon();
        break;
    case 150:
        if (character->unknown_554) {
            if (character->isCurrentPlayer()) {
                if (character->isPlaying(170)) {
                    g_throwGrenadeEnded = true;
                    Player::s_player->setWeapon(character->getWeapon()->getWeaponType());
                    Player::s_player->Character::leaveCombat();
                }
            } else if (character->getWeapon()) {
                if (character->getWeapon()->getWeaponType() == 28 || character->getWeapon()->getWeaponType() == 29
                    || character->getWeapon()->getWeaponType() == 30) {
                    character->getWeapon()->reload(character->weaponInfos);
                    character->getWeapon()->reloadProjectile(character->weaponInfos);
                }
            }
        }
        break;
    case 211:
        if (character->isPlaying(175) || character->isPlaying(176))
            character->restoreWeapon();
        break;
    }
}
