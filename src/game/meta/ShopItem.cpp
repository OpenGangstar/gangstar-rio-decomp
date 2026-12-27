// FLAGS: -fno-strict-aliasing
#define USED __attribute__((used))

class Player;

namespace Structs {
struct ShopItem {
    unsigned char unknown_00[20];
    int price;
    int unknown_18;
    int descriptionId;
    int unknown_20;
    bool hasLockedDescription;
    int unknown_28;
    int lockedDescriptionId;
    int unknown_30;
    int unknown_34;
    int unknown_38;
    int unknown_3c;
    int nameId;
    int unknown_44;
    int unknown_48;
    int unknown_4c;
    int unknown_50;
};
}

class GameAllocatorBase {};
template <class T> class GameAllocator : public GameAllocatorBase {
public:
    GameAllocator() {}
    ~GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other);
    ~basic_string();

private:
    T *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class StringManager {
public:
    const char *formatAmount(int amount, bool currency, bool separators) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

// Member and parameter names are inferred from the accessors.
class ShopItem {
public:
    ShopItem(Structs::ShopItem *data, int index);

    USED virtual bool isBought(Player *) const { return bought; }
    USED virtual bool Buy(Player *, bool) { bought = true; return true; }
    USED virtual void ThrowOut(Player *) { bought = false; }
    USED virtual bool isLocked(Player *) const { return locked; }
    USED virtual void Lock(Player *) { locked = true; }
    USED virtual void Unlock(Player *) { locked = false; }
    USED virtual bool isEquipped(Player *) const { return equipped; }
    USED virtual void Equip(Player *) { equipped = true; }
    USED virtual void Unequip(Player *) { equipped = false; }
    USED virtual bool isNew(Player *) const { return isNewItem; }
    USED virtual void New(Player *) { isNewItem = true; }
    USED virtual void Old(Player *) { isNewItem = false; }
    USED virtual void Preview(Player *) {}
    USED virtual void ClearPreview(Player *) {}

    GameString getCostString();
    int getDescription() const;

private:
    int nameId;
    int price;
    int index;
    bool bought;
    bool locked;
    bool equipped;
    bool isNewItem;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int descriptionId;
    int unknown_24;
    bool hasLockedDescription;
    int unknown_2c;
    int unknown_30;
    int lockedDescriptionId;
};

ShopItem::ShopItem(Structs::ShopItem *data, int index)
    : nameId(data->nameId),
      price(data->price),
      index(index),
      bought(false),
      locked(true),
      equipped(false),
      isNewItem(true),
      unknown_14(data->unknown_20),
      unknown_18(data->unknown_50),
      unknown_1c(data->unknown_38),
      descriptionId(data->descriptionId),
      unknown_24(data->unknown_48),
      hasLockedDescription(data->hasLockedDescription),
      unknown_2c(data->unknown_30),
      unknown_30(data->unknown_34),
      lockedDescriptionId(data->lockedDescriptionId)
{
    if (price <= 0) {
        isNewItem = false;
        locked = false;
        bought = true;
    }
}

GameString ShopItem::getCostString()
{
    return Application::s_application->stringManager->formatAmount(price, false, true);
}

int ShopItem::getDescription() const
{
    if (locked && hasLockedDescription)
        return lockedDescriptionId;
    return descriptionId;
}
