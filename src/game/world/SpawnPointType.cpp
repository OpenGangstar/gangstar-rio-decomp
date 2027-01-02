// FLAGS: -O3
// SpawnPoint::sType stands apart from SpawnPoint.cpp: with one more member in the shared declaration of the class,
// SpawnMgr::GetClosestSpawnPoint no longer matches.
#include "GameObjectType.h"

class SpawnPoint {
public:
    static GameObjectType::Enum sType;
};

GameObjectType::Enum SpawnPoint::sType = GameObjectType::SPAWN_POINT;
