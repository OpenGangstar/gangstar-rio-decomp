// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Unfinished parts of src/game/meta/CustomItem.cpp, which holds the declarations.
#include "../../src/game/meta/CustomItem.cpp"

// CustomItem::UnEquipSkinModule at 0x4bae64: 512 of 516 bytes; retail has the block of
// the third comparison (+0x160) behind the return, GCC in line.
void CustomItem::UnEquipSkinModule(Player *player)
{
    const ShopItemManager *const names = Application::s_application->shopItemManager;
    char name[64] = {0};
    if (module == names->head)
        sprintf(name, "#%s_%s-mesh-skin", names->head.c_str(), "shaved");
    if (module == names->torso)
        sprintf(name, "#%s_%s-mesh-skin", names->torso.c_str(), "whitewifebeater");
    if (module == names->legs)
        sprintf(name, "#%s_%s-mesh-skin", names->legs.c_str(), "blacktrackpants");
    player->setSkinModule(module.c_str(), name);
    updateEnvironment(player);
}
