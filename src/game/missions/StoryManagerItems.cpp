// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=380 --param inline-unit-growth=0
// The part of StoryManager where retail kept the growth of a vector in line. The two limits are fitted:
// they stop GCC after the push_back calls of the last two loops.
#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

struct ShopItem {
    char unknown_00[0x14];
    unsigned int nameId; // +0x14
};

struct WeaponItem {
    char unknown_00[0x38];
    int unknown_38;
};

class ShopItemManager {
public:
    ShopItem *getShopItemByName(int name);
    WeaponItem *getWeaponItemByName(int name);
    bool isMainItem(int name)
    {
        return !getWeaponItemByName(name) || getWeaponItemByName(name)->unknown_38 == -1;
    }
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    ShopItemManager *getShopItemManager() const { return shopItemManager; }

private:
    static Application *s_application;

    char unknown_00000[0x17aec];
    ShopItemManager *shopItemManager; // +0x17aec
};

class StoryManager {
public:
    typedef std::vector<int> IntList;
    typedef std::vector<IntList> IntListByLevel;

    IntList GetShopItemUnlockedWithLevel(int level, bool onlyMain);

private:
    char unknown_00[0x3c];
    IntListByLevel customItems;    // +0x3c
    IntListByLevel weaponItems;    // +0x48
    IntListByLevel carRentalItems; // +0x54
};

// Both have other callers in the game, so retail calls them here.
template size_t std::vector<int>::_M_check_len(size_t, const char *) const;
template StoryManager::IntList::iterator::difference_type
__gnu_cxx::operator-(const StoryManager::IntList::iterator &, const StoryManager::IntList::iterator &);

// The names of the items that a level unlocks. Weapons that belong to another item
// are left out when onlyMain is set.
StoryManager::IntList StoryManager::GetShopItemUnlockedWithLevel(int level, bool onlyMain)
{
    ShopItemManager *manager = Application::GetInstance()->getShopItemManager();
    IntList names;
    if (level >= 0 && level < weaponItems.size()) {
        for (IntList::iterator name = weaponItems[level].begin(); name != weaponItems[level].end(); ++name) {
            if (!onlyMain || manager->isMainItem(*name))
                names.push_back(manager->getShopItemByName(*name)->nameId);
        }
    }
    if (level >= 0 && level < customItems.size()) {
        for (IntList::iterator name = customItems[level].begin(); name != customItems[level].end(); ++name)
            names.push_back(manager->getShopItemByName(*name)->nameId);
    }
    if (level >= 0 && level < carRentalItems.size()) {
        for (IntList::iterator name = carRentalItems[level].begin(); name != carRentalItems[level].end(); ++name)
            names.push_back(manager->getShopItemByName(*name)->nameId);
    }
    return names;
}
