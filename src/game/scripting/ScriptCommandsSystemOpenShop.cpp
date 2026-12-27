// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// SystemOpenShop::setup(), which opens the menu that belongs to a shop marker.

#include "ScriptCommands.h"

// The original file also emitted this destructor. GCC then expands it here only in the two likely branches.
template GameString::~basic_string();

namespace ScriptCommands {

void SystemOpenShop::setup()
{
    LevelObject *object = script->findObject(unknown_08);
    const char *name = object->name.c_str();
    if (strstr(name, "CheckpointShopClothes_"))
        StateMachine::getInstance()->pushState<GSCustomShopMenu>()->setShop(true, object->name.c_str());
    else if (strstr(name, "Marker_SAFEHOUSE_WARDROBE"))
        StateMachine::getInstance()->pushState<GSCustomShopMenu>()->setShop(false, object->name.c_str());
    else if (strstr(name, "Marker_SAFEHOUSE_GUNRACK"))
        StateMachine::getInstance()->pushState<GSWeaponShopMenu>()->setShop(false, object->name.c_str());
    else if (strstr(name, "CheckpointShopWeapon_"))
        StateMachine::getInstance()->pushState<GSWeaponShopMenu>()->setShop(true, object->name.c_str());
    else if (strstr(name, "CheckpointShopCarRental_"))
        StateMachine::getInstance()->pushState<GSCarRentalMenu>()->setShop(true, object->name.c_str());
}

}
