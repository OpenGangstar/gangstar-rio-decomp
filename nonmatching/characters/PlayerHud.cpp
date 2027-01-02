// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// NONMATCHING: updateHUD: 3,036 of 3,076 bytes. Sections, by offset in retail:
//   0x000 tutorials, sprint, near car            exact
//   0x1bc near shop, weapon, item, interaction   exact
//   0x23c cover, vehicle state, occupants        exact (0x3a4, the car button, included)
//   0x3a8 vehicle and health bars                same instructions, r2 and r3 exchanged
//   0x3dc second halves of the tests above       exact
//   0x644 attack and grenade buttons             exact but for two reloads that use r3 for r2
//   0x770 weapon hidden, no cover                exact
//   0x7e4 bars of an armed vehicle, car button   same instructions, other block order
//   0x88c weapon tutorials                       different: retail repeats getWeapon()->getWeaponType()
//   0x9a8 nitro, late tests, getup tutorials     same instructions, other block order
// What is left follows from the order in which GCC connects blocks of equal frequency: the repeated
// test appears and disappears with unrelated changes elsewhere in the function.
// Tried: 8 forms of the car button, 5 of the bars, 5 of the driver flags, 3 of the nitro test, and
// both directions of the tests for sprint, cover, getup, attack, vehicle and sniping.
// Round 8 (one sweep of 32 forms with and without -fno-early-inlining, then 10 forms by hand): when the
// tests of the car button stand in a statement of their own, 0x88c becomes exact, but the car button is
// not (3,072 or 3,080 bytes; 3,076 without -fno-early-inlining). Retail asks for the HUD first and
// tests after it, as the helper does, so the helper stays.
// Round 9 (1 attempt by hand): the manager in a local, then the four tests in an if that clears a bool, then
// the call: 3,036 bytes, 3,032 without -fno-early-inlining; the car button is lost and 0x88c stays open.
//
// Player::updateHUD, apart from the rest of the class because it needs the game objects and shops.

// -fno-early-inlining is fitted: without it updateHUD has 3,028 bytes.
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

static inline bool showsCarButton(bool isDriver, bool hasDriver, bool isDrivenByActor)
{
    if (!isDriver && hasDriver && isDrivenByActor && gDisableCarButtonWhenPassenger)
        return false;
    return true;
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
        if (isDriver && !isArmed
            && (GameObjectManager::sGom.isCar(getVehicle()->metatype)
                || isBike(getVehicle()->metatype))) {
            CHudManager::getInstance()->toggleNitroButton(getNitros() > 0);
            CHudManager::getInstance()->toggleNitroIndicatorButton(getNitros() > 0);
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
