// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

extern "C" unsigned int strlen(const char *text);

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);
int Strcpy_s(char *destination, unsigned int size, const char *source);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

// Short texts live in the object; a length byte of -1 marks one on the heap.
class String {
public:
    String(const char *text)
    {
        local.length = 1;
        local.text[0] = 0;
        const int length = strlen(text);
        resize(length);
        Strcpy_s(data(), length + 1, text);
        hash = -1;
        unknown_13 = false;
    }
    ~String()
    {
        if (isOnHeap())
            free_internal(heap.text, heap.capacity);
    }
    void resize(int length);

private:
    bool isOnHeap() const { return local.length == -1; }
    char *data() { return isOnHeap() ? heap.text : local.text; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    };
    int hash : 24;
    unsigned int unknown_13 : 1;
};

class StringI : public String {
public:
    StringI(const char *text) : String(text) {}
};

class RefCounted {
public:
    void addRef() const;
};

class ASObject : public RefCounted {
public:
    ASObject(Player *player);
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[56];
};

class ASArray : public ASObject {
public:
    ASArray(Player *player);
    void push(const ASValue &value);
    void pop(ASValue *result);
    int size() const { return count; }

private:
    unsigned char unknown_3c[24];
    int count;
    unsigned char unknown_58[8];
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue() : type(UNDEFINED), flags(0) {}
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ASValue(double number) : type(NUMBER), flags(0) { __builtin_memcpy(value.number, &number, sizeof number); }
    ASValue(int number) : type(NUMBER), flags(0) { setDouble(number); }
    ASValue(ASObject *object) : type(OBJECT), flags(0)
    {
        value.object = object;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void setDouble(double number) { __builtin_memcpy(value.number, &number, sizeof number); }
    void dropRefs();

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

}

// The same loop as EraseArray, which retail expands for the list of bonuses.
static inline void eraseArray(gameswf::ASArray *array)
{
    while (array->size() > 0) {
        gameswf::ASValue *value = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASValue;
        array->pop(value);
        value->~ASValue();
        gameswf::free_internal(value, 0);
    }
}

void EraseArray(gameswf::ASArray *array);

template <typename T>
class GameAllocator {
};

namespace std {

template <typename T, typename Allocator>
class vector {
public:
    class iterator {
    public:
        explicit iterator(T *const &current) : current(current) {}
        T &operator*() const { return *current; }
        T *operator->() const { return current; }
        iterator &operator++()
        {
            ++current;
            return *this;
        }
        bool operator!=(const iterator &other) const { return base() != other.base(); }
        T *const &base() const { return current; }

    private:
        T *current;
    };

    iterator begin() const { return iterator(first); }
    iterator end() const { return iterator(last); }

private:
    T *first;
    T *last;
    T *endOfStorage;
};

}

class StringManager {
public:
    const char *getString(int id) const;
    const char *formatAmount(int amount, bool showSign, bool showCurrency) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *stringManager;
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int level;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int GetLevelThatUnlockWeaponItem(int name) const;
    int GetLevelThatUnlockCustomItem(int name) const;
    int GetLevelThatUnlockCarRentalItem(int name) const;
};

class WeaponManager {
public:
    static WeaponManager &getInstance()
    {
        static WeaponManager s_weaponManager;
        return s_weaponManager;
    }
    int getWeaponTypeFromMetatype(int metatype);

private:
    WeaponManager();
    ~WeaponManager();

    unsigned char unknown_00[4];
};

// The members' names are partly inferred.
class ShopItem {
public:
    virtual bool isBought(Player *player) const;
    virtual bool Buy(Player *player, bool unknown);
    virtual void ThrowOut(Player *player);
    virtual bool isLocked(Player *player) const;
    virtual void Lock(Player *player);
    virtual void Unlock(Player *player);
    virtual bool isEquipped(Player *player) const;
    virtual void Equip(Player *player);
    virtual void Unequip(Player *player);
    virtual bool isNew(Player *player) const;
    virtual void New(Player *player);
    virtual void Old(Player *player);
    virtual void Preview(Player *player);
    virtual void ClearPreview(Player *player);
    int getDescription() const;

    int nameId;
    int price;
    int index;
    bool bought;
    bool locked;
    bool equipped;
    bool isNewItem;
    int iconId;
    int unknown_18;
    int unknown_1c;
    int descriptionId;
    int unknown_24;
    bool isBonusItem;
    int unknown_2c;
    int unknown_30;
    int lockedDescriptionId;
};

class WeaponItem : public ShopItem {
public:
    enum { NO_WEAPON = -1 };

    virtual bool isFull(Player *player) const;

    unsigned char unknown_38[16];
    int metatype;
};

class CarRentalItem : public ShopItem {
};

class CustomItem : public ShopItem {
public:
    typedef std::vector<int, GameAllocator<int> > Bonuses;

    unsigned char unknown_38[8];
    Bonuses bonuses;
};

typedef std::vector<WeaponItem *, GameAllocator<WeaponItem *> > WeaponItems;
typedef std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > CarRentalItems;
typedef std::vector<CustomItem *, GameAllocator<CustomItem *> > CustomItems;

// Inferred helper. The attribute keeps its own copy, which delays inlining as in retail: the
// address of the list stays in a register next to the item's.
// Stand-in for callers elsewhere in the retail file: without used FillArray does not match.
__attribute__((used)) static void fillBonuses(gameswf::ASArray *array, const CustomItem::Bonuses &bonuses)
{
    eraseArray(array);
    for (CustomItem::Bonuses::iterator bonus = bonuses.begin(); bonus != bonuses.end(); ++bonus)
        array->push(*bonus);
}

// Lists the clothes of a shop for the menu.
void FillArray(gameswf::ASArray *array, const CustomItems &items)
{
    Player *player = Player::s_player;
    EraseArray(array);
    for (CustomItems::iterator item = items.begin(); item != items.end(); ++item) {
        gameswf::ASObject *object = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
        gameswf::ASValue value(object);
        const StringManager *strings = Application::s_application->stringManager;
        object->setMember("ID", (*item)->index);
        object->setMember("Name", strings->getString((*item)->nameId));
        object->setMember("Price", strings->formatAmount((*item)->price, false, true));
        object->setMember("CostNumber", (*item)->price);
        object->setMember("isLocked", (*item)->isLocked(player));
        object->setMember("CostString", strings->formatAmount((*item)->price, false, true));
        object->setMember("isEquipped", (*item)->isEquipped(player));
        if (player->level < 0)
            object->setMember("isNew", false);
        else
            object->setMember("isNew", (*item)->isNew(player));
        object->setMember("isBought", (*item)->isBought(player));
        object->setMember("IconID", (*item)->iconId);
        gameswf::ASArray *bonuses = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(0);
        fillBonuses(bonuses, (*item)->bonuses);
        object->setMember("Bonus", bonuses);
        object->setMember("Tip", strings->getString((*item)->getDescription()));
        object->setMember("Respect", StoryManager::getInstance()->GetLevelThatUnlockCustomItem((*item)->nameId) + 1);
        object->setMember("IsBonusItem", (*item)->isBonusItem);
        array->push(value);
    }
}

// Lists the vehicles of a shop for the menu.
void FillArray(gameswf::ASArray *array, const CarRentalItems &items)
{
    Player *player = Player::s_player;
    EraseArray(array);
    for (CarRentalItems::iterator item = items.begin(); item != items.end(); ++item) {
        gameswf::ASObject *object = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
        gameswf::ASValue value(object);
        const StringManager *strings = Application::s_application->stringManager;
        object->setMember("ID", (*item)->index);
        object->setMember("Name", strings->getString((*item)->nameId));
        object->setMember("CostString", strings->formatAmount((*item)->price, false, true));
        object->setMember("CostNumber", (*item)->price);
        object->setMember("isLocked", (*item)->isLocked(player));
        object->setMember("isEquipped", (*item)->isEquipped(player));
        if (player->level < 0)
            object->setMember("isNew", false);
        else
            object->setMember("isNew", (*item)->isNew(player));
        object->setMember("isBought", (*item)->isBought(player));
        object->setMember("IconID", (*item)->iconId);
        object->setMember("Tip", strings->getString((*item)->getDescription()));
        object->setMember("Respect",
                          StoryManager::getInstance()->GetLevelThatUnlockCarRentalItem((*item)->nameId) + 1);
        object->setMember("IsBonusItem", (*item)->isBonusItem);
        array->push(value);
    }
}

// Lists the weapons of a shop for the menu. Unlike the other lists, the caller empties the array.
void FillArray(gameswf::ASArray *array, WeaponItems &items)
{
    Player *player = Player::s_player;
    for (WeaponItems::iterator item = items.begin(); item != items.end(); ++item) {
        gameswf::ASObject *object = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
        gameswf::ASValue value(object);
        const StringManager *strings = Application::s_application->stringManager;
        object->setMember("ID", (*item)->index);
        object->setMember("Name", strings->getString((*item)->nameId));
        object->setMember("IsBonusItem", (*item)->isBonusItem);
        object->setMember("isLocked", (*item)->isLocked(player));
        object->setMember("Respect", StoryManager::getInstance()->GetLevelThatUnlockWeaponItem((*item)->nameId) + 1);
        object->setMember("CostNumber", (*item)->price);
        object->setMember("CostString", strings->formatAmount((*item)->price, false, true));
        object->setMember("IconID", (*item)->iconId);
        object->setMember("Tip", strings->getString((*item)->getDescription()));
        if (Player::s_player->level < 0)
            object->setMember("isNew", false);
        else
            object->setMember("isNew", (*item)->isNew(player));
        bool isBought = (*item)->isBought(player);
        // A weapon that is only ammunition counts as bought when no more of it fits.
        if (WeaponManager::getInstance().getWeaponTypeFromMetatype((*item)->metatype) == WeaponItem::NO_WEAPON)
            isBought = (*item)->isFull(player);
        object->setMember("isBought", isBought);
        array->push(value);
    }
}
