// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/hud/CHudManager.cpp.

#include "CHudManager.h"

void CHudManager::setSteeringMode(SteeringMode mode)
{
    steeringMode = mode;
    switch (mode) {
    case STEERING_80000:
        drivingHud->addElements(0x80000);
        drivingHud->removeElements(0x800003);
        break;
    case STEERING_800000:
        drivingHud->addElements(0x800000);
        drivingHud->removeElements(0x80003);
        break;
    case STEERING_2:
        drivingHud->addElements(0x2);
        drivingHud->removeElements(0x880001);
        break;
    default:
        drivingHud->addElements(0x1);
        drivingHud->removeElements(0x880002);
        break;
    }

    if (mode == STEERING_800000 && (drivingHud->hasElements(0xc004) || drivingHud->hasElements(0x8004)))
        setThrottleMode(THROTTLE_300008);
    else if (mode != STEERING_800000
             && (drivingHud->hasElements(0x300008) || drivingHud->hasElements(0x200008)))
        setThrottleMode(THROTTLE_C004);

    if (drivingHud->isVisible()) {
        drivingHud->hide();
        drivingHud->show();
    }
}

void CHudManager::setThrottleMode(ThrottleMode mode)
{
    switch (mode) {
    case THROTTLE_70000:
        drivingHud->addElements(0x70000);
        drivingHud->removeElements(0x30c00c);
        throttleMode = mode;
        break;
    case THROTTLE_300008:
    case THROTTLE_C004:
        if (drivingHud->visibilityBits & 0x800000) {
            drivingHud->addElements(0x300008);
            drivingHud->removeElements(0x7c004);
            throttleMode = THROTTLE_300008;
        } else {
            drivingHud->addElements(0xc004);
            drivingHud->removeElements(0x370008);
            throttleMode = THROTTLE_C004;
        }
        break;
    default:
        break;
    }

    if (drivingHud->isVisible()) {
        drivingHud->hide();
        drivingHud->show();
    }
}

CHudManager::CHudManager()
    : activeHud(0),
      walkingHud(new (HUD_MANAGER_SOURCE, 80, 1) CWalkingHud(this)),
      drivingHud(new (HUD_MANAGER_SOURCE, 81, 1) CDrivingHud(this)),
      flyingHud(new (HUD_MANAGER_SOURCE, 82, 1) CFlyingHud(this)),
      sniperHud(new (HUD_MANAGER_SOURCE, 83, 1) CSniperHud(this)),
      cameraHud(new (HUD_MANAGER_SOURCE, 84, 1) CCameraHud(this)),
      jetpackHud(new (HUD_MANAGER_SOURCE, 85, 1) CJetpackingHud(this)),
      steeringMode(STEERING_800000), throttleMode(THROTTLE_300008), scale(1.0f, 1.0f, 1.0f),
      defaultReceiver(0), sprintHiddenTime(0), locked(false)
{
}

CHudManager::~CHudManager()
{
}

void CHudManager::init()
{
    defaultReceiver = 0;
    activeHud = walkingHud;
}

void CHudManager::displayOnMinimap(LevelObject *object, bool display, bool flag)
{
    CHudManager *hud = getInstance();
    if (display) {
        if (!(object->objectFlags & 32)) {
            object->objectFlags |= 32;
            if (hud->minimap)
                hud->minimap->registerForMapTracking(object, flag);
        }
    } else {
        object->objectFlags &= ~32;
        if (hud->minimap)
            hud->minimap->deregisterForMapTracking(object);
    }
}

void CHudManager::updateNitroIndicatorButton(void *)
{
}

void CHudManager::drawNitroIndicatorButton(const void *button)
{
    const HudElement *element = static_cast<const HudElement *>(button);
    if (Player::s_player && getNitros(Player::s_player) > 0) {
        Region region;
        element->calculateFrameRegion(region, 221);
        int x = region.left;
        int y = region.top;
        element->setAlpha();
        element->drawNumber(getNitros(Player::s_player), x, y, -2);
        element->resetAlpha();
    }
}

void CHudManager::updateNitroButton(void *)
{
}

void CHudManager::drawNitroButton(const void *button)
{
    const HudElement *element = static_cast<const HudElement *>(button);
    if (Player::s_player && getNitros(Player::s_player) > 0) {
        Region region;
        element->calculateFrameRegion(region, 221);
        int x = region.left;
        int y = region.top;
        element->setAlpha();
        element->drawBigNumber(getNitros(Player::s_player), x, y, -2);
        element->resetAlpha();
    }
}

// Creates the sprite sheet and every HUD component, then lists the elements that take
// part in touch handling and drawing.
void CHudManager::load()
{
    sprite = new (HUD_MANAGER_SOURCE, 264, 1) ASprite("./huds.sprite");
    sprite->MakeImage(0, 0);
    sprite->unknown_25 = false;
    ASprite::CreateRenderer(sprite->texture);

    stick = new (HUD_MANAGER_SOURCE, 270, 1) AnalogStick(sprite, 0, 1);
    wheel = new (HUD_MANAGER_SOURCE, 271, 1) Wheel(sprite, 124);
    button_40 = new (HUD_MANAGER_SOURCE, 274, 1)
        VirtualButton(sprite, 114, static_cast<EvVButton::ButtonType::Type>(2), true);
    button_44 = new (HUD_MANAGER_SOURCE, 275, 1)
        VirtualButton(sprite, 113, static_cast<EvVButton::ButtonType::Type>(0), true);
    button_48 = new (HUD_MANAGER_SOURCE, 276, 1)
        VirtualButton(sprite, 115, static_cast<EvVButton::ButtonType::Type>(5), true);
    button_4c = new (HUD_MANAGER_SOURCE, 277, 1)
        VirtualButton(sprite, 116, static_cast<EvVButton::ButtonType::Type>(6), true);
    button_50 = new (HUD_MANAGER_SOURCE, 278, 1)
        VirtualButton(sprite, 176, static_cast<EvVButton::ButtonType::Type>(5), true);
    button_54 = new (HUD_MANAGER_SOURCE, 279, 1)
        VirtualButton(sprite, 177, static_cast<EvVButton::ButtonType::Type>(6), true);
    slider_68 = new (HUD_MANAGER_SOURCE, 281, 1) SlideControl(sprite, 109, 110, SlideControl::MODE_1);
    slider_6c = new (HUD_MANAGER_SOURCE, 282, 1) SlideControl(sprite, 209, 210, SlideControl::MODE_1);
    slider_70 = new (HUD_MANAGER_SOURCE, 283, 1) SlideControl(sprite, 111, 112, SlideControl::MODE_0);
    button_74 = new (HUD_MANAGER_SOURCE, 285, 1)
        VirtualButton(sprite, 107, static_cast<EvVButton::ButtonType::Type>(2), true);
    button_78 = new (HUD_MANAGER_SOURCE, 286, 1)
        VirtualButton(sprite, 108, static_cast<EvVButton::ButtonType::Type>(0), true);
    button_7c = new (HUD_MANAGER_SOURCE, 287, 1)
        VirtualButton(sprite, 175, static_cast<EvVButton::ButtonType::Type>(2), true);
    button_80 = new (HUD_MANAGER_SOURCE, 288, 1)
        VirtualButton(sprite, 174, static_cast<EvVButton::ButtonType::Type>(0), true);
    button_a0 = new (HUD_MANAGER_SOURCE, 289, 1)
        VirtualButton(sprite, 200, static_cast<EvVButton::ButtonType::Type>(26), true);
    coverButton = new (HUD_MANAGER_SOURCE, 291, 1)
        VirtualButton(sprite, 179, static_cast<EvVButton::ButtonType::Type>(20), true);
    swapWeaponButton = new (HUD_MANAGER_SOURCE, 292, 1)
        VirtualButton(sprite, 3, static_cast<EvVButton::ButtonType::Type>(25), true);
    sprintButton = new (HUD_MANAGER_SOURCE, 293, 1) SprintButton(sprite, 196, 197, 198, static_cast<EvVButton::ButtonType::Type>(26), true);
    getupButton = new (HUD_MANAGER_SOURCE, 296, 1)
        VirtualButton(sprite, 199, static_cast<EvVButton::ButtonType::Type>(21), true);
    grenadeButton = new (HUD_MANAGER_SOURCE, 298, 1)
        VirtualButton(sprite, 211, static_cast<EvVButton::ButtonType::Type>(22), true,
                      updateGrenadeButton, drawGrenadeButton);
    nitroButton = new (HUD_MANAGER_SOURCE, 300, 1)
        VirtualButton(sprite, 219, static_cast<EvVButton::ButtonType::Type>(23), true,
                      updateNitroButton, drawNitroButton);
    nitroIndicatorButton = new (HUD_MANAGER_SOURCE, 302, 1)
        VirtualButton(sprite, 220, static_cast<EvVButton::ButtonType::Type>(24), true,
                      updateNitroIndicatorButton, drawNitroIndicatorButton);
    enterShopButton = new (HUD_MANAGER_SOURCE, 304, 1)
        VirtualButton(sprite, 120, static_cast<EvVButton::ButtonType::Type>(4), true);
    enterVehicleButton = new (HUD_MANAGER_SOURCE, 306, 1)
        VirtualButton(sprite, 2, static_cast<EvVButton::ButtonType::Type>(2), true);
    useItemButton = new (HUD_MANAGER_SOURCE, 307, 1)
        VirtualButton(sprite, 120, static_cast<EvVButton::ButtonType::Type>(3), true);
    attackButton = new (HUD_MANAGER_SOURCE, 308, 1)
        VirtualButton(sprite, 4, static_cast<EvVButton::ButtonType::Type>(0), true);
    interactionButton = new (HUD_MANAGER_SOURCE, 309, 1)
        VirtualButton(sprite, 120, static_cast<EvVButton::ButtonType::Type>(28), true);
    radioButton = new (HUD_MANAGER_SOURCE, 313, 1)
        AnimatedButton(sprite, 28, static_cast<EvVButton::ButtonType::Type>(19), false);
    absorbtionBar = new (HUD_MANAGER_SOURCE, 315, 1) AbsorbtionBar(sprite, 230, 231, 233, 232);
    minimap = new (HUD_MANAGER_SOURCE, 320, 1) MiniMap(sprite, 8, 9, 10, 40);
    healthBar = new (HUD_MANAGER_SOURCE, 325, 1) HealthBar(sprite, 41, 43, 44, 42);
    armorBar = new (HUD_MANAGER_SOURCE, 330, 1) ArmorBar(sprite, 45, 46, 48, 47);
    carBar = new (HUD_MANAGER_SOURCE, 335, 1) CarBar(sprite, 121, 122, 123);
    throwBar = new (HUD_MANAGER_SOURCE, 339, 1) ThrowBar(sprite, 194, 195, -1);
    spyGauge = new (HUD_MANAGER_SOURCE, 344, 1) SpyGauge(sprite, 155, 156, 158, 118, 178);
    cashIcon = new (HUD_MANAGER_SOURCE, 350, 1) Cash(sprite, 206, 5000, 500, 0);
    button_ec = new (HUD_MANAGER_SOURCE, 353, 1)
        VirtualButton(sprite, 206, static_cast<EvVButton::ButtonType::Type>(29), true);
    button_ec->show();
    cash = new (HUD_MANAGER_SOURCE, 356, 1) Cash(sprite, 205, 3000, 500, 0);
    cash->lock(true);
    wantedMeter = new (HUD_MANAGER_SOURCE, 360, 1) WantedMeter(sprite, 49, 50);
    int radioFrames[7];
    radioFrames[1] = 160;
    radioFrames[0] = 159;
    radioFrames[2] = 161;
    radioFrames[3] = 162;
    radioFrames[5] = 163;
    radioFrames[4] = 164;
    radioFrames[6] = 165;
    radio = new (HUD_MANAGER_SOURCE, 370, 1) Radio(sprite, radioFrames);
    weaponSelector = new (HUD_MANAGER_SOURCE, 372, 1) WeaponSelector(sprite, 5, 207, 6);
    consumableSelector = new (HUD_MANAGER_SOURCE, 373, 1) ConsumableSelector(sprite, 222, 225, 223);
    hitWarning = new (HUD_MANAGER_SOURCE, 375, 1) HitWarning(sprite, 201);
    snipingScope = new (HUD_MANAGER_SOURCE, 377, 1) HudElement(sprite, 151, false);
    button_b4 = new (HUD_MANAGER_SOURCE, 378, 1)
        VirtualButton(sprite, 154, static_cast<EvVButton::ButtonType::Type>(18), true);
    scopeAttackButton = new (HUD_MANAGER_SOURCE, 379, 1)
        VirtualButton(sprite, 153, static_cast<EvVButton::ButtonType::Type>(0), true);
    scopeBackground = new (HUD_MANAGER_SOURCE, 380, 1) Background(sprite, 152);
    snipingScope->SetElemRegion(0.0f, 0.0f, 1280.0f, 720.0f);
    minisaveButton = new (HUD_MANAGER_SOURCE, 389, 1)
        AnimatedButton(sprite, 46, static_cast<EvVButton::ButtonType::Type>(27), false);
    screen = new (HUD_MANAGER_SOURCE, 391, 1) HudScreen();

    radioButton->setDrawOrder(0);
    minimap->setDrawOrder(2);
    wantedMeter->setDrawOrder(1);
    cashIcon->setDrawOrder(1);
    cash->setDrawOrder(1);
    snipingScope->setDrawOrder(1);

    elements.push_back(minimap);
    elements.push_back(snipingScope);
    elements.push_back(scopeBackground);
    elements.push_back(stick);
    elements.push_back(wheel);
    elements.push_back(button_40);
    elements.push_back(button_44);
    elements.push_back(button_48);
    elements.push_back(button_4c);
    elements.push_back(button_50);
    elements.push_back(button_54);
    elements.push_back(slider_68);
    elements.push_back(slider_6c);
    elements.push_back(slider_70);
    elements.push_back(button_74);
    elements.push_back(button_78);
    elements.push_back(button_7c);
    elements.push_back(button_80);
    elements.push_back(coverButton);
    elements.push_back(getupButton);
    elements.push_back(grenadeButton);
    elements.push_back(nitroButton);
    elements.push_back(nitroIndicatorButton);
    elements.push_back(swapWeaponButton);
    elements.push_back(sprintButton);
    elements.push_back(button_a0);
    elements.push_back(enterVehicleButton);
    elements.push_back(enterShopButton);
    elements.push_back(useItemButton);
    elements.push_back(attackButton);
    elements.push_back(weaponSelector);
    elements.push_back(consumableSelector);
    elements.push_back(radio);
    elements.push_back(button_b4);
    elements.push_back(scopeAttackButton);
    elements.push_back(radioButton);
    elements.push_back(minisaveButton);
    elements.push_back(cash);
    elements.push_back(interactionButton);
    elements.push_back(healthBar);
    elements.push_back(armorBar);
    elements.push_back(carBar);
    elements.push_back(absorbtionBar);
    elements.push_back(button_ec);
    activeHud = walkingHud;
}

void CHudManager::free()
{
    unregDrawableComponents();
    unregUpdatableComponents();
    delete coverButton;
    coverButton = 0;
    delete getupButton;
    getupButton = 0;
    delete grenadeButton;
    grenadeButton = 0;
    delete nitroButton;
    nitroButton = 0;
    delete nitroIndicatorButton;
    nitroIndicatorButton = 0;
    delete swapWeaponButton;
    swapWeaponButton = 0;
    delete sprintButton;
    sprintButton = 0;
    delete button_a0;
    button_a0 = 0;
    delete screen;
    screen = 0;
    delete sprite;
    sprite = 0;
    delete stick;
    stick = 0;
    delete wheel;
    wheel = 0;
    delete slider_68;
    slider_68 = 0;
    delete slider_6c;
    slider_6c = 0;
    delete slider_70;
    slider_70 = 0;
    delete button_74;
    button_74 = 0;
    delete button_78;
    button_78 = 0;
    delete button_7c;
    button_7c = 0;
    delete button_80;
    button_80 = 0;
    delete enterVehicleButton;
    enterVehicleButton = 0;
    delete enterShopButton;
    enterShopButton = 0;
    delete useItemButton;
    useItemButton = 0;
    delete interactionButton;
    interactionButton = 0;
    delete attackButton;
    attackButton = 0;
    delete minimap;
    minimap = 0;
    delete healthBar;
    healthBar = 0;
    delete armorBar;
    armorBar = 0;
    delete absorbtionBar;
    absorbtionBar = 0;
    delete carBar;
    carBar = 0;
    delete throwBar;
    throwBar = 0;
    delete spyGauge;
    spyGauge = 0;
    delete cashIcon;
    cashIcon = 0;
    delete cash;
    cash = 0;
    delete button_ec;
    button_ec = 0;
    delete weaponSelector;
    weaponSelector = 0;
    delete consumableSelector;
    consumableSelector = 0;
    delete snipingScope;
    snipingScope = 0;
    delete scopeBackground;
    scopeBackground = 0;
    delete button_b4;
    button_b4 = 0;
    delete scopeAttackButton;
    scopeAttackButton = 0;
    delete minisaveButton;
    minisaveButton = 0;
    delete drivingHud;
    drivingHud = 0;
    delete flyingHud;
    flyingHud = 0;
    delete walkingHud;
    walkingHud = 0;
    delete sniperHud;
    sniperHud = 0;
    delete cameraHud;
    cameraHud = 0;
    delete jetpackHud;
    jetpackHud = 0;
    delete wantedMeter;
    wantedMeter = 0;
    delete hitWarning;
    hitWarning = 0;
    delete button_40;
    button_40 = 0;
    delete button_44;
    button_44 = 0;
    delete button_48;
    button_48 = 0;
    delete button_4c;
    button_4c = 0;
    delete button_50;
    button_50 = 0;
    delete button_54;
    button_54 = 0;
    delete radio;
    radio = 0;
    delete radioButton;
    radioButton = 0;
}

void CHudManager::driving()
{
    const bool wasVisible = activeHud->isVisible();
    activeHud->hide();
    activeHud = drivingHud;
    stick->switchMode(AnalogStick::MODE_DRIVING);
    if (wasVisible)
        activeHud->show();
}

void CHudManager::flying()
{
    const bool wasVisible = activeHud->isVisible();
    activeHud->hide();
    activeHud = flyingHud;
    stick->switchMode(AnalogStick::MODE_WALKING);
    if (wasVisible)
        activeHud->show();
}

void CHudManager::walking()
{
    bool wasVisible = true;
    if (activeHud) {
        wasVisible = activeHud->isVisible();
        activeHud->hide();
    }
    activeHud = walkingHud;
    stick->switchMode(AnalogStick::MODE_WALKING);
    if (wasVisible) {
        activeHud->show();
        shown = true;
    }
}

void CHudManager::jetpacking()
{
    bool wasVisible = true;
    if (activeHud) {
        wasVisible = activeHud->isVisible();
        activeHud->hide();
    }
    activeHud = jetpackHud;
    stick->switchMode(AnalogStick::MODE_WALKING);
    if (wasVisible)
        activeHud->show();
}

void CHudManager::sniping()
{
    const bool wasVisible = activeHud->isVisible();
    activeHud->hide();
    activeHud = sniperHud;
    if (Player::s_player->getWeapon()->getWeaponType() == 31)
        sniperHud->setMode(2);
    else if (Player::s_player->getWeapon()->getWeaponType() == 27)
        sniperHud->setMode(1);
    else
        sniperHud->setMode(0);
    if (wasVisible) {
        weaponSelector->setWeapon(Player::s_player->getWeapon());
        activeHud->show();
    }
}

void CHudManager::nearCar()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->nearCar();
}

void CHudManager::notNearCar()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->notNearCar();
}

bool CHudManager::isNearCar() const
{
    if (activeHud->isWalkingHud())
        return static_cast<const CWalkingHud *>(activeHud)->isNearCar();
    return false;
}

void CHudManager::nearCover(bool inCover)
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->nearCover(inCover);
}

void CHudManager::notNearCover()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->notNearCover();
}

bool CHudManager::isNearCover() const
{
    if (activeHud->isWalkingHud())
        return static_cast<const CWalkingHud *>(activeHud)->isNearCover();
    return false;
}

void CHudManager::nearSwappableWeapon(Item *item)
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->nearSwappableWeapon(item);
}

void CHudManager::notNearSwappableWeapon()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->notNearSwappableWeapon();
}

bool CHudManager::isNearSwappableWeapon() const
{
    if (activeHud->isWalkingHud())
        return static_cast<const CWalkingHud *>(activeHud)->isNearSwappableWeapon();
    return false;
}

void CHudManager::nearShop()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->nearShop();
}

void CHudManager::notNearShop()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->notNearShop();
}

bool CHudManager::isNearShop() const
{
    if (activeHud->isWalkingHud())
        return static_cast<const CWalkingHud *>(activeHud)->isNearShop();
    return false;
}

void CHudManager::nearItem()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->nearItem();
}

void CHudManager::notNearItem()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->notNearItem();
}

bool CHudManager::isNearItem() const
{
    if (activeHud->isWalkingHud())
        return static_cast<const CWalkingHud *>(activeHud)->isNearItem();
    return false;
}

void CHudManager::nearInteraction()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->nearInteraction();
}

void CHudManager::notNearInteraction()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->notNearInteraction();
}

bool CHudManager::isNearInteraction() const
{
    if (activeHud->isWalkingHud())
        return static_cast<const CWalkingHud *>(activeHud)->isNearInteraction();
    return false;
}

void CHudManager::setInteractionIcon(int icon)
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->setInteractionIcon(icon);
}

void CHudManager::showGetup()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->showGetup(true);
}

void CHudManager::hideGetup()
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->showGetup(false);
}

void CHudManager::showMinisave()
{
    walkingHud->showMinisave(true);
    drivingHud->showMinisave(true);
}

void CHudManager::hideMinisave()
{
    walkingHud->showMinisave(false);
    drivingHud->showMinisave(false);
}

void CHudManager::showSprint()
{
    if (!activeHud->isWalkingHud())
        return;
    if (Application::GetInstance()->device->timer->getTime() < sprintHiddenTime + 1000)
        return;
    static_cast<CWalkingHud *>(activeHud)->showSprint(true);
    sprintHiddenTime = 0;
}

void CHudManager::hideSprint(bool restartTimer)
{
    if (!activeHud->isWalkingHud())
        return;
    static_cast<CWalkingHud *>(activeHud)->showSprint(false);
    if (restartTimer)
        sprintHiddenTime = Application::GetInstance()->device->timer->getTime();
}

void CHudManager::show()
{
    activeHud->show();
    healthBar->flashRequested = false;
    armorBar->flashRequested = false;
    carBar->flashRequested = false;
    absorbtionBar->flashRequested = false;
    shown = true;
}

void CHudManager::show_XPERIA()
{
    if (!activeHud->isVisible()) {
        if (activeHud->isWalkingHud())
            activeHud->show();
        else if (activeHud->isFlyingHud())
            activeHud->show();
        else if (activeHud->isDrivingHud())
            activeHud->show();
    }
}

void CHudManager::blink_XPERIA(int component)
{
    switch (component) {
    case 0:
        stick->blink(false, false);
        break;
    case 1:
        slider_70->blink(false, false);
        wheel->blink(false, false);
        break;
    case 2:
        slider_68->blink(false, false);
        button_48->blink(false, false);
        button_50->blink(false, false);
        button_4c->blink(false, false);
        button_54->blink(false, false);
        break;
    case 3:
        attackButton->blink(false, false);
        break;
    case 4:
        enterVehicleButton->blink(false, false);
        break;
    case 5:
        enterShopButton->blink(false, false);
        break;
    case 6:
        weaponSelector->blink(false, false);
        break;
    case 7:
        coverButton->blink(false, false);
        break;
    case 8:
        getupButton->blink(false, false);
        break;
    case 10:
        sprintButton->blink(false, false);
        break;
    case 11:
        minisaveButton->blink(false, false);
        break;
    }
}

bool CHudManager::EnterVehileVisible()
{
    return enterVehicleButton->isVisible() || button_40->isVisible() || button_74->isVisible()
           || button_7c->isVisible();
}

bool CHudManager::AttackButtonVisible()
{
    return attackButton->isVisible() || button_44->isVisible() || button_78->isVisible() || button_80->isVisible()
           || scopeAttackButton->isVisible();
}

void CHudManager::hide()
{
    for (unsigned int index = 0; index < elements.size(); ++index)
        elements[index]->reset();
    activeHud->hide();
    shown = false;
}

bool CHudManager::isVisible() const { return activeHud->isVisible(); }

void CHudManager::lock() { locked = true; }

void CHudManager::unlock() { locked = false; }

bool CHudManager::isLocked() const { return locked; }

void CHudManager::regDrawableComponents()
{
    Application *app = Application::GetInstance();
    for (unsigned int index = 0; index < elements.size(); ++index)
        app->RegisterForDrawingOnHUD(elements[index]);
    app->RegisterForDrawingOnHUD(healthBar);
    app->RegisterForDrawingOnHUD(armorBar);
    app->RegisterForDrawingOnHUD(absorbtionBar);
    app->RegisterForDrawingOnHUD(carBar);
    app->RegisterForDrawingOnHUD(throwBar);
    app->RegisterForDrawingOnHUD(cashIcon);
    app->RegisterForDrawingOnHUD(wantedMeter);
    app->RegisterForDrawingOnHUD(spyGauge);
    app->RegisterForDrawingOnHUD(hitWarning);
}

void CHudManager::unregDrawableComponents()
{
    Application *app = Application::GetInstance();
    for (unsigned int index = 0; index < elements.size(); ++index)
        app->UnRegisterForDrawingOnHUD(elements[index]);
    app->UnRegisterForDrawingOnHUD(healthBar);
    app->UnRegisterForDrawingOnHUD(armorBar);
    app->UnRegisterForDrawingOnHUD(absorbtionBar);
    app->UnRegisterForDrawingOnHUD(carBar);
    app->UnRegisterForDrawingOnHUD(throwBar);
    app->UnRegisterForDrawingOnHUD(cashIcon);
    app->UnRegisterForDrawingOnHUD(wantedMeter);
    app->UnRegisterForDrawingOnHUD(spyGauge);
    app->UnRegisterForDrawingOnHUD(hitWarning);
}

void CHudManager::regUpdatableComponents()
{
    Application *app = Application::GetInstance();
    app->RegisterForUpdate(grenadeButton);
    app->RegisterForUpdate(nitroButton);
    app->RegisterForUpdate(nitroIndicatorButton);
    app->RegisterForUpdate(minimap);
    app->RegisterForUpdate(healthBar);
    app->RegisterForUpdate(armorBar);
    app->RegisterForUpdate(absorbtionBar);
    app->RegisterForUpdate(carBar);
    app->RegisterForUpdate(throwBar);
    app->RegisterForUpdate(cashIcon);
    app->RegisterForUpdate(wantedMeter);
    app->RegisterForUpdate(spyGauge);
    app->RegisterForUpdate(hitWarning);
    app->RegisterForUpdate(button_b4);
    app->RegisterForUpdate(weaponSelector);
    app->RegisterForUpdate(consumableSelector);
    app->RegisterForUpdate(scopeAttackButton);
    app->RegisterForUpdate(scopeBackground);
    app->RegisterForUpdate(radio);
    app->RegisterForUpdate(radioButton);
    app->RegisterForUpdate(sprintButton);
    app->RegisterForUpdate(button_a0);
    app->RegisterForUpdate(screen);
}

void CHudManager::unregUpdatableComponents()
{
    Application *app = Application::GetInstance();
    app->UnRegisterForUpdate(grenadeButton);
    app->UnRegisterForUpdate(nitroButton);
    app->UnRegisterForUpdate(nitroIndicatorButton);
    app->UnRegisterForUpdate(minimap);
    app->UnRegisterForUpdate(healthBar);
    app->UnRegisterForUpdate(armorBar);
    app->UnRegisterForUpdate(absorbtionBar);
    app->UnRegisterForUpdate(carBar);
    app->UnRegisterForUpdate(throwBar);
    app->UnRegisterForUpdate(cashIcon);
    app->UnRegisterForUpdate(wantedMeter);
    app->UnRegisterForUpdate(spyGauge);
    app->UnRegisterForUpdate(hitWarning);
    app->UnRegisterForUpdate(button_b4);
    app->UnRegisterForUpdate(scopeAttackButton);
    app->UnRegisterForUpdate(weaponSelector);
    app->UnRegisterForUpdate(consumableSelector);
    app->UnRegisterForUpdate(scopeBackground);
    app->UnRegisterForUpdate(radio);
    app->UnRegisterForUpdate(radioButton);
    app->UnRegisterForUpdate(screen);
}

void CHudManager::setHUDWeapon(Weapon *weapon) { weaponSelector->setWeapon(weapon); }

void CHudManager::setHUDConsumable(ConsumableType::Enum type) { consumableSelector->setConsumable(type); }

void CHudManager::lockWeaponSelector(bool locked) { weaponSelector->lock(locked); }

void CHudManager::replaceWeaponSelectorByDefault() { weaponSelector->replaceByDefault(); }

bool CHudManager::isMinimapVisible() { return minimap->isVisible(); }

bool CHudManager::isWeaponVisible() const { return weaponSelector->isVisible(); }

// Moves the touch regions while the Xperia keyboard is in use, routes the touches to the
// HUD elements, passes the first unused one to the default receiver, then keeps the
// driving buttons in step.
void CHudManager::update(double elapsed)
{
    if (isKeyEnabled && stick->touchRegion.top < i_HScreen) {
        snipingScope->keepsPosition = true;
        stick->touchRegion.top += i_HScreen;
        stick->touchRegion.bottom += i_HScreen;
        sprintButton->touchRegion.top += i_HScreen;
        sprintButton->touchRegion.bottom += i_HScreen;
        attackButton->touchRegion.top += i_HScreen;
        attackButton->touchRegion.bottom += i_HScreen;
        getupButton->touchRegion.top += i_HScreen;
        getupButton->touchRegion.bottom += i_HScreen;
        enterVehicleButton->touchRegion.top += i_HScreen;
        enterVehicleButton->touchRegion.bottom += i_HScreen;
        attackButton->touchRegion.top += i_HScreen;
        attackButton->touchRegion.bottom += i_HScreen;
        coverButton->touchRegion.top += i_HScreen;
        coverButton->touchRegion.bottom += i_HScreen;
        swapWeaponButton->touchRegion.top += i_HScreen;
        swapWeaponButton->touchRegion.bottom += i_HScreen;
        enterShopButton->touchRegion.top += i_HScreen;
        enterShopButton->touchRegion.bottom += i_HScreen;
        wheel->touchRegion.top += i_HScreen;
        wheel->touchRegion.bottom += i_HScreen;
        slider_68->touchRegion.top += i_HScreen;
        slider_68->touchRegion.bottom += i_HScreen;
        slider_6c->touchRegion.top += i_HScreen;
        slider_6c->touchRegion.bottom += i_HScreen;
        slider_70->touchRegion.top += i_HScreen;
        slider_70->touchRegion.bottom += i_HScreen;
        button_48->touchRegion.top += i_HScreen;
        button_48->touchRegion.bottom += i_HScreen;
        button_4c->touchRegion.top += i_HScreen;
        button_4c->touchRegion.bottom += i_HScreen;
        button_50->touchRegion.top += i_HScreen;
        button_50->touchRegion.bottom += i_HScreen;
        button_54->touchRegion.top += i_HScreen;
        button_54->touchRegion.bottom += i_HScreen;
        button_40->touchRegion.top += i_HScreen;
        button_40->touchRegion.bottom += i_HScreen;
        button_44->touchRegion.top += i_HScreen;
        button_44->touchRegion.bottom += i_HScreen;
        button_74->touchRegion.top += i_HScreen;
        button_74->touchRegion.bottom += i_HScreen;
        button_78->touchRegion.top += i_HScreen;
        button_78->touchRegion.bottom += i_HScreen;
        button_7c->touchRegion.top += i_HScreen;
        button_7c->touchRegion.bottom += i_HScreen;
        button_80->touchRegion.top += i_HScreen;
        button_80->touchRegion.bottom += i_HScreen;
        scopeAttackButton->touchRegion.top += i_HScreen;
        scopeAttackButton->touchRegion.bottom += i_HScreen;
        button_b4->touchRegion.top += i_HScreen;
        button_b4->touchRegion.bottom += i_HScreen;
    } else if (!isKeyEnabled && stick->touchRegion.top > i_HScreen) {
        snipingScope->keepsPosition = false;
        stick->touchRegion.top -= i_HScreen;
        stick->touchRegion.bottom -= i_HScreen;
        sprintButton->touchRegion.top -= i_HScreen;
        sprintButton->touchRegion.bottom -= i_HScreen;
        attackButton->touchRegion.top -= i_HScreen;
        attackButton->touchRegion.bottom -= i_HScreen;
        getupButton->touchRegion.top -= i_HScreen;
        getupButton->touchRegion.bottom -= i_HScreen;
        enterVehicleButton->touchRegion.top -= i_HScreen;
        enterVehicleButton->touchRegion.bottom -= i_HScreen;
        attackButton->touchRegion.top -= i_HScreen;
        attackButton->touchRegion.bottom -= i_HScreen;
        coverButton->touchRegion.top -= i_HScreen;
        coverButton->touchRegion.bottom -= i_HScreen;
        swapWeaponButton->touchRegion.top -= i_HScreen;
        swapWeaponButton->touchRegion.bottom -= i_HScreen;
        enterShopButton->touchRegion.top -= i_HScreen;
        enterShopButton->touchRegion.bottom -= i_HScreen;
        wheel->touchRegion.top -= i_HScreen;
        wheel->touchRegion.bottom -= i_HScreen;
        slider_68->touchRegion.top -= i_HScreen;
        slider_68->touchRegion.bottom -= i_HScreen;
        slider_6c->touchRegion.top -= i_HScreen;
        slider_6c->touchRegion.bottom -= i_HScreen;
        slider_70->touchRegion.top -= i_HScreen;
        slider_70->touchRegion.bottom -= i_HScreen;
        button_48->touchRegion.top -= i_HScreen;
        button_48->touchRegion.bottom -= i_HScreen;
        button_4c->touchRegion.top -= i_HScreen;
        button_4c->touchRegion.bottom -= i_HScreen;
        button_50->touchRegion.top -= i_HScreen;
        button_50->touchRegion.bottom -= i_HScreen;
        button_54->touchRegion.top -= i_HScreen;
        button_54->touchRegion.bottom -= i_HScreen;
        button_40->touchRegion.top -= i_HScreen;
        button_40->touchRegion.bottom -= i_HScreen;
        button_44->touchRegion.top -= i_HScreen;
        button_44->touchRegion.bottom -= i_HScreen;
        button_74->touchRegion.top -= i_HScreen;
        button_74->touchRegion.bottom -= i_HScreen;
        button_78->touchRegion.top -= i_HScreen;
        button_78->touchRegion.bottom -= i_HScreen;
        button_7c->touchRegion.top -= i_HScreen;
        button_7c->touchRegion.bottom -= i_HScreen;
        button_80->touchRegion.top -= i_HScreen;
        button_80->touchRegion.bottom -= i_HScreen;
        scopeAttackButton->touchRegion.top -= i_HScreen;
        scopeAttackButton->touchRegion.bottom -= i_HScreen;
        button_b4->touchRegion.top -= i_HScreen;
        button_b4->touchRegion.bottom -= i_HScreen;
    }

    const glf::SimpleButton &key = Application::GetInstance()->GetInputMgr()->GetKeyboard(0)->swapWeaponKey;
    if (key.WasPressed() && swapWeaponButton->isVisible())
        glf::App::GetInstance()->GetInputMgr()->GetGamepad(0)->RaiseTouchEvent(
            0, glf::TOUCH_PRESSED, 3, swapWeaponButton->touchRegion.left, swapWeaponButton->touchRegion.top, true);
    if (key.WasReleased() && swapWeaponButton->isVisible())
        glf::App::GetInstance()->GetInputMgr()->GetGamepad(0)->RaiseTouchEvent(
            0, glf::TOUCH_RELEASED, 3, swapWeaponButton->touchRegion.left, swapWeaponButton->touchRegion.top, true);

    if (!GS3DStuff::isInGame())
        return;

    HudElement::s_dt = static_cast<int>(elapsed);
    const Application *application = Application::GetInstance();
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    application->GetScreenScaleFactors(scaleX, scaleY);

    if (!locked) {
        TouchScreenBase *touchScreen = TouchScreenBase::s_touchScreenBase;
        long usedIds[64];
        long touchIds[64];
        unsigned int usedCount = 0;
        for (unsigned int index = 0; index < elements.size(); ++index) {
            HudElement *element = elements[index];
            Region region = element->getTouchRegion();
            region.left *= scaleX;
            region.top *= scaleY;
            region.right *= scaleX;
            region.bottom *= scaleY;
            const long touch = touchScreen->getTouchIDInitiatedInRegion(region);
            if (touch != -1) {
                if (element->isVisible()) {
                    element->blink(false, false);
                    element->processTouch(touch);
                    usedIds[usedCount++] = touch;
                }
            } else if (element->isUsed()) {
                element->blink(false, false);
                element->processTouchRelease();
            }
            element->setWasInRegionLastFrame(touchScreen->getTouchIDInRegion(region) != -1);
        }
        std::sort(usedIds, usedIds + usedCount);
        const unsigned int touchCount = touchScreen->getTouchIDList(touchIds, 64);
        if (defaultReceiver) {
            if (touchCount > usedCount) {
                for (unsigned int index = 0; index < touchCount; ++index) {
                    if (index >= usedCount || touchIds[index] != usedIds[index]) {
                        defaultReceiver->processTouch(touchIds[index]);
                        break;
                    }
                }
            } else if (defaultReceiver->isUsed()) {
                defaultReceiver->processTouchRelease();
            }
        }
    }

    if ((activeHud == drivingHud || activeHud == flyingHud || activeHud == jetpackHud) && activeHud->isVisible()) {
        const bool hadElement = (drivingHud->visibilityBits & 0x1000000) != 0;
        drivingHud->addElements(0x1000000);
        drivingHud->addElements(0x10);
        if (hadElement != ((drivingHud->visibilityBits & 0x1000000) != 0)) {
            drivingHud->hide();
            drivingHud->show();
        }
    }
}

bool CHudManager::isInWalkHud() const { return activeHud == walkingHud; }

bool CHudManager::isInDriveHud() const { return activeHud == drivingHud; }

bool CHudManager::isInFlyHud() const { return activeHud == flyingHud; }

bool CHudManager::isInSniperHud() const { return activeHud == sniperHud; }

bool CHudManager::isInCameraHud() const { return activeHud == cameraHud; }

bool CHudManager::isInJetpackHud() const { return activeHud == jetpackHud; }

void CHudManager::showSpyGauge(bool show)
{
    walkingHud->showSpyGauge(show);
    drivingHud->showSpyGauge(show);
}

void CHudManager::useDriveWellBGInSpyGauge() { spyGauge->useDriveWellBG(); }

void CHudManager::useDriveBadBGInSpyGauge() { spyGauge->useDriveBadBG(); }

void CHudManager::useSpyBGInSpyGauge() { spyGauge->useSpyBG(); }

void CHudManager::showCash(bool show)
{
    if (activeHud->isWalkingHud())
        static_cast<CWalkingHud *>(activeHud)->showCash(show);
    else if (activeHud)
        static_cast<CDrivingHud *>(activeHud)->showCash(show);
}

void CHudManager::toggleRadioCB(bool enabled)
{
    if (enabled)
        radioButton->setAnim(29);
    else
        radioButton->setAnim(28);
}

void CHudManager::blink(int component)
{
    switch (component) {
    case 0:
        stick->blink(true, false);
        break;
    case 1:
        slider_70->blink(true, false);
        wheel->blink(true, false);
        break;
    case 2:
        slider_68->blink(true, false);
        button_48->blink(true, false);
        button_50->blink(true, false);
        button_4c->blink(true, false);
        button_54->blink(true, false);
        break;
    case 3:
        attackButton->blink(true, false);
        break;
    case 4:
        enterVehicleButton->blink(true, true);
        break;
    case 5:
        enterShopButton->blink(true, true);
        break;
    case 6:
        weaponSelector->blink(true, false);
        break;
    case 7:
        coverButton->blink(true, false);
        break;
    case 8:
        getupButton->blink(true, false);
        break;
    case 9:
        grenadeButton->blink(true, false);
        break;
    case 10:
        sprintButton->blink(true, false);
        break;
    case 11:
        minisaveButton->blink(true, true);
        break;
    case 12:
        consumableSelector->blink(true, false);
        break;
    case 13:
        button_a0->blink(true, true);
        break;
    }
}

void CHudManager::toggleAttackButton(bool show)
{
    if (!show
        && (button_44->isUsed() || button_78->isUsed() || button_80->isUsed() || attackButton->isUsed()))
        Player::s_player->attackReleased();
    if (activeHud->isDrivingHud())
        drivingHud->toggleAttackButton(show);
    else if (activeHud->isFlyingHud())
        flyingHud->toggleAttackButton(show);
    else if (show)
        attackButton->show();
    else
        attackButton->hide();
}

void CHudManager::toggleCarButton(bool show)
{
    if (activeHud->isDrivingHud())
        drivingHud->toggleCarButton(show);
    else if (activeHud->isFlyingHud())
        flyingHud->toggleCarButton(show);
}

void CHudManager::toggleDrivingButtons(bool show)
{
    if (activeHud->isDrivingHud())
        drivingHud->toggleDrivingButtons(show);
    else if (activeHud->isFlyingHud())
        flyingHud->toggleDrivingButtons(show);
}

void CHudManager::enable()
{
    regDrawableComponents();
    regUpdatableComponents();
    if (minimap)
        minimap->cleanCarForMapTracking();
}

void CHudManager::disable()
{
    unregDrawableComponents();
    unregUpdatableComponents();
    minimap->followedObject = 0;
}

void CHudManager::activateScreen() { screen->active = true; }

void CHudManager::deactivateScreen() { screen->active = false; }

bool CHudManager::isScreenActive() const { return screen->active; }

void CHudManager::pokeHealthBar(bool flash)
{
    healthBar->poke();
    if (flash)
        healthBar->triggerFlash(250, 1000);
    armorBar->poke();
    absorbtionBar->poke();
}

void CHudManager::pokeAbsorbtionBar(bool flash)
{
    absorbtionBar->poke();
    if (flash)
        absorbtionBar->triggerFlash(250, 1000);
    armorBar->poke();
    healthBar->poke();
}

void CHudManager::pokeArmorBar(bool flash)
{
    armorBar->poke();
    if (flash)
        armorBar->triggerFlash(250, 1000);
    healthBar->poke();
    absorbtionBar->poke();
}

void CHudManager::pokeCarBar(bool flash)
{
    carBar->poke();
    if (flash)
        carBar->triggerFlash(250, 1000);
}

void CHudManager::pokeThrowBar(bool flash)
{
    throwBar->poke();
    if (flash)
        throwBar->triggerFlash(250, 1000);
    else
        throwBar->triggerFlash(0, 0);
}

float CHudManager::getThrowBarPercent() const { return throwBar->percent; }

void CHudManager::pokeWeaponSelector() { weaponSelector->poke(); }

void CHudManager::pokeCash() { cashIcon->poke(); }

void CHudManager::setCash(int amount)
{
    cashIcon->poke();
    if (amount)
        cash->setCash(amount);
}

void CHudManager::toggleSnipingScope(bool show)
{
    if (show)
        snipingScope->show();
    else
        snipingScope->hide();
}

bool CHudManager::isVehicleButtonActive() const { return enterVehicleButton->isVisible(); }

bool CHudManager::isCoverButtonActive() const { return coverButton->isVisible(); }

bool CHudManager::isGetupButtonActive() const { return getupButton->isVisible(); }

void CHudManager::setMinimap(Map *map) { minimap->setMap(map); }

void CHudManager::setMissionObjective(int text, int unknown)
{
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->setNewObjective(text, unknown);
}

void CHudManager::setBigMessage(int text, int unknown)
{
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->setMissionComplete(text, unknown);
}

void CHudManager::setBigMessage(const char *text, int unknown)
{
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->setBigMessage(text, unknown);
}

void CHudManager::setMessage(int text, int unknown)
{
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->setObjective(text, unknown);
}

void CHudManager::setMissionTitle(int text)
{
    if (MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->setMissionTitle(text);
}

void CHudManager::toggleGrenadeButton(bool show)
{
    if (show) {
        if (isVisible())
            grenadeButton->show();
        activeHud->addElements(0x8000000000ULL);
    } else {
        grenadeButton->hide();
        activeHud->removeElements(0x8000000000ULL);
    }
}

void CHudManager::toggleThrowBar(bool show)
{
    if (show) {
        if (isVisible())
            throwBar->show();
        activeHud->addElements(0x8000000000ULL);
    } else {
        throwBar->hide();
        activeHud->removeElements(0x8000000000ULL);
    }
}

void CHudManager::toggleWeaponSelector(bool show)
{
    if (show) {
        if (isVisible())
            weaponSelector->show();
        activeHud->addElements(0x100);
    } else {
        weaponSelector->hide();
        activeHud->removeElements(0x100);
    }
}

void CHudManager::toggleConsumableSelector(bool show)
{
    if (show) {
        if (isVisible())
            consumableSelector->show();
        activeHud->addElements(0x400000);
    } else {
        consumableSelector->hide();
        activeHud->removeElements(0x400000);
    }
}

// Unlike the other toggles, retail checks the visibility here without using the result.
void CHudManager::toggleNitroIndicatorButton(bool show)
{
    if (show) {
        isVisible();
        activeHud->addElements(0x20000000000ULL);
    } else {
        nitroIndicatorButton->hide();
        activeHud->removeElements(0x20000000000ULL);
    }
}

void CHudManager::toggleNitroButton(bool show)
{
    if (show) {
        if (isVisible())
            nitroButton->show();
        activeHud->addElements(0x20000000000ULL);
    } else {
        nitroButton->hide();
        activeHud->removeElements(0x20000000000ULL);
    }
}

void CHudManager::toggleVehicleBar(bool show)
{
    if (show)
        carBar->show();
    else
        carBar->hide();
}

void CHudManager::toggleHealthBar(bool show)
{
    if (show)
        healthBar->show();
    else
        healthBar->hide();
}
