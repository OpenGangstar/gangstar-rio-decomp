// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define SINGLETONS_OUT_OF_LINE
#define VECTOR_SUM_OUT_OF_LINE
#include "CharacterInternal.h"

// Turns a rotation further by another one. The attribute is an inference: the
// retail code has the product expanded at both calls, although the compiler
// considers them too rare to expand on its own.
// Stand-in for the inlining budget of the original file: without always_inline Character::onAnimationEnd has 5104 bytes in
// place of 5296.
static inline __attribute__((always_inline)) void turnBy(glitch::core::quaternion &rotation, const glitch::core::quaternion &other)
{
    rotation = glitch::core::quaternion(other.W * rotation.X + other.X * rotation.W + other.Y * rotation.Z - other.Z * rotation.Y,
        other.W * rotation.Y + other.Y * rotation.W + other.Z * rotation.X - other.X * rotation.Z,
        other.W * rotation.Z + other.Z * rotation.W + other.X * rotation.Y - other.Y * rotation.X,
        other.W * rotation.W - rotation.X * other.X - other.Y * rotation.Y - rotation.Z * other.Z);
}

// The order of the cases below only decides between code blocks that the compiler
// considers equally frequent, but the retail layout depends on it.
bool Character::onAnimationEnd(Character *character, AnimationManager::Clip clip)
{
    bool result = false;
    switch (clip.action) {
    case 102:
        if (character->unknown_778 == 3) {
            character->setAnimation(103, 1.0f, 0, onAnimationEnd, false);
            character->unknown_65c = true;
            character->unknown_778 = 4;
            character->unknown_640 = 0.0f;
            character->climbState.unknown_04 = 0.0f;
            character->climbState.height = 0.0f;
            character->unknown_64c = 0.0f;
            character->unknown_650 = 1;
            character->unknown_654 = true;
            character->unknown_658 = 5000.0f;
        }
        break;
    case 103:
        if (character->unknown_778 == 4) {
            character->setAnimation(101, 1.0f, 0, onAnimationEnd, false);
            character->unknown_65c = true;
            character->unknown_778 = 5;
            character->unknown_640 = 0.0f;
            character->climbState.unknown_04 = 0.0f;
            character->climbState.height = 0.0f;
            character->unknown_64c = 0.0f;
            character->unknown_650 = 1;
            character->unknown_654 = true;
            character->unknown_658 = 5000.0f;
        }
        break;
    case 70: {
        const bool wasHit = character->collidingVehicle || character->unknown_88c;
        if (wasHit && (character->getDescriptorID(31) == clip.id || character->getDescriptorID(25) == clip.id
                || character->getDescriptorID(26) == clip.id || character->getDescriptorID(34) == clip.id
                || character->getDescriptorID(37) == clip.id)) {
            character->getBody()->fixtures->shape->SetZMax(0.1f);
            character->getBody()->height = 0.1f;
        }
        character->stopShooting();
        character->setMass(0.01f);
        break;
    }
    case 71:
        if (character->getDescriptorID(220) == clip.id) {
            character->collidingVehicle = 0;
            character->unknown_88c = 0;
            character->isMeleeFlinching = false;
            result = character->setAnimation(161, 1.0f, 125, onAnimationEnd, false);
        } else if (character->getDescriptorID(75) == clip.id) {
            character->isMeleeFlinching = false;
        } else if (!(character->target && character->target->isHuman() && static_cast<Character *>(character->target)->isMeleeing)
            && (unsigned int)character->flinchVariant <= 1) {
            character->playSFX(20);
            AnimationManager::getInstance()->switchAnimation(character->animations, 71, character->animations, character->flinchVariant + 123);
            if (AnimationManager::getInstance()->getAnimation(character->animations, 71) > 0)
                result = character->setAnimation(71, 1.0f, 1, onMeleeFlinchReturnAnimationEnd, false);
            character->flinchVariant = -1;
        }
        character->applyDamage(0, 14, 0, -1);
        break;
    case 100:
    case 105:
        character->unknown_778 = 6;
        character->unknown_66a = true;
        break;
    case 101:
        if (character->unknown_778 == 5) {
            Vector3 offset = character->GetRotation() * character->attachNode->getPosition();
            offset.Z = character->unknown_664;
            character->SetPosition(character->GetPosition() + offset);
            character->attachNode->setPosition(Vector3(0.0f, 0.0f, 0.0f));
            character->setAnimation(79, 1.0f, 0, onAnimationEnd, false);
            character->setAnimation(89, 1.0f, 0, onAnimationEnd, false);
            character->unknown_520 = true;
            character->unknown_521 = true;
            character->unknown_778 = 0;
            character->unknown_66a = false;
            character->unknown_65c = false;
            character->unknown_660 = 0.0f;
            character->unknown_664 = 0.0f;
            character->unknown_640 = 0.0f;
            character->climbState.unknown_04 = 0.0f;
            character->climbState.height = 0.0f;
            character->unknown_64c = 0.0f;
            character->unknown_650 = 1;
            character->unknown_654 = true;
            character->unknown_658 = 5000.0f;
            character->unknown_6bc = 0.0f;
            if (character->isCurrentPlayer())
                CameraManager::getInstance()->setClimbingMode(false);
        }
        break;
    case 191:
    case 194:
        if (character->getVehicle() && character->getVehicle()->unknown_7d8)
            character->getVehicle()->areDoorsClosed();
        break;
    case 184:
        character->enterVehicleInstantly = true;
        break;
    case 187:
        character->enterVehicleInstantly = false;
        break;
    case 64:
    case 66:
        if (character->hasState(STATE_DYING)) {
            character->removeCollisions(false);
            character->finalizeDeath();
        }
        break;
    case 65:
        if (character->hasState(STATE_DYING)) {
            character->removeCollisions(false);
            character->finalizeDeath();
        } else {
            result = character->removeMainAnimation(125);
        }
        break;
    case 67:
        character->resetMass();
        character->resetCollisions();
        character->getBody()->fixtures->shape->SetZMax(1.85f);
        character->getBody()->height = 1.85f;
        character->collidingVehicle = 0;
        character->unknown_88c = 0;
        result = character->setAnimation(79, 1.0f, 125, onAnimationEnd, false);
        break;
    case 215:
        result = character->setAnimation(212, 1.0f, 125, onAnimationEnd, false);
        break;
    case 211:
        if (character->getDescriptorID(175) == clip.id || character->getDescriptorID(176) == clip.id)
            character->restoreWeapon();
        break;
    case 112:
        if (character->getDescriptorID(83) == clip.id || character->getDescriptorID(85) == clip.id) {
            if (character->isAnimationValid(4))
                result = character->setAnimation(4, 1.0f, 125, onAnimationEnd, false);
        }
        break;
    case 144:
        if (character->getWeapon()) {
            if (!character->unknown_554)
                character->removeSubAnimation(0);
            else if (character->coverFacingLeft)
                result = character->setAnimation(82, 1.0f, 125, onAnimationEnd, false);
            else
                result = character->setAnimation(84, 1.0f, 125, onAnimationEnd, false);
            character->getWeapon()->reload(character->weaponInfos);
            if (character->isCurrentPlayer() && character->unknown_a08 && character->getWeapon()->hasSpecialHUD()) {
                character->unknown_a07 = true;
                character->unknown_a08 = false;
                character->vehicleFlags &= ~0x40;
            } else if (character->getWeapon()->getWeaponType() == 33 || character->getWeapon()->getWeaponType() == 34
                || character->getWeapon()->getWeaponType() == 28 || character->getWeapon()->getWeaponType() == 29
                || character->getWeapon()->getWeaponType() == 30) {
                character->getWeapon()->reloadProjectile(character->weaponInfos);
            }
            if (!character->unknown_554)
                character->readyToShoot = true;
            character->unknown_6ea = false;
            character->unknown_6eb = false;
            character->setAimingTimer();
        }
        break;
    case 158:
    case 217:
        result = character->setAnimation(219, 1.0f, 125, onAnimationEnd, false);
        break;
    case 148:
        result = character->setAnimation(79, 1.0f, 125, onAnimationEnd, false);
        break;
    case 150:
        if (AnimationManager::isSubAnimation(clip.id))
            result = character->removeSubAnimation(0);
        if (character->unknown_554) {
            if (character->isCurrentPlayer()) {
                if (character->isPlaying(170)) {
                    g_throwGrenadeEnded = true;
                    Player::s_player->setWeapon(character->getWeapon()->getWeaponType());
                    Player::s_player->Character::leaveCombat();
                }
            } else if (character->getWeapon()
                && (character->getWeapon()->getWeaponType() == 28 || character->getWeapon()->getWeaponType() == 29
                    || character->getWeapon()->getWeaponType() == 30)) {
                character->getWeapon()->reload(character->weaponInfos);
                character->getWeapon()->reloadProjectile(character->weaponInfos);
            }
        }
        break;
    case 163:
        if (character->getDescriptorID(155) == clip.id)
            result = character->setAnimation(82, 1.0f, 125, onAnimationEnd, false);
        else if (character->getDescriptorID(156) == clip.id)
            result = character->setAnimation(84, 1.0f, 125, onAnimationEnd, false);
        character->setCoverState(true);
        break;
    case 169:
        character->removeSubAnimation(125);
        if (character->isCurrentPlayer()) {
            g_throwGrenadeEnded = true;
            Player::s_player->setWeapon(character->getWeapon()->getWeaponType());
            Player::s_player->Character::leaveCombat();
        }
        if (character->isLockedToTarget()) {
            character->setAction(1, character->getAimAnimation());
            character->setNextAnimation(1, 1.0f, 125, onAnimationEnd);
        }
        break;
    case 181: {
        character->resetCollisions();
        if (character->hasState(STATE_40000000))
            character->stateFlags &= ~STATE_40000000;
        if (character->isFallenDown) {
            character->isFallenDown = false;
            character->unknown_77e = true;
        } else if (!character->unknown_778) {
            result = character->setAnimation(79, 1.0f, 0, onAnimationEnd, false);
        }
        {
            glitch::core::CMatrix4<float> matrix(character->getSceneNode()->getRelativeTransformation());
            glitch::core::quaternion rotation(matrix);
            turnBy(rotation, glitch::core::ZRotation(1.5707964f));
            character->getSceneNode()->setRotation(rotation);
        }
        {
            glitch::core::CMatrix4<float> matrix(character->attachNode->getRelativeTransformation());
            glitch::core::quaternion rotation(matrix);
            turnBy(rotation, glitch::core::ZRotation(-1.5707964f));
            character->attachNode->setRotation(rotation);
        }
        character->getSceneNode()->updateAbsolutePosition(true);
        break;
    }
    case 1:
    case 142:
        character->readyToShoot = true;
        break;
    case 19:
        character->setMass(0.01f);
        result = character->setAnimation(79, 1.0f, 125, onAnimationEnd, false);
        if (character->vehicleFlags & 0x10) {
            character->unknown_625 = false;
            character->resetMass();
        }
        break;
    case 43:
        if (character->getDescriptorID(53) == clip.id || character->getDescriptorID(52) == clip.id || character->getDescriptorID(46) == clip.id
            || character->getDescriptorID(49) == clip.id) {
            character->climbKind = 0;
            character->unknown_ab0[0] = true;
        } else if (character->getDescriptorID(50) == clip.id) {
            character->climbKind = 3;
            character->unknown_63c = true;
        } else if (character->getDescriptorID(51) == clip.id) {
            character->climbKind = 4;
            character->unknown_63c = true;
        } else if (character->getDescriptorID(44) == clip.id) {
            character->climbKind = 6;
            character->unknown_63c = true;
        } else if (character->getDescriptorID(45) == clip.id) {
            character->climbKind = 7;
            character->unknown_63c = true;
        } else if (character->getDescriptorID(47) == clip.id) {
            character->climbKind = 9;
            character->unknown_63c = true;
        } else if (character->getDescriptorID(48) == clip.id) {
            character->climbKind = 10;
            character->unknown_63c = true;
        }
        break;
    case 63:
        if (character->hasState(STATE_DYING))
            character->removeCollisions(false);
        // Fall through.
    case 62:
        character->finalizeDeath();
        break;
    case 109:
        character->applyDamage(character->maxHealth, 8, 0, -1);
        // Fall through.
    case 104:
    case 110:
    case 111:
        character->unknown_520 = true;
        character->unknown_521 = true;
        character->unknown_778 = 0;
        character->unknown_65c = false;
        character->unknown_66a = false;
        character->unknown_660 = 0.0f;
        character->unknown_664 = 0.0f;
        character->unknown_640 = 0.0f;
        character->climbState.unknown_04 = 0.0f;
        character->climbState.height = 0.0f;
        character->unknown_64c = 0.0f;
        character->unknown_650 = 1;
        character->unknown_654 = true;
        character->unknown_658 = 5000.0f;
        character->climbKind = 0;
        character->isHurdling = false;
        character->setClimbing(false);
        character->animationPlayerBlend = 1;
        if (character->getHealth() > 0) {
            character->setAnimation(79, 1.0f, 125, onAnimationEnd, false);
            character->setAnimation(89, 1.0f, 125, onAnimationEnd, false);
        }
        if (character->isCurrentPlayer() && GS3DStuff::isInGame())
            Application::s_application->controls->unlock();
        break;
    default:
        break;
    }
    if (character->isMonitoredAnimation(clip.action))
        character->resetAnimationToMonitor();
    return result;
}
