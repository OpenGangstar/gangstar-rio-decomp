// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=727 -fno-tree-copyrename
// List of the weapons with their state, category and ammunition for the weapon shop.
// The inlining limit and -fno-tree-copyrename are fitted, not known build flags; only the matching bytes support
// them. Without -fno-tree-copyrename, 15 words differ: the _Rep pointer of the third "selected" assignment is in r3
// instead of ip. Tried in the source for these words: 18 forms of the "selected" test, 11 of the category and
// ammunition flags, one and two helpers for the assignment, and explicit instances of the string members.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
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
    virtual ~ASObject();
    virtual void is(int) const;
    virtual void toString();
    virtual void toNumber();
    virtual void toBool();
    virtual void _typeof();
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
    bool isObject() const { return type == OBJECT; }
    ASObject *toObject() const { if (isObject()) return value.object; return 0; }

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

class BoundingBox;
class Character;
class LevelObject;
class Rtti;
class Vector3;
class Vehicle;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class Character {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Character();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;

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
    Weapon *current = Player::s_player->getWeapon();
    if (player && current) {
        int type = current->getWeaponType();
        if (type != -1)
            player->addWeapon(type, true);
    }
    WeaponManager *manager = WeaponManager::getInstance();
    WeaponInfos &infos = *Player::s_player->weaponInfos;
    gameswf::ASArray *result = 0;
    if (call.arg(0).isObject())
        result = static_cast<gameswf::ASArray *>(call.arg(0).toObject());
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
