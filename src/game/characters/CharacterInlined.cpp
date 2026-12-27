// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Character functions in which the retail compiler inlined functions that it
// calls out of line in Character.cpp. The retail build compiled them together
// and reached its limit for inlining part of the way through.
#include "CharacterInternal.h"

namespace glitch {

inline void intrusive_ptr_release(const IReferenceCounted *object)
{
    if (__sync_sub_and_fetch(&object->value, 1) == 0) {
        object->onLastRelease();
        delete object;
    }
}

}

inline ScriptManager *ScriptManager::getInstance()
{
    static ScriptManager s_scriptManager;
    return &s_scriptManager;
}

inline WeaponManager *WeaponManager::getInstance()
{
    static WeaponManager s_weaponManager;
    return &s_weaponManager;
}

namespace std {

// Out of line in retail.
template <>
basic_string<char, char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >::~basic_string();

template <typename T, typename Allocator>
inline size_t vector<T, Allocator>::size() const
{
    return finish - start;
}

}

void Character::Release()
{
    if (sceneNode.get())
        sceneNode.get()->addChild(shadowNode);
    delete aiController;
    aiController = 0;
    LevelObject::Release();
}

void Character::updateCoverMovementDirection(float direction)
{
    if (unknown_557) {
        unknown_580 = coverNormal;
        const Vector3 &target = CameraManager::getInstance()->getCamera()->getTarget();
        const Vector3 &position = CameraManager::getInstance()->getCamera()->getPosition();
        const Vector3 lookAt = target;
        unknown_598 = lookAt - position;
        unknown_598.normalize();
        unknown_557 = false;
    }
    const glitch::core::quaternion rotation(direction - 3.14159265f, Vector3(0.0f, 0.0f, 1.0f));
    const Vector3 right(-unknown_580.Y, unknown_580.X, 0.0f);
    coverFacingLeft = (rotation * unknown_598).dotProduct(right) > 0.0f;
}

void Character::lowerWeapon(bool stopAiming)
{
    if (AnimationManager::isFullAnimation(mainAnimation.clip.id) && !isCurrentSubAnimation(144) && !hasState(STATE_IDLE) && !isDead()
        && !unknown_778 && !isFallenDown && !unknown_77d && !unknown_77e && !(unknown_8fa && busted) && !unknown_af2 && !unknown_554
        && !hasState(STATE_ENTERING_VEHICLE) && !hasState(STATE_EXITING_VEHICLE) && !isCurrentMainAnimation(109)) {
        if (isInAVehicle() && !isInTurret()) {
            if (vehicleDoor == 0)
                setAnimation(177, 1.0f, 125, onAnimationEnd, false);
            else
                setAnimation(199, 1.0f, 125, onAnimationEnd, false);
        } else if (isInDeepWater()) {
            setAnimation(161, 1.0f, 125, onAnimationEnd, false);
        } else {
            setAnimation(79, 1.0f, 125, onAnimationEnd, false);
            if (!AnimationManager::isFullAnimation(79))
                setAnimation(89, 1.0f, 125, onAnimationEnd, false);
        }
    } else if (!isCurrentSubAnimation(144)) {
        removeSubAnimation(125);
    }
    updateSubAnimation();
    resetBurst();
    unknown_6ea = false;
    unknown_6eb = false;
    if (stopAiming)
        aimingTimer = 0;
    if (getWeapon())
        getWeapon()->stopShootSound(GetPosition(), this);
    SoundManager::getInstance()->stop(emitter, 0.0f);
}

void Character::detachProp()
{
    if (prop) {
        boost::intrusive_ptr<glitch::scene::ISceneNode> node = getSceneNode()->getSceneNodeFromUID(prop->nodeUid);
        prop->node->addChild(node);
        prop = 0;
    }
}

void Character::endEnterVehicle(Vehicle *vehicle, int entered)
{
    if (!vehicle)
        return;
   
    if (shield > 0) {
        // The conditions of isShieldVehicle, repeated here in retail.
        if (!(GameObjectManager::sGom.groups[vehicle->metatype].kind == 5 || vehicle->metatype == 5
                || GameObjectManager::isJetpack(vehicle->metatype) || vehicle->metatype == 408)) {
            stopShieldParticles();
        } else if (shield > 0) {
            shieldParticles.system->setPosition(Vector3(0.0f, -20.0f, -80.0f));
            secondShieldParticles.system->setPosition(Vector3(0.0f, -20.0f, -80.0f));
        }
    }
    setVehicle(vehicle);
    setInSeat();
    this->vehicle->mobilize();
    if (!ScriptManager::getInstance()->isInCinematic() && ScriptManager::s_fadeIntensity <= 0) {
        Vehicle *playerVehicle = Player::s_player->getVehicle();
        if (playerVehicle && MenuMgr::getInstance()->textLayout)
            MenuMgr::getInstance()->textLayout->setCarName(playerVehicle->carName);
    }
}

void Character::triggerEnterVehicle(bool thrown, Vehicle *target, bool)
{
    if (!target) {
        if (!unknown_770) {
            getIdString();
            return;
        }
        target = unknown_770;
        unknown_770 = 0;
    }
    aiSetVehicle(target);
    vehicleFlags |= 2;
    target->notifyOccupantsOfHijacking(this);
    if (thrown && target->unknown_7d8)
        stateFlags |= STATE_THROWN_OUT;
}

void Character::debugWeaponDraw()
{
    for (int i = 0; i < debugWeaponStarts.size(); ++i)
        GS3DStuff::draw3DLineBuffered(debugWeaponStarts[i], debugWeaponEnds[i], debugWeaponColors[i]);
}

bool Character::hasGun() const
{
    return !WeaponManager::getInstance()->getWeaponInList(lastUsedWeapon, *weaponInfos)->isMelee();
}
