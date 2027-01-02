// FLAGS: -O3
// Character::sType stands apart from Character.cpp: with one more member in the shared declaration of the class,
// Character::getClosestVehicleFrom no longer matches.
#include "../world/GameObjectType.h"

class Character {
public:
    static GameObjectType::Enum sType;
};

GameObjectType::Enum Character::sType = GameObjectType::COUNT;
