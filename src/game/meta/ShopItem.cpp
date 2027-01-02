// FLAGS: -fno-strict-aliasing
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
    int metatype; // Name inferred.
    int unknown_3c;
    int nameId;
    int unknown_44;
    int unknown_48;
    int type; // Name inferred.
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

    virtual bool isBought(Player *) const { return bought; }
    virtual bool Buy(Player *, bool) { bought = true; return true; }
    virtual void ThrowOut(Player *) { bought = false; }
    virtual bool isLocked(Player *) const { return locked; }
    virtual void Lock(Player *) { locked = true; }
    virtual void Unlock(Player *) { locked = false; }
    virtual bool isEquipped(Player *) const { return equipped; }
    virtual void Equip(Player *) { equipped = true; }
    virtual void Unequip(Player *) { equipped = false; }
    virtual bool isNew(Player *) const { return isNewItem; }
    virtual void New(Player *) { isNewItem = true; }
    virtual void Old(Player *) { isNewItem = false; }
    virtual void Preview(Player *) {}
    virtual void ClearPreview(Player *) {}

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
    int iconId; // Name inferred.
    int trackingId; // Name inferred.
    int metatype; // Name inferred.
    int descriptionId;
    int previewScale; // Name inferred.
    bool hasLockedDescription;
    int lockedMetatype; // Name inferred.
    int lockedPreviewScale; // Name inferred.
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
      iconId(data->unknown_20),
      trackingId(data->unknown_50),
      metatype(data->metatype),
      descriptionId(data->descriptionId),
      previewScale(data->unknown_48),
      hasLockedDescription(data->hasLockedDescription),
      lockedMetatype(data->unknown_30),
      lockedPreviewScale(data->unknown_34),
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
