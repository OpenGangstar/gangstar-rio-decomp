// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
extern "C" {
int sprintf(char *buffer, const char *format, ...);
int memcmp(const void *left, const void *right, unsigned int size);
}

#define USED __attribute__((used))

void CustomFree(void *memory, int pool);

// Unnamed in the retail symbol table: returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class C> struct char_traits {
    static int compare(const C *left, const C *right, unsigned int count) { return memcmp(left, right, count); }
};

template <class T> inline const T &min(const T &a, const T &b) { return b < a ? b : a; }

// The parts of the libstdc++ copy-on-write string that are used here. The names
// with a leading underscore are fixed by retail symbols.
template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        C *characters() { return reinterpret_cast<C *>(this + 1); }
        C *_M_grab(const Allocator &allocator, const Allocator &other);

        void dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    Allocator().deallocate(reinterpret_cast<C *>(this), 0);
            }
        }
    };

public:
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->dispose(Allocator()); }

    const C *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }

    int compare(const basic_string &other) const
    {
        const unsigned int size = this->size();
        const unsigned int otherSize = other.size();
        const int result = Traits::compare(data, other.data, min(size, otherSize));
        return result ? result : int(size - otherSize);
    }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &left, const basic_string<C, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

template <class T, class Allocator>
class vector {
public:
    vector(const vector &other);
    ~vector()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

    T *begin() { return first; }
    T *end() { return last; }
    unsigned int size() const { return last - first; }
    T &back() { return *(last - 1); }

private:
    T *first;
    T *last;
    T *capacityEnd;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class CustomItem;
class Player;

namespace Structs {
struct ShopItem;
}

class AchievementManager {
public:
    static AchievementManager &getInstance()
    {
        static AchievementManager s_achievementManager;
        return s_achievementManager;
    }

    void recordClothes(int clothes, bool lost, int kind);
};

class ShopItemManager {
public:
    char unknown_00[0x54];
    // Skin modules. The names are inferred from the texts of UnEquipSkinModule.
    GameString head;
    GameString legs;
    GameString torso;
};

class Application {
public:
    static Application *s_application;

    char unknown_00000[0x17aec];
    ShopItemManager *shopItemManager;
};

class LevelObject {
public:
    void updateShaderTechnique(bool unknown);
};

class Character : public LevelObject {
public:
    void setSkinModule(const char *module, const char *skin);
};

struct EnvZone {
    char unknown_00[8];
    bool unknown_08;
};

struct EnvZoneState {
    char unknown_00[0xe4];
    EnvZone *zone;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();

    int unknown_00;
    EnvZoneState *state;
};

class PlayerCustoms {
public:
    void RevertPrevisualize(int bodyPart);
    void UnEquipCurrentCustomList();
    void Equip(CustomItem *item);
    void Previsualize(CustomItem *item);
};

class Player : public Character {
public:
    PlayerCustoms *getCustoms() const;
};

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual const Rtti *getRtti() const;
};

class GSCustomShopMenu : public StateBase {
public:
    static const Rtti sRtti;
    void SetBackUpCustomItem(CustomItem *item);
};

class StateMachine {
public:
    static StateMachine *getInstance();
    static bool s_isInShopMenu;

    StateBase *getCurrentState() { return states.size() ? states.back() : 0; }

private:
    char unknown_00[0x10];
    std::vector<StateBase *, GameAllocator<StateBase *> > states;
};

extern int g_nItemId;

class ShopItem {
public:
    ShopItem(Structs::ShopItem *data, int index);

    virtual bool isBought(Player *) const;
    virtual bool Buy(Player *, bool);
    virtual void ThrowOut(Player *);
    virtual bool isLocked(Player *) const;
    virtual void Lock(Player *);
    virtual void Unlock(Player *);
    virtual bool isEquipped(Player *) const;
    virtual void Equip(Player *);
    virtual void Unequip(Player *);
    virtual bool isNew(Player *) const;
    virtual void New(Player *);
    virtual void Old(Player *);
    virtual void Preview(Player *);
    virtual void ClearPreview(Player *);

protected:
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

class CustomItem : public ShopItem {
public:
    // The identifiers of the second kind of clothes follow those of the first.
    enum { FIRST_CLOTHES = 20480, CLOTHES_COUNT = 44 };
    enum BodyPart { BODY_HEAD, BODY_TORSO, BODY_LEGS, BODY_OTHER = 4 };

    CustomItem(Structs::ShopItem *data, int index);
    USED CustomItem(const CustomItem &other)
        : ShopItem(other), skin(other.skin), module(other.module), unknown_40(other.unknown_40),
          unknown_4c(other.unknown_4c)
    {
    }
    USED ~CustomItem() {}

    virtual bool Buy(Player *player, bool unknown);
    virtual void ThrowOut(Player *player);
    virtual void Equip(Player *player);
    virtual void Unequip(Player *player);
    USED virtual void Preview(Player *) {}
    USED virtual void ClearPreview() {}

    void EquipSkinModule(Player *player);
    void UnEquipSkinModule(Player *player);
    void EquipFromShop(Player *player);
    int GetBodyPart();

private:
    GameString skin;   // +0x38
    GameString module; // +0x3c
    std::vector<int, GameAllocator<int> > unknown_40;
    int unknown_4c;
    static const int FIRST_CUSTOM_STRID;
    static const int FIRST_CUSTOM_UPDATE1_STRID;
};

bool CustomItem::Buy(Player *, bool)
{
    int clothes = nameId - FIRST_CLOTHES;
    int kind = 0;
    if (nameId >= FIRST_CLOTHES + CLOTHES_COUNT) {
        clothes = nameId - FIRST_CLOTHES - CLOTHES_COUNT;
        kind = 1;
    }
    AchievementManager::getInstance().recordClothes(clothes, false, kind);
    bought = true;
    return true;
}

void CustomItem::ThrowOut(Player *)
{
    bought = false;
    if (nameId < FIRST_CLOTHES + CLOTHES_COUNT)
        AchievementManager::getInstance().recordClothes(nameId - FIRST_CLOTHES, true, 0);
    else
        AchievementManager::getInstance().recordClothes(nameId - FIRST_CLOTHES - CLOTHES_COUNT, true, 0);
}

static inline void updateEnvironment(Player *player)
{
    if (EnvZoneMgr::Get()->state && EnvZoneMgr::Get()->state->zone)
        player->updateShaderTechnique(EnvZoneMgr::Get()->state->zone->unknown_08);
}

void CustomItem::EquipSkinModule(Player *player)
{
    char name[64] = {0};
    sprintf(name, "#%s_%s-mesh-skin", module.c_str(), skin.c_str());
    player->setSkinModule(module.c_str(), name);
    updateEnvironment(player);
}

// The last two lines are the text of updateEnvironment: with a call of it, GCC orders the blocks in another way.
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
    if (EnvZoneMgr::Get()->state && EnvZoneMgr::Get()->state->zone)
        player->updateShaderTechnique(EnvZoneMgr::Get()->state->zone->unknown_08);
}

void CustomItem::Equip(Player *player)
{
    if (!StateMachine::s_isInShopMenu) {
        equipped = true;
        EquipSkinModule(player);
        return;
    }
    EquipFromShop(player);
}

void CustomItem::Unequip(Player *player)
{
    equipped = false;
    UnEquipSkinModule(player);
}

static inline GSCustomShopMenu *toCustomShopMenu(StateBase *state)
{
    if (state) {
        for (const Rtti *type = state->getRtti(); type; type = type->parent) {
            if (type == &GSCustomShopMenu::sRtti)
                return static_cast<GSCustomShopMenu *>(state);
        }
    }
    return 0;
}

void CustomItem::EquipFromShop(Player *player)
{
    PlayerCustoms *const customs = player->getCustoms();
    customs->RevertPrevisualize(GetBodyPart());
    customs->UnEquipCurrentCustomList();
    if (isBought(player)) {
        customs->Equip(this);
        toCustomShopMenu(StateMachine::getInstance()->getCurrentState())->SetBackUpCustomItem(this);
        g_nItemId = nameId;
    } else {
        customs->Previsualize(this);
    }
    Old(player);
}

int CustomItem::GetBodyPart()
{
    const ShopItemManager *const names = Application::s_application->shopItemManager;
    if (module == names->head)
        return BODY_HEAD;
    if (module == names->torso)
        return BODY_TORSO;
    if (module == names->legs)
        return BODY_LEGS;
    return BODY_OTHER;
}

const int CustomItem::FIRST_CUSTOM_STRID = 20480;
const int CustomItem::FIRST_CUSTOM_UPDATE1_STRID = 20524;
