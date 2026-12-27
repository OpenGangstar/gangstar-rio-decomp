// FLAGS: -O3 -fno-strict-aliasing
// Adapted from gangstar-mv-decomp, src/game/combat/WeaponManager.cpp. Rio adds a
// carried weapon per class, scrambled ammunition counts and a WeaponInfos pool.
// Members and slots without a retail name are placeholders by offset.

extern "C" {
unsigned int strlen(const char *text);
void *memmove(void *to, const void *from, unsigned int size);
long lrand48();
unsigned long adler32(unsigned long adler, const char *data, unsigned int size);
}

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int, void *memory) throw()
{
    return memory;
}

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

// The parts of the GCC 4.4 vector that this file uses.
namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T> inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <class T> inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

template <class T, class Allocator> class vector : private Allocator {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector() { deallocateRange(start, endOfStorage - start); }

    T *begin() { return start; }
    T *end() { return finish; }
    // Retail keeps the calls from checkLength() out of line.
    __attribute__((noinline)) unsigned int size() const { return finish - start; }
    unsigned int max_size() const { return 0x3fffffff; }
    bool empty() const { return start == finish; }
    T &operator[](unsigned int index) { return start[index]; }

    void push_back(const T &value)
    {
        if (finish != endOfStorage) {
            new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    void clear() { finish = start; }
    T *erase(T *position)
    {
        if (position + 1 != finish)
            memmove(position, position + 1, (finish - (position + 1)) * sizeof(T));
        --finish;
        return position;
    }

private:
    T *allocateRange(unsigned int count) { return count != 0 ? this->allocate(count) : 0; }
    void deallocateRange(T *memory, unsigned int count)
    {
        if (memory)
            this->deallocate(memory, count);
    }
    static T *copyRange(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            new (static_cast<void *>(result)) T(*first);
        return result;
    }
    unsigned int checkLength(unsigned int count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const unsigned int length = size() + std::max(size(), count);
        return length < size() ? max_size() : std::min(length, max_size());
    }
    inline void _M_insert_aux(T *position, const T &value)
    {
        if (finish != endOfStorage) {
            new (static_cast<void *>(finish)) T(*(finish - 1));
            ++finish;
            T copy = value;
            for (T *to = finish - 2; to > position; --to)
                *to = *(to - 1);
            *position = copy;
            return;
        }
        const unsigned int length = checkLength(1, "vector::_M_insert_aux");
        const unsigned int before = position - begin();
        T *newStart = allocateRange(length);
        T *newFinish = newStart;
        new (static_cast<void *>(newStart + before)) T(value);
        newFinish = copyRange(start, position, newStart);
        ++newFinish;
        newFinish = copyRange(position, finish, newFinish);
        deallocateRange(start, endOfStorage - start);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
namespace scene {
class ISceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void setVisible(bool visible);
};
}
}

class Character;
class Player;
class WeaponInfos;

class Vehicle;

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void setWeapon(int weapon);
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual Vehicle *getVehicle() const;

    unsigned char unknown_04[32];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknown_28[40];
    int metatype;
};

class Vehicle : public LevelObject {
public:
    unsigned char unknown_54[784];
    int unknown_364;
};

class Weapon : public LevelObject {
public:
    int getWeaponType() const;
    int getWeaponClass() const;
    int getAmmoType() const;
    int getClipSize() const;
    int getMaxAmmo() const;
    int getDouble() const;
    const char *getTypeName() const;
    const char *getClassName() const;
    bool hasAmmo(WeaponInfos *infos) const;
    bool isLocked() const;
    bool isGun() const;
    bool isMelee() const;
    bool isGrenade() const;
    bool isSafe() const;
    bool isDouble() const;
    bool isDoubleBase() const;
    bool isVehicleMounted() const;
    bool isNotUseableByPlayer() const;
    bool isUseableInVehicle() const;
    bool isUseableInTurret() const;
    void lock();
    void unlock();
    void cleanupWeapon();
    void reloadProjectile(WeaponInfos *infos);

    unsigned char unknown_54[52];
    int unknown_88;
    int maxAmmo; // Name inferred.
    int ammoBonus;
    unsigned char unknown_94[8];
    int clip;
    unsigned char unknown_a0[36];
    int damage; // Name inferred.
    unsigned char unknown_c8[20];
    int bonusDamage;
    unsigned char unknown_e0[4];
    int meleeDamage; // Name inferred.
    int bonusMeleeDamage;
    unsigned char unknown_ec[20];
    int unknown_100;
    unsigned char unknown_104[76];
    int doubleType; // The single weapon that a pair falls back to; inferred.
};

class WeaponInfos {
public:
    enum {
        WEAPON_COUNT = 44,
        CLASS_COUNT = 6,
        AMMO_COUNT = 23
    };

    WeaponInfos();
    ~WeaponInfos();

    Weapon *weapons[WEAPON_COUNT];
    Weapon *carried[CLASS_COUNT];
    int ammunition[AMMO_COUNT];
    int current; // A weapon type with the full list, else a weapon class.
    bool usingFullList;
    bool showSelector;
    bool unlimitedAmmo;
    bool used; // Taken from the pool.
    float clipBonus;
    Weapon *altVehicleWeapon;
};

class Character : public LevelObject {
public:
    bool isCurrentPlayer() const;
    bool isInTurret() const;
    bool hasFlags(unsigned long long mask) const { return (unknown_8b8 & mask) == mask; }

    unsigned char unknown_54[1483];
    bool unknown_61f;
    unsigned char unknown_620[224];
    WeaponInfos *weaponInfos;
    unsigned char unknown_704[384];
    void *unknown_884;
    unsigned char unknown_888[48];
    unsigned long long unknown_8b8;
    unsigned char unknown_8c0[724];
};

class Item {
public:
    static void drop(int metatype, glitch::core::vector3d<float> position, int clip, bool unknown);
    void pickup(bool unknown);
    int getWeaponType() const;
};

struct PlayerCustoms {
    struct Entry {
        int unknown_00;
        int bonus;
    };

    int unknown_00;
    Entry *entries;
};

class Player : public Character {
public:
    static Player *s_player;
    PlayerCustoms *getCustoms() const;

    Item *closestWeapon; // Name inferred.
};

class ShopItemManager {
public:
    bool IsLockedByName(int name, Player *player);
    void ThrowOutByName(int name, Player *player);

    unsigned char unknown_00[120];
    int ammoBonus; // A percentage; name inferred.
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97004];
    ShopItemManager *shopItemManager;
};

struct MetatypeInfo {
    const char *name;
    unsigned char unknown_04[12];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;
    static bool isAirplane(int metatype);
    LevelObject *CreateGameObjectFromMetatype(int metatype);

    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

extern bool g_grenadesInSelector;
extern int gInitialWeaponInfoPoolSize;
extern unsigned int gMaxWeaponInfoPoolSize;

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    __attribute__((used)) static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }

    static bool isMeleeWeapon(int type);
    void init();
    void clean();
    void toggleFullList(WeaponInfos &infos);
    void lockWeaponInCarryingList(WeaponInfos &infos, bool withAmmo);
    void lockAllWeapons(WeaponInfos &infos);
    void lockWeapon(int type, WeaponInfos &infos);
    bool showWeaponSelector(WeaponInfos &infos);
    void unlockAllWeapons(WeaponInfos &infos);
    int unlockWeapon(int type, WeaponInfos &infos);
    void usingFullList(WeaponInfos &infos, bool value);
    void unlimitedAmmo(WeaponInfos &infos, bool value);
    bool areAmmoUnlimited(WeaponInfos &infos) const;
    void setClipBonus(WeaponInfos &infos, float bonus);
    float getClipBonus(WeaponInfos &infos);
    void initWeapons(WeaponInfos &infos);
    void initCarryingList(WeaponInfos &infos);
    void clearAltVehicleWeapon(WeaponInfos &infos);
    void decode(WeaponInfos &infos);
    void encode(WeaponInfos &infos);
    int getAmmo(int type, WeaponInfos &infos);
    void setAmmo(int type, int count, WeaponInfos &infos);
    void addAmmo(int type, int count, WeaponInfos &infos);
    void subAmmo(int type, int count, WeaponInfos &infos);
    void setBonusDamage(float bonus, WeaponInfos &infos);
    void setBonusMeleeDamage(float bonus, WeaponInfos &infos);
    int nextWeaponIndex(Character &character, WeaponInfos &infos, int step, int start);
    int nextWeapon(Character &character, WeaponInfos &infos, int step);
    void swapWeapon(Character &character, WeaponInfos &infos);
    void swapWeapon(Character &character, int type, WeaponInfos &infos);
    Weapon *getWeaponInList(int type, WeaponInfos &infos);
    void justUnlockAllWeapons(WeaponInfos &infos);
    Weapon *getCurrentWeapon(WeaponInfos &infos);
    static Weapon *createWeapon(int type, bool unknown);
    bool isBetterThan(int a, int b);
    bool isWeaponUsable(Character &character, Weapon *weapon);
    void createWeaponInfoPool(int count);
    void deleteWeaponInfoPool();
    WeaponInfos *createWeaponInfos();
    WeaponInfos *grabWeaponInfos();
    void releaseWeaponInfos(WeaponInfos *infos);
    Weapon *getCurrentlyEquippedWeapon(int weaponClass);
    void nearWeapon(Item *item);
    void notNearWeapon();
    int getWeaponClass(int type);
    bool hasUnlockedGun(WeaponInfos &infos);
    int getBestUnlockedWeapon(WeaponInfos &infos);
    int getBestUnlockedMeleeWeapon(WeaponInfos &infos);
    int isWeaponInClassSafeAndUseable(Character *character, int weaponClass);
    int getBestUsableSafeWeapon(Character *character);
    int getWeaponTypeFromMetatype(int metatype);
    int getWeaponTypeFromAmmoType(int type);
    int getStringIdFromMetatype(int metatype);
    int getMetatypeFromAmmoType(int type);
    bool hasWeaponOfClass(Character *character, int weaponClass) const;
    Weapon *getWeaponOfClass(Character *character, int weaponClass) const;
    bool hasGrenade(Character *character);
    bool hasWeapons(WeaponInfos &infos) const;
    bool hasWeapon(Weapon *weapon, WeaponInfos &infos) const;
    bool hasWeapon(int type, WeaponInfos &infos) const;
    bool hasUsableWeapon(Character *character);
    Weapon *addWeapon(WeaponInfos &infos, int type, bool withAmmo);
    Weapon *removeWeapon(int type, WeaponInfos &infos);
    void pickupWeapon(int type, int count, Character *character);
    unsigned long getWeaponID(const Weapon &weapon) const;
    int getWeaponIndexFromID(int id, WeaponInfos &infos);
    void debugWeapons(Character *character);

private:
    std::vector<WeaponInfos *, GameAllocator<WeaponInfos *> > pool;
    int key; // Scrambles the ammunition counts.
    int encodedAmmunition[WeaponInfos::AMMO_COUNT];
};

// Differs from retail: the returned type shares one register with the carried type in retail; 368 of 380 bytes here.
// Returns the weapon type that the player gets: a pair replaces its single weapon
// once the shop offers it.
int WeaponManager::unlockWeapon(int type, WeaponInfos &infos)
{
    int result;
    Weapon *weapon = getWeaponInList(type, infos);
    Weapon *carried = infos.carried[weapon->getWeaponClass()];
    if (weapon->isDouble()) {
        Weapon *single = getWeaponInList(weapon->doubleType, infos);
        result = single->getWeaponType();
        if (single->isLocked())
            single->unlock();
        if (!Application::s_application->shopItemManager->IsLockedByName(getStringIdFromMetatype(weapon->metatype), 0)) {
            weapon->unlock();
            return weapon->getWeaponType();
        }
    } else if (carried && (result = carried->getWeaponType()) == type && weapon->isDoubleBase()) {
        ShopItemManager *shop = Application::s_application->shopItemManager;
        weapon = getWeaponInList(weapon->getDouble(), infos);
        if (!shop->IsLockedByName(getStringIdFromMetatype(weapon->metatype), 0)) {
            weapon->unlock();
            return weapon->getWeaponType();
        }
    } else {
        if (weapon->isLocked())
            weapon->unlock();
        result = type;
    }
    return result;
}

// Differs from retail: block layout: retail keeps the usable-weapon exit inside the loop; 764 bytes against 756.
// Steps through the full list or the carried classes to the next usable weapon.
// Returns its type, or -1. A negative start means the current weapon.
int WeaponManager::nextWeaponIndex(Character &character, WeaponInfos &infos, int step, int start)
{
    infos.altVehicleWeapon = 0;
    if (character.isCurrentPlayer()) {
        Vehicle *vehicle = Player::s_player->getVehicle();
        if (vehicle && vehicle->unknown_364)
            return start;
    }
    int index;
    if (infos.usingFullList)
        index = start < 0 ? infos.current : start;
    else
        index = start < 0 ? infos.current : getWeaponInList(start, infos)->getWeaponClass();
    int i = index;
    do {
        i += step;
        if (infos.usingFullList) {
            if (i > WeaponInfos::WEAPON_COUNT - 1)
                i = 1;
            else if (i < 1)
                i = WeaponInfos::WEAPON_COUNT - 1;
            if (!getWeaponInList(i, infos)->isLocked() && isWeaponUsable(character, getWeaponInList(i, infos))) {
                index = i;
                break;
            }
        } else {
            if (i > WeaponInfos::CLASS_COUNT - 1)
                i = 0;
            else if (i < 0)
                i = WeaponInfos::CLASS_COUNT - 1;
            if (infos.carried[i] && !infos.carried[i]->isLocked()
                && (g_grenadesInSelector || !infos.carried[i]->isGrenade())) {
                if (isWeaponUsable(character, infos.carried[i])) {
                    infos.altVehicleWeapon = 0;
                    index = i;
                    break;
                }
                if (infos.carried[i]->isDouble()) {
                    int single = infos.carried[i]->doubleType;
                    if (isWeaponUsable(character, getWeaponInList(single, infos)))
                        infos.altVehicleWeapon = getWeaponInList(single, infos);
                }
            }
        }
    } while (index != i);
    int type = -1;
    if (infos.usingFullList) {
        if (isWeaponUsable(character, getWeaponInList(index, infos)))
            type = index;
    } else {
        if (infos.altVehicleWeapon)
            type = infos.altVehicleWeapon->getWeaponType();
        if (infos.carried[index] && isWeaponUsable(character, infos.carried[index]))
            type = infos.carried[index]->getWeaponType();
    }
    if (type == -1)
        infos.showSelector = false;
    else if (!infos.showSelector && type != 1)
        infos.showSelector = true;
    return type;
}

