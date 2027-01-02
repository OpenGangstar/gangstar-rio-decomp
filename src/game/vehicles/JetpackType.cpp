// FLAGS: -O3
// Jetpack::sType stands apart from Jetpack.cpp: with GameObjectType.h in the shared headers of the vehicles,
// Jetpack::UpdateSoundsAndParticles no longer matches.
#include "../world/GameObjectType.h"

class Jetpack {
public:
    static GameObjectType::Enum sType;
};

GameObjectType::Enum Jetpack::sType = GameObjectType::JETPACK;
