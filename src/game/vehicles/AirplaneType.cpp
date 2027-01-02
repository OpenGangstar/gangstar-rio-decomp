// FLAGS: -O3
// Airplane::sType stands apart from Airplane.cpp: with GameObjectType.h in the shared headers of the vehicles,
// Jetpack::UpdateSoundsAndParticles no longer matches.
#include "../world/GameObjectType.h"

class Airplane {
public:
    static GameObjectType::Enum sType;
};

GameObjectType::Enum Airplane::sType = GameObjectType::AIRPLANE;
