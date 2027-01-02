// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// Player::updateHUD, apart from the rest of the class because it needs the game objects and shops.
//
// -fno-early-inlining is fitted: without it 93 words differ. always_inline on showNitroButtons is fitted too:
// with this flag GCC keeps a helper with two callers as a call, and retail has it expanded.
//
// GCC places the blocks by frequency, and these forms decide it:
// - the tests for the nitro buttons are nested, and both kinds of vehicle call the helper themselves;
// - canTakeCover is a named bool, so the test of isClimbing does not guard a call directly;
// - showsCarButton returns early for the driver, which gives the driver a copy of the argument;
// - showGetupTutorial returns early, which makes the tutorial without power-A connected the likelier one.
// The names of the helpers are inferred.
#include "PlayerTypes.h"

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

static inline bool showsCarButton(bool isDriver, bool hasDriver, bool isDrivenByActor)
{
    if (isDriver)
        return true;
    return !(hasDriver && isDrivenByActor && gDisableCarButtonWhenPassenger);
}

static inline __attribute__((always_inline)) void showNitroButtons(Player *player)
{
    CHudManager::getInstance()->toggleNitroButton(player->getNitros() > 0);
    CHudManager::getInstance()->toggleNitroIndicatorButton(player->getNitros() > 0);
}

static inline void showGetupTutorial()
{
    if (Application::s_application->getPowerAConnected()) {
        MenuMgr::getInstance()->textLayout->showTutorial(12602, 12939, 0);
        return;
    }
    if (isFlagPowerAOnPlayer)
        return;
    if (!glf::App::GetInstance()->isXperia())
        MenuMgr::getInstance()->textLayout->showTutorial(12602, 12603, 0);
    else
        MenuMgr::getInstance()->textLayout->showTutorial(12602, 12911, 0);
}

void Player::updateHUD()
{
    if ((unknown_77e || isFallenDown) && !unknown_77d && !unknown_778) {
        if (!OnFootControlHandler::s_tutoOnTheFloor) {
            if (MenuMgr::getInstance()->textLayout) {
                showGetupTutorial();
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
    if (isFree && closestShop) {
        if (closestShop->radius * closestShop->radius > distanceBetween(closestShop->GetPosition(), GetPosition())) {
            hud->nearShop();
            isFree = false;
        } else if (hud->isNearShop()) {
            hud->notNearShop();
            closestShop = 0;
        }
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
    if (isFree && closestGameObject && closestGameObject->isDestroyed() == 0.0f) {
        if (distanceBetween(closestGameObject->GetPosition(), GetPosition()) < 90000.0f) {
            hud->nearItem();
            isFree = false;
        } else if (hud->isNearItem()) {
            hud->notNearItem();
            closestGameObject = 0;
        }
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

    const bool canTakeCover = !isInWater() && !isHurdling && !isClimbing;
    if ((canTakeCover && inCoverRange()) || unknown_554)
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
            if (driver->isActor()) {
                hasDriver = true;
                isDrivenByActor = true;
            } else {
                hasDriver = true;
            }
        }
        const bool isTank = current->unknown_4f4;
        const bool isArmed = current->unknown_70c;
        CHudManager::getInstance()->toggleDrivingButtons(isDriver);
        if (isDriver && !isArmed) {
            if (GameObjectManager::sGom.isCar(getVehicle()->metatype))
                showNitroButtons(this);
            else if (isBike(getVehicle()->metatype))
                showNitroButtons(this);
        }
        CHudManager::getInstance()->toggleCarButton(showsCarButton(isDriver, hasDriver, isDrivenByActor));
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
