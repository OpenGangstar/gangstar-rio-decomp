// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// NONMATCHING: updateHUD: about 60 bytes short of 3,076. The instructions of the blocks agree; retail keeps
// two more copies of the tests for a shop and an item near by, joins the paths of toggleCarButton
// at the other copy, and swaps two stores of flags on the stack. -fno-tree-ter gives the same.
// Tried: the order of the assignments, separate calls and helpers for toggleCarButton, a flag for
// the shop, and helpers for the distances.
//
// Player::updateHUD, apart from the rest of the class because it needs the game objects and shops.

#include "../../src/game/characters/PlayerTypes.h"

namespace glf {
class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

extern bool isFlagPowerAOnPlayer;
extern bool gDisableCarButtonWhenPassenger;

class OnFootControlHandler {
public:
    static bool s_tutoOnTheFloor;
};

class GameObject : public LevelObject {
public:
    virtual void CreateBody();
    virtual void Load(const void *data, glitch::collada::CColladaFactory *factory);
    virtual void setMaxHealth(int amount);
    virtual void setHealth(int amount);
    virtual void addHealth(int amount, bool unknown);
    virtual float isDestroyed() const; // retail compares the result as a number
};

static inline float distanceBetween(const Vector3 &position, const Vector3 &other)
{
    return (position - other).getLengthSQ();
}

static inline bool isBike(int metatype)
{
    if (GameObjectManager::sGom.infos[metatype].type == 5)
        return true;
    return metatype == 5;
}

static inline bool hasStateFlags(unsigned long long state, unsigned long long flags)
{
    return (state & flags) == flags;
}

void Player::updateHUD()
{
    if ((unknown_77e || isFallenDown) && !unknown_77d && !unknown_778) {
        if (!OnFootControlHandler::s_tutoOnTheFloor) {
            if (MenuMgr::getInstance()->textLayout) {
                if (Application::s_application->getPowerAConnected()) {
                    MenuMgr::getInstance()->textLayout->showTutorial(12602, 12939, 0);
                } else if (!isFlagPowerAOnPlayer) {
                    if (glf::App::GetInstance()->isXperia())
                        MenuMgr::getInstance()->textLayout->showTutorial(12602, 12911, 0);
                    else
                        MenuMgr::getInstance()->textLayout->showTutorial(12602, 12603, 0);
                }
                isFlagPowerAOnPlayer = false;
            }
            OnFootControlHandler::s_tutoOnTheFloor = true;
        }
        CHudManager::getInstance()->showGetup();
    } else {
        CHudManager::getInstance()->hideGetup();
    }

    if (MenuMgr::getInstance()->textLayout) {
        if (currentConsumable == 2 && !unknown_b68[0]) {
            MenuMgr::getInstance()->textLayout->showTutorial(12614, 12615, 0);
            unknown_b68[0] = true;
        }
        if (currentConsumable == 3 && !unknown_b68[1]) {
            MenuMgr::getInstance()->textLayout->showTutorial(12617, 12618, 0);
            unknown_b68[1] = true;
        }
        if (currentConsumable == 1 && !unknown_b68[2]) {
            MenuMgr::getInstance()->textLayout->showTutorial(12620, 12621, 0);
            unknown_b68[2] = true;
        }
        if (getWeapon()->getWeaponType() == 27 && !unknown_b68[3]) {
            MenuMgr::getInstance()->textLayout->showTutorial(12623, 12624, 0);
            unknown_b68[3] = true;
        }
        if (getWeapon()->getWeaponType() == 7 && !unknown_b68[4]) {
            MenuMgr::getInstance()->textLayout->showTutorial(12608, 12609, 0);
            unknown_b68[4] = true;
        }
        if (getWeapon()->getWeaponType() == 18 && !unknown_b68[5]) {
            MenuMgr::getInstance()->textLayout->showTutorial(12611, 12612, 0);
            unknown_b68[5] = true;
        }
    }

    if (!unknown_77e && !unknown_77d && !isFallenDown && !isCovered() && bloodlustTimer <= 0)
        CHudManager::getInstance()->showSprint();
    else
        CHudManager::getInstance()->hideSprint(false);

    // Only the nearest thing gets the button.
    CHudManager *hud = CHudManager::getInstance();
    bool isFree = true;
    if ((vehicleToEnter
         && (!closestShop
             || distanceBetween(closestShop->GetPosition(), GetPosition()) > distanceBetween(vehicleToEnter->GetPosition(), GetPosition())))
        || (s_player->vehicleFlags & GOTO_VEHICLE)) {
        hud->nearCar();
        isFree = false;
    } else {
        hud->notNearCar();
    }
    if (isFree && closestShop
        && closestShop->radius * closestShop->radius > distanceBetween(closestShop->GetPosition(), GetPosition())) {
        hud->nearShop();
        isFree = false;
    } else if (hud->isNearShop()) {
        hud->notNearShop();
        closestShop = 0;
    }
    if (isFree && swappableWeapon) {
        isFree = false;
        hud->nearSwappableWeapon(swappableWeapon);
    } else if (hud->isNearSwappableWeapon()) {
        hud->notNearSwappableWeapon();
    }
    if (isFree && closestGameObject && closestGameObject->isDestroyed() == 0.0f
        && distanceBetween(closestGameObject->GetPosition(), GetPosition()) < 90000.0f) {
        hud->nearItem();
        isFree = false;
    } else if (hud->isNearItem()) {
        hud->notNearItem();
        closestGameObject = 0;
    }
    if (isFree && interaction) {
        hud->setInteractionIcon(interaction->icon);
        hud->nearInteraction();
    } else if (hud->isNearInteraction()) {
        hud->notNearInteraction();
    }

    if ((!isInWater() && !isHurdling && !isClimbing && inCoverRange()) || unknown_554)
        CHudManager::getInstance()->nearCover(unknown_554);
    else
        CHudManager::getInstance()->notNearCover();

    const bool isInVehicle = vehicle && hasStateFlags(stateFlags, 0x100);
    const bool isGunner = isInTurret();
    const bool isDriver = hasStateFlags(stateFlags, 0x100) && unknown_708 == 0;
    const bool isAttackAllowed = canAttack();
    const bool hasWeaponSelector = showWeaponSelector();
    const bool hasGrenade = WeaponManager::getInstance()->hasGrenade(this);
    Weapon *weapon = getWeapon();
    if (isInVehicle) {
        Vehicle *current = getVehicle();
        bool isDrivenByActor = false;
        bool hasDriver = false;
        Character *driver = current->getOccupant(0);
        if (driver) {
            hasDriver = true;
            if (driver->isActor())
                isDrivenByActor = true;
        }
        const bool isTank = current->unknown_4f4;
        const bool isArmed = current->unknown_70c;
        CHudManager::getInstance()->toggleDrivingButtons(isDriver);
        if (isDriver && !isArmed
            && (GameObjectManager::sGom.isCar(getVehicle()->metatype)
                || isBike(getVehicle()->metatype))) {
            CHudManager::getInstance()->toggleNitroButton(getNitros() > 0);
            CHudManager::getInstance()->toggleNitroIndicatorButton(getNitros() > 0);
        }
        CHudManager::getInstance()->toggleCarButton(isDriver || !hasDriver || !isDrivenByActor || !gDisableCarButtonWhenPassenger);
        CHudManager::getInstance()->toggleVehicleBar(!isTank && !isArmed);
        CHudManager::getInstance()->toggleHealthBar(isTank || isArmed);
        CHudManager::getInstance()->toggleConsumableSelector(isArmed);
    } else {
        CHudManager::getInstance()->toggleConsumableSelector(true);
        CHudManager::getInstance()->toggleNitroButton(false);
        CHudManager::getInstance()->toggleNitroIndicatorButton(false);
    }

    if (isAttackAllowed) {
        if (weapon)
            weapon->show();
        CHudManager::getInstance()->toggleAttackButton(
            (!isGrenadeHeld || g_grenadesInSelector || g_throwGrenadeEnded) && (!isInVehicle || hasWeaponSelector));
        CHudManager::getInstance()->toggleGrenadeButton(
            !g_grenadesInSelector && hasGrenade && (!isInVehicle || isGunner));
        CHudManager::getInstance()->toggleThrowBar(
            !g_grenadesInSelector && hasGrenade && (!isInVehicle || isGunner));
    } else {
        if (isAttackHeld || isGrenadeHeld) {
            stopShooting();
            isAttackHeld = false;
            isGrenadeHeld = false;
        }
        if (weapon)
            weapon->hide();
        CHudManager::getInstance()->toggleAttackButton(false);
        CHudManager::getInstance()->toggleGrenadeButton(false);
        CHudManager::getInstance()->toggleThrowBar(false);
    }
    if (isInSnipingHUD()) {
        CHudManager::getInstance()->toggleAttackButton(false);
        CHudManager::getInstance()->toggleGrenadeButton(false);
        CHudManager::getInstance()->toggleWeaponSelector(false);
        CHudManager::getInstance()->toggleConsumableSelector(false);
        CHudManager::getInstance()->toggleHealthBar(false);
        CHudManager::getInstance()->toggleThrowBar(false);
    }
}
