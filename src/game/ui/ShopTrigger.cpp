// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/ui/Shop.cpp (Shop::trigger).

typedef __SIZE_TYPE__ size_t;

void* CustomAlloc(size_t size, const char* file, int line, int category);
void CustomFree(void* memory, int category);

inline void* operator new(size_t size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int* value, int amount);
}

template <class T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator&) {}
    ~GameAllocator() {}
};

namespace std {

template <class Char>
struct char_traits;

// libstdc++ 4.4.3 reference-counted string, reduced to an empty string's life time.
template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep& empty() { return *reinterpret_cast<_Rep*>(&_S_empty_rep_storage); }
        Char* text() { return reinterpret_cast<Char*>(this + 1); }
        void _M_dispose(const Alloc& allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Alloc&) throw() { CustomFree(this, 0); }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { (reinterpret_cast<_Rep*>(data) - 1)->_M_dispose(Alloc()); }

private:
    Char* data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class StateBase {
};

class GSCarRentalMenu : public StateBase {
public:
    GSCarRentalMenu();
    void setShop(bool unknown, const GameString& name);

    unsigned char unknown_00[12];
    int price; // +12, the repair price here
    unsigned char unknown_10[24];
};

class StateMachine {
public:
    StateMachine();
    ~StateMachine();
    static StateMachine* getInstance()
    {
        static StateMachine sm;
        return &sm;
    }
    template <class State>
    State* pushState()
    {
        State* state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) State;
        _pushState(state);
        return state;
    }
    void _pushState(StateBase* state);

    static bool s_isInRepairShop;

private:
    unsigned char unknown_00[48];
};

class AchievementManager {
public:
    static AchievementManager* getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordShopCarRental(int shopId);
    void recordShopWeapon(int shopId);
};

class Script {
public:
    enum eType { TYPE_0 };

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    ScriptManager();
    ~ScriptManager();
    static ScriptManager* getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }
    Script* getScript(int id, Script::eType type) const;
    void message(int id);

private:
    unsigned char unknown_00[1456];
};

#define UNKNOWN_SLOT(n) virtual void unknown_slot_##n()

class Vehicle {
public:
    UNKNOWN_SLOT(00); UNKNOWN_SLOT(04); UNKNOWN_SLOT(08); UNKNOWN_SLOT(0c);
    UNKNOWN_SLOT(10); UNKNOWN_SLOT(14); UNKNOWN_SLOT(18); UNKNOWN_SLOT(1c);
    UNKNOWN_SLOT(20); UNKNOWN_SLOT(24); UNKNOWN_SLOT(28); UNKNOWN_SLOT(2c);
    UNKNOWN_SLOT(30); UNKNOWN_SLOT(34); UNKNOWN_SLOT(38); UNKNOWN_SLOT(3c);
    UNKNOWN_SLOT(40); UNKNOWN_SLOT(44); UNKNOWN_SLOT(48); UNKNOWN_SLOT(4c);
    UNKNOWN_SLOT(50); UNKNOWN_SLOT(54); UNKNOWN_SLOT(58); UNKNOWN_SLOT(5c);
    UNKNOWN_SLOT(60); UNKNOWN_SLOT(64); UNKNOWN_SLOT(68); UNKNOWN_SLOT(6c);
    UNKNOWN_SLOT(70); UNKNOWN_SLOT(74); UNKNOWN_SLOT(78); UNKNOWN_SLOT(7c);
    UNKNOWN_SLOT(80); UNKNOWN_SLOT(84); UNKNOWN_SLOT(88); UNKNOWN_SLOT(8c);
    virtual int getMaxHealth() const; // slot 144
    virtual int getHealth() const;    // slot 148
    UNKNOWN_SLOT(98); UNKNOWN_SLOT(9c); UNKNOWN_SLOT(a0); UNKNOWN_SLOT(a4);
    UNKNOWN_SLOT(a8); UNKNOWN_SLOT(ac); UNKNOWN_SLOT(b0); UNKNOWN_SLOT(b4);
    UNKNOWN_SLOT(b8); UNKNOWN_SLOT(bc); UNKNOWN_SLOT(c0); UNKNOWN_SLOT(c4);
    UNKNOWN_SLOT(c8); UNKNOWN_SLOT(cc); UNKNOWN_SLOT(d0); UNKNOWN_SLOT(d4);
    UNKNOWN_SLOT(d8); UNKNOWN_SLOT(dc); UNKNOWN_SLOT(e0); UNKNOWN_SLOT(e4);
    UNKNOWN_SLOT(e8); UNKNOWN_SLOT(ec); UNKNOWN_SLOT(f0); UNKNOWN_SLOT(f4);
    UNKNOWN_SLOT(f8); UNKNOWN_SLOT(fc); UNKNOWN_SLOT(100); UNKNOWN_SLOT(104);
    virtual void onRepairPurchased(); // slot 264, name inferred

    unsigned char unknown_04[788];
    int repairPrice; // +792
};

class Player {
public:
    UNKNOWN_SLOT(00); UNKNOWN_SLOT(04); UNKNOWN_SLOT(08); UNKNOWN_SLOT(0c);
    UNKNOWN_SLOT(10); UNKNOWN_SLOT(14); UNKNOWN_SLOT(18); UNKNOWN_SLOT(1c);
    UNKNOWN_SLOT(20); UNKNOWN_SLOT(24); UNKNOWN_SLOT(28); UNKNOWN_SLOT(2c);
    UNKNOWN_SLOT(30); UNKNOWN_SLOT(34); UNKNOWN_SLOT(38); UNKNOWN_SLOT(3c);
    UNKNOWN_SLOT(40); UNKNOWN_SLOT(44); UNKNOWN_SLOT(48); UNKNOWN_SLOT(4c);
    UNKNOWN_SLOT(50); UNKNOWN_SLOT(54); UNKNOWN_SLOT(58); UNKNOWN_SLOT(5c);
    UNKNOWN_SLOT(60); UNKNOWN_SLOT(64); UNKNOWN_SLOT(68); UNKNOWN_SLOT(6c);
    UNKNOWN_SLOT(70); UNKNOWN_SLOT(74); UNKNOWN_SLOT(78); UNKNOWN_SLOT(7c);
    UNKNOWN_SLOT(80); UNKNOWN_SLOT(84); UNKNOWN_SLOT(88); UNKNOWN_SLOT(8c);
    UNKNOWN_SLOT(90); UNKNOWN_SLOT(94); UNKNOWN_SLOT(98); UNKNOWN_SLOT(9c);
    UNKNOWN_SLOT(a0); UNKNOWN_SLOT(a4); UNKNOWN_SLOT(a8); UNKNOWN_SLOT(ac);
    UNKNOWN_SLOT(b0); UNKNOWN_SLOT(b4); UNKNOWN_SLOT(b8); UNKNOWN_SLOT(bc);
    UNKNOWN_SLOT(c0); UNKNOWN_SLOT(c4); UNKNOWN_SLOT(c8); UNKNOWN_SLOT(cc);
    UNKNOWN_SLOT(d0); UNKNOWN_SLOT(d4); UNKNOWN_SLOT(d8); UNKNOWN_SLOT(dc);
    UNKNOWN_SLOT(e0); UNKNOWN_SLOT(e4); UNKNOWN_SLOT(e8); UNKNOWN_SLOT(ec);
    UNKNOWN_SLOT(f0); UNKNOWN_SLOT(f4); UNKNOWN_SLOT(f8); UNKNOWN_SLOT(fc);
    UNKNOWN_SLOT(100); UNKNOWN_SLOT(104); UNKNOWN_SLOT(108); UNKNOWN_SLOT(10c);
    UNKNOWN_SLOT(110); UNKNOWN_SLOT(114); UNKNOWN_SLOT(118); UNKNOWN_SLOT(11c);
    UNKNOWN_SLOT(120); UNKNOWN_SLOT(124); UNKNOWN_SLOT(128); UNKNOWN_SLOT(12c);
    UNKNOWN_SLOT(130); UNKNOWN_SLOT(134); UNKNOWN_SLOT(138); UNKNOWN_SLOT(13c);
    virtual Vehicle* getVehicle(); // slot 320

    int getCash();

    static Player* s_player;

    unsigned char unknown_04[3080];
    bool isRichAsCroesus; // +3084
};

// Only the members that trigger() uses.
class Shop {
public:
    enum { FLAG_VISIBLE = 2 };
    enum { CarRental = 148, CarRepair = 150, Weapons = 151 };
    enum { MessageCarIntact = 12328, MessageNoMoney = 12327 };

    void trigger(bool enabled);

private:
    unsigned char unknown_00[8];
    unsigned int flags;
    unsigned char unknown_0c[68];
    int metatype; // +80
    unsigned char unknown_54[68];
    int shopId;         // +152
    int scriptId;       // +156, -1 when the shop has none
    bool triggerActive; // +160
};

void Shop::trigger(bool enabled)
{
    if (!(flags & FLAG_VISIBLE))
        return;
    triggerActive = enabled;
    if (!enabled)
        return;

    if (scriptId != -1) {
        Script* script = ScriptManager::getInstance()->getScript(scriptId, Script::TYPE_0);
        script->run();
        script->update(0);
    }

    switch (metatype) {
    case CarRental:
        AchievementManager::getInstance()->recordShopCarRental(shopId);
        break;
    case CarRepair: {
        Player* player = Player::s_player;
        Vehicle* car = player->getVehicle();
        if (!car)
            return;
        if (car->getHealth() == car->getMaxHealth()) {
            ScriptManager::getInstance()->message(MessageCarIntact);
        } else if (car->getMaxHealth() > 0) {
            const int fullPrice = car->repairPrice;
            const int price = fullPrice * (car->getMaxHealth() - car->getHealth()) / car->getMaxHealth();
            if (!player->isRichAsCroesus && price > player->getCash()) {
                ScriptManager::getInstance()->message(MessageNoMoney);
            } else {
                car->onRepairPurchased();
                GSCarRentalMenu* menu = StateMachine::getInstance()->pushState<GSCarRentalMenu>();
                menu->price = price;
                StateMachine::s_isInRepairShop = true;
                menu->setShop(false, GameString());
            }
        }
        break;
    }
    case Weapons:
        AchievementManager::getInstance()->recordShopWeapon(shopId);
        break;
    }
}
