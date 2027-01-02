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

    unsigned char unknown_04[32];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknown_28[40];
    int metatype;
};

class Weapon;

class Vehicle : public LevelObject {
public:
    unsigned char unknown_54[784];
    Weapon *turretWeapon; // Name inferred.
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
    // Name inferred.
    bool isReady(WeaponInfos *infos) const
    {
        if (!isMelee() && !clip && !hasAmmo(infos))
            return false;
        return true;
    }
    void lock();
    void unlock();
    void cleanupWeapon();
    void reloadProjectile(WeaponInfos *infos);

    unsigned char unknown_54[52];
    int clipSize;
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
    void *projectile; // Name inferred.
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

    bool isCurrentPlayer() const;
    bool isInTurret() const;
    bool hasFlags(unsigned long long mask) const { return (stateFlags & mask) == mask; }

    unsigned char unknown_54[1483];
    bool enterVehicleInstantly; // Name inferred.
    unsigned char unknown_620[224];
    WeaponInfos *weaponInfos;
    unsigned char unknown_704[384];
    Vehicle *vehicle;
    unsigned char unknown_888[48];
    unsigned long long stateFlags; // Name inferred.
    unsigned char unknown_8c0[724];
};

class Item {
public:
    static void drop(int metatype, glitch::core::vector3d<float> position, int clip, bool unknown);
    void pickup(bool unknown);
    int getWeaponType() const;
};

struct PlayerCustoms {
    int unknown_00;
    int *bonus; // Start of a vector; name inferred.
};

class Player : public Character {
public:
    static Player *s_player;
    PlayerCustoms *getCustoms() const;

    void setClosestWeapon(Item *item)
    {
        if (closestWeapon != item)
            closestWeapon = item;
    }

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
    // Name inferred; the type is only known by its number.
    bool isHelicopter(int metatype) const { return metatypes[metatype].type == 7; }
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
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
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

bool WeaponManager::isMeleeWeapon(int type)
{
    switch (type) {
    case 1:
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
        return true;
    default:
        return false;
    }
}

WeaponManager::WeaponManager()
{
}

void WeaponManager::init()
{
}

void WeaponManager::toggleFullList(WeaponInfos &infos)
{
    if (infos.usingFullList) {
        infos.current = getWeaponInList(infos.current, infos)->getWeaponClass();
        infos.usingFullList = false;
    } else {
        infos.current = infos.carried[infos.current]->getWeaponType();
        infos.usingFullList = true;
    }
}

// Metatype 244 is the bare hands.
void WeaponManager::lockWeaponInCarryingList(WeaponInfos &infos, bool withAmmo)
{
    ShopItemManager *shop = Application::s_application->shopItemManager;
    if (!withAmmo) {
        for (int i = 0; i < WeaponInfos::CLASS_COUNT; ++i) {
            if (infos.carried[i] && infos.carried[i]->metatype != 244) {
                shop->ThrowOutByName(getStringIdFromMetatype(infos.carried[i]->metatype), 0);
                infos.carried[i] = 0;
            }
        }
    } else {
        for (int i = 0; i < WeaponInfos::CLASS_COUNT; ++i) {
            Weapon *weapon = infos.carried[i];
            if (weapon && weapon->metatype != 244) {
                shop->ThrowOutByName(getStringIdFromMetatype(weapon->metatype), 0);
                if (weapon->getAmmoType() != -1)
                    infos.ammunition[weapon->getAmmoType()] = 0;
                infos.carried[i] = 0;
            }
        }
    }
    Player::s_player->setWeapon(1);
}

void WeaponManager::lockAllWeapons(WeaponInfos &infos)
{
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i) {
        if (i != 1 && getWeaponInList(i, infos))
            getWeaponInList(i, infos)->lock();
    }
    for (int i = 0; i < WeaponInfos::AMMO_COUNT; ++i)
        infos.ammunition[i] = 0;
}

void WeaponManager::lockWeapon(int type, WeaponInfos &infos)
{
    getWeaponInList(type, infos)->lock();
}

bool WeaponManager::showWeaponSelector(WeaponInfos &infos)
{
    return infos.showSelector;
}

void WeaponManager::unlockAllWeapons(WeaponInfos &infos)
{
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i) {
        if (getWeaponInList(i, infos) && !getWeaponInList(i, infos)->isNotUseableByPlayer()
            && !getWeaponInList(i, infos)->isVehicleMounted() && getWeaponInList(i, infos)->isLocked()) {
            getWeaponInList(i, infos)->unlock();
            infos.carried[getWeaponInList(i, infos)->getWeaponClass()] = getWeaponInList(i, infos);
        }
    }
}

void WeaponManager::usingFullList(WeaponInfos &infos, bool value)
{
    infos.usingFullList = value;
}

void WeaponManager::unlimitedAmmo(WeaponInfos &infos, bool value)
{
    infos.unlimitedAmmo = value;
}

void WeaponManager::setClipBonus(WeaponInfos &infos, float bonus)
{
    infos.clipBonus = bonus;
    if (!(bonus > 0.0f)) {
        for (int i = 0; i < WeaponInfos::WEAPON_COUNT; ++i) {
            if (infos.weapons[i])
                infos.weapons[i]->ammoBonus = 0;
        }
    } else {
        for (int i = 0; i < WeaponInfos::WEAPON_COUNT; ++i) {
            Weapon *weapon = infos.weapons[i];
            if (weapon && weapon->maxAmmo > 0 && weapon->clipSize > 0) {
                float limit = weapon->maxAmmo;
                weapon->ammoBonus = static_cast<int>(bonus * limit / 100.0f);
            }
        }
    }
}

bool WeaponManager::areAmmoUnlimited(WeaponInfos &infos) const
{
    return infos.unlimitedAmmo;
}

void WeaponManager::initWeapons(WeaponInfos &infos)
{
    for (int i = 0; i < WeaponInfos::WEAPON_COUNT; ++i) {
        if (!infos.weapons[i])
            infos.weapons[i] = createWeapon(i, true);
    }
}

void WeaponManager::initCarryingList(WeaponInfos &infos)
{
    initWeapons(infos);
    for (int i = 0; i < WeaponInfos::CLASS_COUNT; ++i)
        infos.carried[i] = 0;
    getWeaponInList(1, infos)->unlock();
    infos.carried[0] = getWeaponInList(1, infos);
    encode(infos);
    for (int i = 0; i < WeaponInfos::AMMO_COUNT; ++i)
        infos.ammunition[i] = 0;
    infos.current = infos.usingFullList;
    infos.altVehicleWeapon = 0;
    infos.showSelector = false;
}

void WeaponManager::clearAltVehicleWeapon(WeaponInfos &infos)
{
    infos.altVehicleWeapon = 0;
}

void WeaponManager::decode(WeaponInfos &infos)
{
    for (int i = 0; i < WeaponInfos::AMMO_COUNT; ++i) {
        int count = encodedAmmunition[i] / key;
        if (infos.ammunition[i] != count)
            infos.ammunition[i] = count;
    }
}

void WeaponManager::encode(WeaponInfos &infos)
{
    const int keys[7] = {13, 17, 19, 29, 31, 57, 97};
    key = keys[lrand48() % 7];
    for (int i = 0; i < WeaponInfos::AMMO_COUNT; ++i)
        encodedAmmunition[i] = infos.ammunition[i] * key;
}

int WeaponManager::getAmmo(int type, WeaponInfos &infos)
{
    decode(infos);
    if (infos.ammunition[type] <= 0 && infos.unlimitedAmmo)
        return 1;
    return infos.ammunition[type];
}

void WeaponManager::setAmmo(int type, int count, WeaponInfos &infos)
{
    decode(infos);
    if (!infos.unlimitedAmmo && type >= 0) {
        getWeaponInList(getWeaponTypeFromAmmoType(type), infos);
        if (!infos.unlimitedAmmo || infos.ammunition[type] < count) {
            if (type != 15) {
                int weaponType = getWeaponTypeFromAmmoType(type);
                if (weaponType != -1) {
                    Weapon *weapon = getWeaponInList(weaponType, infos);
                    if (weapon) {
                        int limit = weapon->getMaxAmmo() + weapon->ammoBonus;
                        if (limit != -1 && count > limit)
                            count = limit + weapon->ammoBonus; // Retail adds the bonus twice.
                    }
                }
                infos.ammunition[type] = count;
            }
        }
    }
    encode(infos);
}

// Weapon damage; melee and other weapons are handled in two passes, but alike.
void WeaponManager::setBonusDamage(float bonus, WeaponInfos &infos)
{
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i) {
        if (getWeaponInList(i, infos)->isMelee()) {
            Weapon *weapon = getWeaponInList(i, infos);
            if (weapon->damage > 0) {
                float damage = weapon->damage;
                weapon->bonusDamage = static_cast<int>(bonus * damage - damage);
            }
        }
    }
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i) {
        if (!getWeaponInList(i, infos)->isMelee()) {
            Weapon *weapon = getWeaponInList(i, infos);
            if (weapon->damage > 0) {
                float damage = weapon->damage;
                weapon->bonusDamage = static_cast<int>(bonus * damage - damage);
            }
        }
    }
}

void WeaponManager::setBonusMeleeDamage(float bonus, WeaponInfos &infos)
{
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i) {
        if (getWeaponInList(i, infos)->isMelee()) {
            Weapon *weapon = getWeaponInList(i, infos);
            if (weapon->meleeDamage > 0) {
                float damage = weapon->meleeDamage;
                weapon->bonusMeleeDamage = static_cast<int>(bonus * damage - damage);
            }
        }
    }
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i) {
        if (!getWeaponInList(i, infos)->isMelee()) {
            Weapon *weapon = getWeaponInList(i, infos);
            if (weapon->meleeDamage > 0) {
                float damage = weapon->meleeDamage;
                weapon->bonusMeleeDamage = static_cast<int>(bonus * damage - damage);
            }
        }
    }
}

float WeaponManager::getClipBonus(WeaponInfos &infos)
{
    return infos.clipBonus;
}

WeaponManager::~WeaponManager()
{
    deleteWeaponInfoPool();
}

void WeaponManager::clean()
{
}

int WeaponManager::nextWeapon(Character &character, WeaponInfos &infos, int step)
{
    return nextWeaponIndex(character, infos, step, -1);
}

void WeaponManager::swapWeapon(Character &, WeaponInfos &infos)
{
    Weapon *weapon;
    if (infos.usingFullList)
        weapon = getWeaponInList(infos.current, infos);
    else if (infos.altVehicleWeapon)
        weapon = infos.altVehicleWeapon;
    else
        weapon = infos.carried[infos.current];
    if (weapon->getWeaponType() == 33 || weapon->getWeaponType() == 34 || weapon->getWeaponType() == 40
        || weapon->getWeaponType() == 41 || weapon->getWeaponType() == 42) {
        if (weapon->clip > 0 && weapon->projectile == 0)
            weapon->reloadProjectile(&infos);
    }
}

Weapon *WeaponManager::getWeaponInList(int type, WeaponInfos &infos)
{
    if (!infos.weapons[type])
        infos.weapons[type] = createWeapon(type, true);
    return infos.weapons[type];
}

void WeaponManager::justUnlockAllWeapons(WeaponInfos &infos)
{
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i)
        getWeaponInList(i, infos)->unlock();
}

void WeaponManager::swapWeapon(Character &character, int type, WeaponInfos &infos)
{
    const unsigned long long mask = 256;
    Weapon *weapon = getCurrentWeapon(infos);
    if (weapon)
        weapon->cleanupWeapon();
    if (infos.usingFullList)
        infos.current = type;
    else
        infos.current = getWeaponInList(type, infos)->getWeaponClass();
    if (character.isCurrentPlayer()) {
        if (character.vehicle && character.hasFlags(mask)) {
            if (isWeaponUsable(character, getWeaponInList(type, infos)))
                infos.altVehicleWeapon = getWeaponInList(type, infos);
        }
    }
    swapWeapon(character, infos);
}

Weapon *WeaponManager::getCurrentWeapon(WeaponInfos &infos)
{
    if (!&infos || infos.current == -1)
        return 0;
    if (infos.altVehicleWeapon)
        return infos.altVehicleWeapon;
    if (infos.usingFullList)
        return getWeaponInList(infos.current, infos);
    return infos.carried[infos.current];
}

Weapon *WeaponManager::createWeapon(int type, bool)
{
    int metatype;
    switch (type) {
    case 1:
        metatype = 244;
        break;
    case 2:
        metatype = 8;
        break;
    case 3:
        metatype = 333;
        break;
    case 4:
        metatype = 309;
        break;
    case 5:
        metatype = 368;
        break;
    case 6:
        metatype = 80;
        break;
    case 7:
        metatype = 398;
        break;
    case 8:
        metatype = 51;
        break;
    case 9:
        metatype = 194;
        break;
    case 10:
        metatype = 176;
        break;
    case 11:
        metatype = 196;
        break;
    case 12:
        metatype = 177;
        break;
    case 13:
        metatype = 197;
        break;
    case 14:
        metatype = 506;
        break;
    case 15:
        metatype = 202;
        break;
    case 16:
        metatype = 507;
        break;
    case 17:
        metatype = 203;
        break;
    case 18:
        metatype = 519;
        break;
    case 19:
        metatype = 410;
        break;
    case 20:
        metatype = 401;
        break;
    case 21:
        metatype = 200;
        break;
    case 22:
        metatype = 1;
        break;
    case 23:
        metatype = 2;
        break;
    case 24:
        metatype = 294;
        break;
    case 25:
        metatype = 301;
        break;
    case 26:
        metatype = 416;
        break;
    case 27:
        metatype = 174;
        break;
    case 28:
        metatype = 268;
        break;
    case 29:
        metatype = 326;
        break;
    case 30:
        metatype = 248;
        break;
    case 31:
        metatype = 15;
        break;
    case 32:
        metatype = 245;
        break;
    case 33:
        metatype = 379;
        break;
    case 34:
        metatype = 380;
        break;
    case 35:
        metatype = 321;
        break;
    case 36:
        metatype = 265;
        break;
    case 37:
        metatype = 364;
        break;
    case 38:
        metatype = 55;
        break;
    case 39:
        metatype = 477;
        break;
    case 40:
        metatype = 493;
        break;
    case 41:
        metatype = 494;
        break;
    case 42:
        metatype = 274;
        break;
    case 43:
        metatype = 521;
        break;
    default:
        metatype = -1;
        break;
    }
    if (metatype < 0)
        return 0;
    Weapon *weapon = static_cast<Weapon *>(GameObjectManager::sGom.CreateGameObjectFromMetatype(metatype));
    if (weapon && weapon->sceneNode)
        weapon->sceneNode->setVisible(false);
    return weapon;
}

bool WeaponManager::isBetterThan(int a, int b)
{
    return a > b;
}

void WeaponManager::deleteWeaponInfoPool()
{
    pool.clear();
}

WeaponInfos *WeaponManager::createWeaponInfos()
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Weapon/WeaponManager.cpp", 831, 1) WeaponInfos;
}

Weapon *WeaponManager::getCurrentlyEquippedWeapon(int weaponClass)
{
    WeaponInfos *infos = Player::s_player->weaponInfos;
    if (infos->altVehicleWeapon)
        return infos->altVehicleWeapon;
    return infos->carried[weaponClass];
}

void WeaponManager::notNearWeapon()
{
    Player::s_player->closestWeapon = 0;
}

int WeaponManager::getWeaponClass(int type)
{
    return getWeaponInList(type, *Player::s_player->weaponInfos)->getWeaponClass();
}

bool WeaponManager::hasUnlockedGun(WeaponInfos &infos)
{
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i) {
        if (getWeaponInList(i, infos)->isGun() && !getWeaponInList(i, infos)->isLocked())
            return true;
    }
    return false;
}

int WeaponManager::getBestUnlockedWeapon(WeaponInfos &infos)
{
    int best = 1;
    for (int i = WeaponInfos::WEAPON_COUNT - 1; i > 0; --i) {
        if (!getWeaponInList(i, infos)->isLocked() && isBetterThan(i, best))
            best = i;
    }
    return best;
}

int WeaponManager::getBestUnlockedMeleeWeapon(WeaponInfos &infos)
{
    if (getWeaponInList(4, infos)->isLocked())
        return 4;
    if (getWeaponInList(3, infos)->isLocked())
        return 3;
    if (getWeaponInList(2, infos)->isLocked())
        return 2;
    return 1;
}

int WeaponManager::isWeaponInClassSafeAndUseable(Character *character, int weaponClass)
{
    if (character->weaponInfos->carried[weaponClass] && character->weaponInfos->carried[weaponClass]->isSafe()
        && isWeaponUsable(*character, character->weaponInfos->carried[weaponClass]))
        return character->weaponInfos->carried[weaponClass]->getWeaponType();
    return -1;
}

int WeaponManager::getBestUsableSafeWeapon(Character *character)
{
    int type = isWeaponInClassSafeAndUseable(character, 5);
    if (type != -1)
        return type;
    type = isWeaponInClassSafeAndUseable(character, 3);
    if (type != -1)
        return type;
    type = isWeaponInClassSafeAndUseable(character, 2);
    if (type != -1)
        return type;
    type = isWeaponInClassSafeAndUseable(character, 1);
    if (type != -1)
        return type;
    return character->weaponInfos->carried[0]->getWeaponType();
}

int WeaponManager::getWeaponTypeFromAmmoType(int type)
{
    return getWeaponTypeFromMetatype(getMetatypeFromAmmoType(type));
}

int WeaponManager::getMetatypeFromAmmoType(int type)
{
    switch (type) {
    case 0:
        return 51;
    case 1:
        return 176;
    case 2:
        return 506;
    case 3:
        return 410;
    case 4:
        return 401;
    case 5:
        return 1;
    case 6:
        return 294;
    case 7:
        return 268;
    case 8:
        return 326;
    case 9:
        return 416;
    case 10:
        return 245;
    case 11:
        return 379;
    case 12:
        return 321;
    case 13:
        return 248;
    case 14:
        return 380;
    case 19:
        return 15;
    case 20:
        return 301;
    case 21:
        return 519;
    case 22:
        return 174;
    default:
        return -1;
    }
}

bool WeaponManager::hasWeaponOfClass(Character *character, int weaponClass) const
{
    return character->weaponInfos->carried[weaponClass] != 0;
}

Weapon *WeaponManager::getWeaponOfClass(Character *character, int weaponClass) const
{
    return character->weaponInfos->carried[weaponClass];
}

bool WeaponManager::hasGrenade(Character *character)
{
    Weapon *grenade = getWeaponOfClass(character, 4);
    if (!grenade)
        return false;
    return getAmmo(grenade->getAmmoType(), *character->weaponInfos) != 0;
}

bool WeaponManager::hasWeapons(WeaponInfos &infos) const
{
    for (int i = 0; i < WeaponInfos::CLASS_COUNT; ++i) {
        if (infos.carried[i])
            return true;
    }
    return false;
}

bool WeaponManager::hasWeapon(Weapon *weapon, WeaponInfos &infos) const
{
    for (int i = 0; i < WeaponInfos::CLASS_COUNT; ++i) {
        if (infos.carried[i] == weapon)
            return true;
    }
    return false;
}

bool WeaponManager::hasWeapon(int type, WeaponInfos &infos) const
{
    for (int i = 0; i < WeaponInfos::CLASS_COUNT; ++i) {
        if (infos.carried[i] && infos.carried[i]->getWeaponType() == type)
            return true;
    }
    return false;
}

bool WeaponManager::hasUsableWeapon(Character *character)
{
    WeaponInfos &infos = *character->weaponInfos;
    for (int i = 0; i < WeaponInfos::CLASS_COUNT; ++i) {
        if (infos.carried[i] && isWeaponUsable(*character, infos.carried[i]))
            return true;
    }
    return false;
}

Weapon *WeaponManager::addWeapon(WeaponInfos &infos, int type, bool withAmmo)
{
    if (infos.usingFullList)
        return 0;
    Weapon *weapon = getWeaponInList(type, infos);
    infos.carried[weapon->getWeaponClass()] = weapon;
    if (weapon->isLocked())
        weapon->unlock();
    if (withAmmo)
        addAmmo(weapon->getAmmoType(), weapon->getClipSize(), infos);
    return weapon;
}

Weapon *WeaponManager::removeWeapon(int type, WeaponInfos &infos)
{
    if (infos.usingFullList)
        return 0;
    Weapon *weapon = getWeaponInList(type, infos);
    infos.carried[weapon->getWeaponClass()] = 0;
    if (!hasWeapons(infos))
        addWeapon(infos, 1, false);
    return weapon;
}

void WeaponManager::addAmmo(int type, int count, WeaponInfos &infos)
{
    decode(infos);
    if (!infos.unlimitedAmmo && type >= 0) {
        infos.ammunition[type] += count;
        Weapon *weapon = getWeaponInList(getWeaponTypeFromAmmoType(type), infos);
        int limit = weapon->getMaxAmmo() + weapon->ammoBonus;
        if (infos.ammunition[type] > limit)
            infos.ammunition[type] = limit;
    }
    encode(infos);
}

void WeaponManager::subAmmo(int type, int count, WeaponInfos &infos)
{
    decode(infos);
    if (!infos.unlimitedAmmo && type >= 0)
        infos.ammunition[type] -= count;
    encode(infos);
}

unsigned long WeaponManager::getWeaponID(const Weapon &weapon) const
{
    const char *name = GameObjectManager::sGom.metatypes[weapon.metatype].name;
    return adler32(0, name, strlen(name));
}

int WeaponManager::getWeaponIndexFromID(int id, WeaponInfos &infos)
{
    for (int i = 1; i < WeaponInfos::WEAPON_COUNT; ++i) {
        Weapon *weapon = getWeaponInList(i, infos);
        if (getInstance()->getWeaponID(*weapon) == static_cast<unsigned long>(id))
            return i;
    }
    return -1;
}

void WeaponManager::debugWeapons(Character *character)
{
    glf::Console::Println("    %23s%16s%6s%6s\n", "", "", "AMMO", "");
    glf::Console::Println(" ID %23s%16s%6s%6s\n", "", "CLASS", "TYPE", "AMMO");
    WeaponInfos &infos = *character->weaponInfos;
    for (int i = 0; i < WeaponInfos::WEAPON_COUNT; ++i) {
        glf::Console::Println("%2i- ", i);
        Weapon *weapon = infos.weapons[i];
        if (weapon) {
            isWeaponUsable(*character, weapon);
            hasWeapon(weapon, infos);
            int type = weapon->getWeaponType();
            int weaponClass = weapon->getWeaponClass();
            int ammoType = weapon->getAmmoType();
            int ammo = getAmmo(ammoType, *character->weaponInfos);
            const char *typeName = weapon->getTypeName();
            const char *className = weapon->getClassName();
            glf::Console::Println("[%18s %2i][%9s %4i][%4i][%4i]", typeName, type, className, weaponClass, ammoType, ammo);
        }
        glf::Console::Println("\n");
    }
}

bool WeaponManager::isWeaponUsable(Character &character, Weapon *weapon)
{
    if (!weapon->isMelee() && !weapon->clip && !weapon->hasAmmo(character.weaponInfos))
        return false;
    if (character.isCurrentPlayer() && weapon->isNotUseableByPlayer())
        return false;
    if (character.enterVehicleInstantly) {
        if (character.isInTurret())
            return weapon->isUseableInVehicle() || weapon->isUseableInTurret();
        if (character.getVehicle()
            && (GameObjectManager::isAirplane(character.getVehicle()->metatype)
                || GameObjectManager::sGom.isHelicopter(character.getVehicle()->metatype)))
            return false;
        return weapon->isUseableInVehicle();
    }
    return !weapon->isVehicleMounted();
}

// Offers the item, or takes it at once when that costs nothing.
void WeaponManager::nearWeapon(Item *item)
{
    WeaponInfos &infos = *Player::s_player->weaponInfos;
    int type = item->getWeaponType();
    if (type <= 0)
        return;
    Weapon *weapon = getWeaponInList(type, infos);
    Weapon *carried = infos.carried[weapon->getWeaponClass()];
    if (carried && (carried->isMelee() || weapon->getAmmoType() != carried->getAmmoType())
        && carried->isReady(&infos)) {
        Player::s_player->setClosestWeapon(item);
    } else {
        item->pickup(false);
    }
}

// The default comes first and metatype 398 last; the order of the retail blocks depends on it.
int WeaponManager::getWeaponTypeFromMetatype(int metatype)
{
    switch (metatype) {
    default:
        return -1;
    case 244:
        return 1;
    case 8:
        return 2;
    case 333:
        return 3;
    case 309:
        return 4;
    case 368:
        return 5;
    case 80:
        return 6;
    case 51:
        return 8;
    case 194:
        return 9;
    case 176:
        return 10;
    case 196:
        return 11;
    case 177:
        return 12;
    case 197:
        return 13;
    case 506:
        return 14;
    case 202:
        return 15;
    case 507:
        return 16;
    case 203:
        return 17;
    case 519:
        return 18;
    case 410:
        return 19;
    case 401:
        return 20;
    case 200:
        return 21;
    case 1:
        return 22;
    case 2:
        return 23;
    case 294:
        return 24;
    case 301:
        return 25;
    case 416:
        return 26;
    case 174:
        return 27;
    case 268:
        return 28;
    case 326:
        return 29;
    case 248:
        return 30;
    case 15:
        return 31;
    case 245:
        return 32;
    case 379:
        return 33;
    case 380:
        return 34;
    case 321:
        return 35;
    case 398:
        return 7;
    }
}

// The default comes first and metatype 398 last; the order of the retail blocks depends on it.
int WeaponManager::getStringIdFromMetatype(int metatype)
{
    switch (metatype) {
    default:
        return -1;
    case 202:
        return 12403;
    case 506:
        return 12404;
    case 410:
        return 12405;
    case 1:
        return 12406;
    case 416:
        return 12407;
    case 379:
        return 12408;
    case 8:
        return 12411;
    case 333:
        return 12412;
    case 174:
        return 12418;
    case 519:
        return 12419;
    case 51:
        return 12422;
    case 194:
        return 12423;
    case 176:
        return 12424;
    case 196:
        return 12425;
    case 321:
        return 12426;
    case 294:
        return 12427;
    case 248:
        return 12428;
    case 309:
        return 12429;
    case 245:
        return 12430;
    case 326:
        return 12431;
    case 268:
        return 12432;
    case 203:
        return 12839;
    case 507:
        return 12840;
    case 401:
        return 12841;
    case 200:
        return 12842;
    case 2:
        return 12843;
    case 15:
        return 12844;
    case 380:
        return 12845;
    case 177:
        return 12846;
    case 197:
        return 12847;
    case 301:
        return 12848;
    case 80:
        return 12881;
    case 398:
        return 12417;
    }
}
