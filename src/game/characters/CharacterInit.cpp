// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it Character::init() has 1104 bytes in place of 1108.
//
// The order of the assignments is the one that reproduces retail's stores.
#include "CharacterInternal.h"

void Character::init()
{
    destinationSet = false;
    unknown_af5 = false;
    unknown_af8 = 0;
    clearFollowPath();
    unknown_a54 = false;
    resetAnimationToMonitor();
    removeMainAnimation(0);
    stopAllParticles(true);
    resetCombatToken();
    combatTokenOwner = 0;
    unknown_625 = false;
    objectFlags &= ~16;
    unknown_628 = 0;
    stateFlags = 0;
    maxHealth = initialHealth;
    health = initialHealth;
    unknown_62c = 0;
    unknown_6fc = -1;
    unknown_908 = 0;
    fallHealth = 0;
    unknown_8dc = false;
    unknown_8dd = false;
    setAttacked(0, false);
    unknown_66c = true;
    unknown_77d = false;
    isFleeing = false;
    unknown_61c = false;
    aimingTimer = 0;
    attackTimer = 0;
    lastShotTime = 0;
    resetBurst();
    unknown_9b5 = false;
    unknown_9b6 = false;
    isMeleeFlinching = false;
    knockedOut = false;
    isMeleeing = false;
    unknown_66b = false;
    kicksLeft = 0;
    kickState = -1;
    flinchVariant = -1;
    unknown_5fc = -1;
    clearDrivingManeuver();
    unknown_6d0 = 2;
    aiSetDestination(0);
    unknown_778 = 0;
    unknown_6bc = 0.0f;
    isShutDown = false;
    unknown_6dd = false;
    unknown_6de = false;
    unknown_6a8 = false;
    unknown_6df = false;
    unknown_6e0 = -5000;
    unknown_6e4 = 1000;
    unknown_6e8 = false;
    unknown_6e9 = false;
    vehicleFlags = 0;
    aiController->setBehavior(defaultBehavior);
    aiController->reset();
    meleeRange = 0;
    enterVehicleInstantly = false;
    if (unknown_554 && coverFixture && !coverFixture->isSensor)
        coverFixture->body->cover->user = 0;
    unknown_554 = false;
    coverMovingLeft = false;
    unknown_559 = false;
    unknown_557 = true;
    coverCameraState = 4;
    coverEdge = -1;
    unknown_564 = 0.0f;
    coverFixture = 0;
    unknown_5b0 = false;
    unknown_621 = true;
    unknown_622 = true;
    unknown_901 = false;
    unknown_902 = false;
    unknown_903 = false;
    unknown_890 = 0;
    mainAnimation.reset();
    subAnimation.reset();
    if (!GameObjectManager::isCritter(this))
        AnimationManager::getInstance()->resetCombatAnimList(*this);
    setBusted(false);
    setClimbing(false);
    if (attachNode)
        attachNode->setPosition(Vector3(0.0f, 0.0f, 0.0f));
    setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    setAnimation(89, 1.0f, 125, onAnimationEnd, false);
    unknown_520 = true;
    unknown_521 = true;
    unknown_660 = 0.0f;
    unknown_664 = 0.0f;
    unknown_640 = 0.0f;
    climbState.unknown_04 = 0.0f;
    climbState.height = 0.0f;
    unknown_64c = 0.0f;
    unknown_6bc = 0.0f;
    unknown_650 = 1;
    unknown_654 = true;
    unknown_8f4 = true;
    unknown_8f6 = true;
    unknown_8f7 = true;
    unknown_8f8 = true;
    unknown_66b = true;
    unknown_8f5 = true;
    unknown_658 = 5000.0f;
    firstRandomAnimation = -1;
    randomAnimationCount = -1;
    unknown_600 = -1;
    unknown_65c = false;
    unknown_778 = 0;
    unknown_66a = false;
    climbKind = 0;
    isHurdling = false;
    unknown_a07 = false;
    unknown_a08 = false;
    isFallenDown = false;
    vehicleDoor = -1;
    assignedVehicleDoor = -1;
    guard.radius = initialGuardRadius;
    guard.currentRadius = maxGuardRadius;
    guard.nearDetectionRadius = initialNearDetectionRadius;
    guard.viewAngle = initialViewAngle;
}
