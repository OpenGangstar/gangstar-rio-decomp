// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=12
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// SideMission::enableCheckpoints() has 864 bytes in place of 664.
// The retail unit was large enough to reach GCC's inline growth limit: only calls inside
// loops are inlined. The two parameters reproduce that in this smaller file.
#include "SideMission.h"

LevelObject *SideMission::addCheckpoint(int metatype, glitch::core::vector3d<float> origin, float minimum,
                                        float maximum, unsigned short zone, TriangleUID &triangle)
{
    glitch::core::vector3d<float> position =
        PhysicAttributes::GetRandomDestination(zone, triangle, origin, minimum, maximum, false);
    LevelObject *checkpoint = GameObjectManager::sGom.CreateGameObjectFromMetatype(metatype);
    checkpoint->SetPosition(position);
    GameObjectManager::sGom.enable(checkpoint);
    CHudManager::displayOnMinimap(checkpoint, true, true);
    GPSManager::getInstance()->setMissionDestination(position);
    MenuMgr::getInstance()->AddTrackingSpot(checkpoint);
    return checkpoint;
}

Checkpoint *SideMission::pickRandomCheckpoint(CheckpointVector &checkpoints)
{
    std::random_shuffle(checkpoints.begin(), checkpoints.end());
    Checkpoint *checkpoint = checkpoints[0];
    GameObjectManager::sGom.enable(checkpoint);
    CHudManager::displayOnMinimap(checkpoint, true, true);
    GPSManager::getInstance()->setMissionDestination(checkpoint->GetPosition());
    MenuMgr::getInstance()->AddTrackingSpot(checkpoint);
    return checkpoint;
}

Checkpoint *SideMission::enableCheckpoints(CheckpointVector &checkpoints, glitch::core::vector3d<float> position)
{
    int nearest = 0;
    const glitch::core::vector3d<float> first = checkpoints[0]->GetPosition();
    const glitch::core::vector3d<float> from = position;
    float nearest_distance = from.getDistanceFromSQ(first);
    GameObjectManager::sGom.enable(checkpoints[0]);
    CHudManager::displayOnMinimap(checkpoints[0], true, true);
    MenuMgr::getInstance()->AddTrackingSpot(checkpoints[0]);
    for (int i = 0; i < checkpoints.size(); ++i) {
        GameObjectManager::sGom.enable(checkpoints[i]);
        CHudManager::displayOnMinimap(checkpoints[i], true, true);
        MenuMgr::getInstance()->AddTrackingSpot(checkpoints[i]);
        float distance = (position - checkpoints[i]->GetPosition()).getLengthSQ();
        if (nearest_distance > distance) {
            nearest_distance = distance;
            nearest = i;
        }
    }
    return checkpoints[nearest];
}

void SideMission::getCheckpoints(int metatype, CheckpointVector &checkpoints)
{
    const int CHECKPOINT_TYPE = 11;

    for (LevelObject *object = GameObjectManager::sGom.GetFirst(2); object; object = object->getNext()) {
        if (object->getType() == CHECKPOINT_TYPE && object->GetMetatype() == metatype)
            checkpoints.push_back(static_cast<Checkpoint *>(object));
    }
}
