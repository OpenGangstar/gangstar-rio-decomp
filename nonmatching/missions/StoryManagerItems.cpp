// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=60
// The part of StoryManager where retail kept the growth of a vector in line.
#include "../../src/game/missions/StoryManager.h"

namespace __gnu_cxx {
template <> int operator-(const StoryManager::IntList::iterator &left, const StoryManager::IntList::iterator &right);
}

namespace std {
template <class T, class Allocator>
void vector<T, Allocator>::_M_insert_aux(iterator position, const T &value)
{
    if (last != capacityEnd) {
        Allocator().construct(last, *(last - 1));
        ++last;
        T copied = value;
        for (T *item = last - 2; item != position.base(); --item)
            *item = *(item - 1);
        *position = copied;
        return;
    }
    const unsigned int length = _M_check_len(1, "vector::_M_insert_aux");
    const unsigned int before = position - begin();
    T *newFirst = allocate(length);
    T *newLast;
    Allocator().construct(newFirst + before, value);
    newLast = copy(first, position.base(), newFirst);
    ++newLast;
    newLast = copy(position.base(), last, newLast);
    destroy(first, last);
    if (first)
        Allocator().deallocate(first, 0);
    first = newFirst;
    last = newLast;
    capacityEnd = newFirst + length;
}

template <class T, class Allocator>
void vector<T, Allocator>::push_back(const T &value)
{
    if (last != capacityEnd) {
        Allocator().construct(last, value);
        ++last;
    } else {
        _M_insert_aux(end(), value);
    }
}
}

// StoryManager::GetShopItemUnlockedWithLevel at 0x463208: the size and the instructions
// agree, but GCC moves the first loop and the second insertion to other places.
// The names of the items that a level unlocks. Weapons that belong to another item
// are left out when onlyMain is set.
StoryManager::IntList StoryManager::GetShopItemUnlockedWithLevel(int level, bool onlyMain)
{
    ShopItemManager *manager = Application::GetInstance()->getShopItemManager();
    IntList names;
    if (level >= 0 && level < weaponItems.size()) {
        for (IntList::iterator name = weaponItems[level].begin(); name != weaponItems[level].end(); ++name) {
            const int weapon = *name;
            if (!onlyMain || !manager->getWeaponItemByName(weapon) || manager->getWeaponItemByName(weapon)->unknown_38 == -1) {
                const int id = manager->getShopItemByName(*name)->nameId;
                names.push_back(id);
            }
        }
    }
    if (level < customItems.size()) {
        for (IntList::iterator name = customItems[level].begin(); name != customItems[level].end(); ++name)
            {
                const int id = manager->getShopItemByName(*name)->nameId;
                names.push_back(id);
            }
    }
    if (level >= 0 && level < carRentalItems.size()) {
        for (IntList::iterator name = carRentalItems[level].begin(); name != carRentalItems[level].end(); ++name)
            {
                const int id = manager->getShopItemByName(*name)->nameId;
                names.push_back(id);
            }
    }
    return names;
}
