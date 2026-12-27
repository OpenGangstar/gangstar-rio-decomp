// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=60
// 20 of 883 words: retail swaps two registers in the third "selected" assignment, and the stack slots of the
// result array and of the "Ammo" text.
// Tried: growth limits from 30 to 150, one combined test for "selected", other orders of the locals, a double for the
// ammunition, toArray(), other forms of assign(), explicit instances of nine string members, and other forms of the
// category flags, of the "selected" test, of the loop and of the last push.
// Sections (offset: state):
//   +000-+b70  arguments, loop over the weapons, members  same shape; only the slots sp+32 and sp+36 are exchanged
//   +b74-+bc0  third "selected" assignment (cold)         same shape; the _Rep pointer is in ip in retail, r3 in ours
//   +bc4-+dcc  other cold blocks and literals             exact, except for the same two slots
// Causes: the result array and the "Ammo" text have the same spill frequency (219) in ours, so the lower register
// number gets the higher slot; in retail the array has the lower frequency or "Ammo" the higher one. In the third
// assignment retail allocates the _Rep pointer after the address and the count.
// No effect either: six forms of toObject(), 18 forms of the "selected" test (nested, negated, switch, helpers), and
// 11 forms of the category and ammunition flags.
extern "C" {
unsigned int strlen(const char *text);
void *memcpy(void *destination, const void *source, unsigned int size);
void *memmove(void *destination, const void *source, unsigned int size);
}

int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.
void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

void __throw_length_error(const char *caller) __attribute__((noreturn)); // Unnamed in retail.

template <typename Char>
struct char_traits {
    static unsigned int length(const Char *text) { return strlen(text); }
    static void copy(Char *to, const Char *from, unsigned int count) { memcpy(to, from, count); }
    static void move(Char *to, const Char *from, unsigned int count) { memmove(to, from, count); }
};

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        bool _M_is_shared() const { return references > 0; }
        Char *_M_refdata() { return reinterpret_cast<Char *>(this + 1); }

        void _M_set_length_and_sharable(unsigned int size)
        {
            references = 0;
            length = size;
            _M_refdata()[size] = Char();
        }

        void _M_dispose()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        unsigned int length;
        unsigned int capacity;
        int references;
    };

public:
    basic_string() : data(_Rep::_S_empty_rep()._M_refdata()) {}
    ~basic_string() { _M_rep()->_M_dispose(); }
    basic_string &operator=(const Char *text) { return assign(text); }
    basic_string &assign(const Char *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const Char *text, unsigned int count);
    const Char *c_str() const { return data; }
    unsigned int size() const { return _M_rep()->length; }

    unsigned int max_size() const { return 0x3ffffffc; }

private:
    void _M_check_length(unsigned int removed, unsigned int added, const char *caller) const
    {
        if (max_size() - (size() - removed) < added)
            __throw_length_error(caller);
    }

    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }
    static void _M_copy(Char *to, const Char *from, unsigned int count)
    {
        if (count == 1)
            *to = *from;
        else
            Traits::copy(to, from, count);
    }

    static void _M_move(Char *to, const Char *from, unsigned int count)
    {
        if (count == 1)
            *to = *from;
        else
            Traits::move(to, from, count);
    }

    bool _M_disjunct(const Char *text) const { return text < data || data + size() < text; }
    void _M_mutate(unsigned int position, unsigned int oldLength, unsigned int newLength);

    basic_string &_M_replace_safe(unsigned int position, unsigned int oldLength, const Char *text, unsigned int count)
    {
        _M_mutate(position, oldLength, count);
        if (count)
            _M_copy(data + position, text, count);
        return *this;
    }

    Char *data;
};

template <typename Char, typename Traits, typename Alloc>
inline basic_string<Char, Traits, Alloc> &basic_string<Char, Traits, Alloc>::assign(const Char *text,
                                                                                   unsigned int count)
{
    _M_check_length(size(), count, "basic_string::assign");
    if (_M_disjunct(text) || _M_rep()->_M_is_shared())
        return _M_replace_safe(0, size(), text, count);
    const unsigned int position = text - data;
    if (position >= count)
        _M_copy(data, text, count);
    else if (position)
        _M_move(data, text, count);
    _M_rep()->_M_set_length_and_sharable(count);
    return *this;
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

class Player;

namespace gameswf {

class Player;
class ASValue;

int Strcpy_s(char *destination, unsigned int size, const char *source);

// A 20-byte string that keeps short text inline. A length of -1 marks text on the heap.
class String {
public:
    String(const char *text)
    {
        local.length = 1;
        local.text[0] = 0;
        unsigned int length = strlen(text);
        resize(length);
        Strcpy_s(buffer(), length + 1, text);
        hash = -1;
        unknown_13_0 = 0;
    }
    ~String()
    {
        if (isOnHeap())
            free_internal(heap.text, heap.capacity);
    }
    void resize(int length);

private:
    bool isOnHeap() const { return local.length == -1; }
    char *buffer() { return isOnHeap() ? heap.text : local.text; }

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
    unsigned int unknown_13_0 : 1;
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

private:
    unsigned char unknown_3c[36];
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(double number) : type(NUMBER), flags(0)
    {
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(ASObject *object_) : type(OBJECT), flags(0)
    {
        value.object = object_;
        value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }
    Player *getPlayer() const;

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

class GSWeaponShopMenu {
public:
    void exitShop();
    void clearSelectedItem();

    unsigned char unknown_00[12];
    bool isWeaponShop;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class T> T *getStateT();
};

class WeaponInfos;

class Weapon {
public:
    bool isLocked() const;
    bool isGrenade() const;
    int getAmmoType() const;
    int getWeaponType() const;

    unsigned char unknown_00[80];
    int unknown_50; // Selects the weapon category of the menu.
};

class Character {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual void unknown_090();
    virtual void unknown_094();
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void unknown_0c4();
    virtual void unknown_0c8();
    virtual void unknown_0cc();
    virtual void unknown_0d0();
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual void unknown_0f0();
    virtual void unknown_0f4();
    virtual void unknown_0f8();
    virtual void unknown_0fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual Weapon *unknown_164();

    unsigned char unknown_data_004[1788];
    WeaponInfos *weaponInfos;
};

class Player : public Character {
public:
    static Player *s_player;
    void addWeapon(int type, bool unknown);
    int getNextWeaponType(int type);
    int getPrevWeaponType(int type);
};

class MenuPlayer {
public:
    unsigned char unknown_00[12];
    Player *player; // name inferred
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[28];
    MenuPlayer *unknown_1c;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }

    int getAmmo(int type, WeaponInfos &infos);
    Weapon *getWeaponInList(int type, WeaponInfos &infos);
    Weapon *getWeaponOfClass(Character *character, int weaponClass) const;
};

static const int WEAPON_COUNT = 44;
static const int GRENADE_CLASS = 4;

// Lists the weapons of the equipment menu with their state, category and ammunition.
void NativeGetWeaponEquipInfo(const gameswf::FunctionCall &call)
{
    GSWeaponShopMenu *menu = StateMachine::getInstance()->getStateT<GSWeaponShopMenu>();
    if (menu->isWeaponShop) {
        menu->exitShop();
        menu->clearSelectedItem();
    }
    Player *player = MenuMgr::getInstance()->unknown_1c->player;
    Weapon *current = Player::s_player->unknown_164();
    if (player && current) {
        int type = current->getWeaponType();
        if (type != -1)
            player->addWeapon(type, true);
    }
    WeaponManager *manager = WeaponManager::getInstance();
    WeaponInfos &infos = *Player::s_player->weaponInfos;
    gameswf::ASArray *result = static_cast<gameswf::ASArray *>(call.arg(0).toObject());
    for (int i = 0; i < WEAPON_COUNT; ++i) {
        Weapon *weapon = manager->getWeaponInList(i, infos);
        if (!weapon)
            continue;
        gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
        GameString status;
        if (weapon->isLocked())
            status = "unavailable";
        else
            status = "available";
        if (weapon->isGrenade()
            && weapon == WeaponManager::getInstance()->getWeaponOfClass(Player::s_player, GRENADE_CLASS)) {
            status = "selected";
        } else {
            Player *player = Player::s_player;
            if (i == player->getPrevWeaponType(player->getNextWeaponType(i)))
                status = "selected";
        }
        entry->setMember("WpnType", status.c_str());
        entry->setMember("Status", static_cast<double>(i));
        bool hasCategory;
        bool usesAmmo = true;
        switch (weapon->unknown_50) {
        case 8:
        case 80:
        case 309:
        case 333:
        case 398:
            entry->setMember("Category", 0.0);
            usesAmmo = false;
            hasCategory = true;
            break;
        case 51:
        case 176:
        case 177:
        case 194:
        case 196:
        case 197:
        case 202:
        case 203:
        case 506:
        case 507:
        case 519:
            entry->setMember("Category", 1.0);
            hasCategory = true;
            break;
        case 1:
        case 2:
        case 174:
        case 200:
        case 294:
        case 301:
        case 401:
        case 410:
        case 416:
            entry->setMember("Category", 2.0);
            hasCategory = true;
            break;
        case 248:
        case 268:
        case 326:
            entry->setMember("Category", 3.0);
            hasCategory = true;
            break;
        case 15:
        case 245:
        case 321:
        case 379:
        case 380:
            entry->setMember("Category", 4.0);
            hasCategory = true;
            break;
        default:
            hasCategory = false;
            break;
        }
        if (usesAmmo) {
            int ammo = WeaponManager::getInstance()->getAmmo(weapon->getAmmoType(), *Player::s_player->weaponInfos);
            entry->setMember("Ammo", static_cast<double>(ammo));
        }
        if (hasCategory)
            result->push(entry);
    }
}
