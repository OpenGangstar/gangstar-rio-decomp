// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::Release frees everything that a vehicle owns.

#define VEHICLE_CALLS_MENU_MANAGER
#define VEHICLE_INLINES_ANIMATOR_RELEASE
#define VEHICLE_CALLS_NODE_CONSTRUCT
#define VEHICLE_CALLS_NODE_RELEASE
#include "Vehicle.h"

void Vehicle::Release()
{
    _cleanupSounds(true);
    stopSiren();
    Player *const player = Player::s_player;
    if (vehicleFlags & 0x10000) {
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
        MenuMgr::getInstance()->objects.remove(this);
    }
    // One condition in place of the two nested ones gives the code other registers.
    if (Player::s_player) {
        if (this == Player::s_player->getVehicle()) {
            player->moveOutOfVehicle();
            player->setVehicle(0);
            player->unknown_770 = 0;
            player->setLastUsedVehicle(0);
        }
    }
    if (body) {
        DestroyWheels();
        DestroyBody(PhysicAttributes::s_world, body, true);
    }
    delete physics;
    physics = 0;
    if (metaType != 285)
        delete carSounds;
    carSounds = 0;
    delete soundParameters;
    soundParameters = 0;
    explosionAnimator = boost::intrusive_ptr<ISceneNodeAnimator>();
    SceneNodeManager *const nodes = SceneNodeManager::getInstance();
    if (crushedNode)
        nodes->drop(gCrushedPoolId, crushedNode);
    crushedNode = 0;
    if (secondaryNode) {
        if (!hasNodePool())
            World::sWorld.GetObjectRoot()->removeChild(secondaryNode);
        else if (sceneNode.get())
            sceneNode->addChild(secondaryNode);
        secondaryNode = 0;
    }
    unknown_284.clear();
    delete[] doors;
    doors = 0;
    delete[] seats;
    seats = 0;
    this->manager->disable(turretWeapon, false);
    LevelObject::Release();
    if (wheelCount > 0) {
        delete[] wheels;
        wheels = 0;
        wheelCount = 0;
    }
}
