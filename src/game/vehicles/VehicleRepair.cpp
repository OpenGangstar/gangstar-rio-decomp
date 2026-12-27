// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::repair matches with the default inlining limits; Vehicle.cpp needs lower ones.

#include "Vehicle.h"

void Vehicle::repair(bool silent)
{
    unknown_6b8 = -5000;
    if (secondaryNode)
        GS3DStuff::SetAlpha(sceneNode.get(), "shadow", 255.0f);
    if (sceneNode.get())
        GS3DStuff::SetAlpha(sceneNode.get(), "car_texture", 255.0f);
    if (smokeNode)
        smokeNode->setVisible(false);
    if (fireNode)
        fireNode->setVisible(false);
    if (explosionTimeline) {
        enableSkinning(false);
        toggleInterior(false);
        if (sceneNode.get())
            sceneNode.get()->removeAnimator(explosionAnimator);
    }
    exploding = false;
    exploded = false;
    destroyed = false;
    setFireSwitch(false);
    if (silent) {
        health = 10;
        return;
    }
    health = getMaxHealth();
    if (morphingMesh) {
        morphingMesh->setFrontWeight(0.0f);
        morphingMesh->setBackWeight(0.0f);
        morphingMesh->setTopWeight(0.0f);
    }
    unknown_374 = 0;
    unknown_370 = 1000;
    if (unknown_56c) {
        boost::intrusive_ptr<glitch::video::CMaterial> material;
        if (unknown_568)
            material = unknown_568->getMaterial(0);
        else if (unknown_0dc)
            material = unknown_0dc->getMaterial(0);
        if (material.get())
            GS3DStuff::ChangeMaterialTexture(material, unknown_560);
        unknown_56c = false;
    }
    showWheels();
    for (int i = 0; i < doorCount; ++i)
        doors[i].state = DOOR_CLOSED;
    if (sceneNode.get())
        sceneNode.get()->resetTransform(true);
    if (skinMesh)
        skinMesh->resetTransform(true);
    ResetBodyPosition();
}
