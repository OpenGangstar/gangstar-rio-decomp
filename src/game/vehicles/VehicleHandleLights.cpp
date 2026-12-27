// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::HandleLights matches with the default inlining limits; Vehicle.cpp needs lower ones.

#include "Vehicle.h"

static inline bool isShown(const ISceneNode *node) { return (node->flags & 0x18) == 0x18; }

void Vehicle::HandleLights(float dt)
{
    LightNodeInfo *brake = &frontLights;
    LightNodeInfo *reverse = &sirenLights;
    LightNodeInfo *head = &rearLights;
    const bool night = DayTime::Get().getHour() > 17 || DayTime::Get().getHour() <= 4;
    const bool driven = seatCount > 0 && seats[0].occupant;
    if (morphingMesh && night && driven)
        head->UpdateVisible(static_cast<int>(dt * 1000.0f), morphingMesh->getFrontWeight());
    else
        head->SetVisible(false, false);

    if ((vehicleFlags & 2) && brake->HasDummies() && (!morphingMesh || morphingMesh->getBackWeight() < 0.35)) {
        if (driveDirection == 3) {
            brake->SetVisible(false);
            reverse->SetVisible(true);
            reverse->StartAnim(false);
        } else if (driveDirection == 1) {
            brake->SetVisible(true);
            reverse->SetVisible(false);
            brake->StartAnim(false);
        }
    }
    if (!(vehicleFlags & 2) && brake->HasDummies()) {
        brake->ResetAnim();
        reverse->ResetAnim();
        brake->SetVisible(false);
        reverse->SetVisible(false);
    }

    if (beaconNode && (vehicleFlags & 0x08000000) && !isShown(beaconNode)) {
        beaconNode->setVisible(true);
        if (beaconNode->getAnimators().size() > 0) {
            glitch::scene::ITimelineController *timeline = beaconNode->getAnimators().front()->getTimelineController().get();
            if (timeline) {
                timeline->setLoop(true);
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(1.0f);
            }
        }
    }
    if (beaconNode && !(vehicleFlags & 0x08000000)) {
        beaconNode->setVisible(false);
        if (beaconNode->getAnimators().size() > 0) {
            glitch::scene::ITimelineController *timeline = beaconNode->getAnimators().front()->getTimelineController().get();
            if (timeline) {
                timeline->setLoop(false);
                timeline->setCurrentTime(timeline->startTime);
                timeline->setSpeed(0.0f);
            }
        }
    }
}
