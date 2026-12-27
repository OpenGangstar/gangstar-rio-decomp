// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Members without a retail symbol are named after their use.
#include <stddef.h>

namespace gameswf {
struct FunctionCall;
}

void *CustomAlloc(unsigned int size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {
template <class Char> struct char_traits;

// The parts of the copy-on-write string that are used here.
template <class Char, class Traits, class Allocator> class basic_string {
public:
    basic_string(const Char *text, const Allocator &allocator = Allocator());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }

private:
    struct _Rep {
        void _M_dispose(const Allocator &allocator);

        size_t length;
        size_t capacity;
        int references;
    };

    Char *data;
};
} // namespace std

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class StateBase {
public:
    virtual ~StateBase();
};

class GSCustomShopMenu : public StateBase {
public:
    GSCustomShopMenu();
    void setShop(bool fromMenu, const GameString &name);

private:
    int unknown_04[21];
};

class GSWeaponShopMenu : public StateBase {
public:
    GSWeaponShopMenu();
    void setShop(bool fromMenu, const GameString &name);

private:
    int unknown_04[13];
};

class GSCarRentalMenu : public StateBase {
public:
    GSCarRentalMenu();
    void setShop(bool fromMenu, const GameString &name);

private:
    int unknown_04[9];
};

class GSRespectShopMenu : public StateBase {
public:
    GSRespectShopMenu();

private:
    int unknown_04;
};

class GSCashShopMenu : public StateBase {
public:
    GSCashShopMenu();

private:
    int unknown_04[7];
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State> State *pushState()
    {
        State *const state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) State;
        _pushState(state);
        return state;
    }

private:
    void _pushState(StateBase *state);
};

class MenuMgr {
public:
    enum Shop { SHOP_CLOTHES, SHOP_WEAPONS, SHOP_VEHICLES, SHOP_RESPECT };

    static MenuMgr *getInstance();
    void EnterShopMenu(bool show);

    int unknown_00[57];
    int shopToOpen; // 0xe4
};

extern bool g_openWithIgm;

void NativeOpenShopFromIGM(const gameswf::FunctionCall &)
{
    g_openWithIgm = true;
    MenuMgr::getInstance()->EnterShopMenu(true);
    switch (MenuMgr::getInstance()->shopToOpen) {
    case MenuMgr::SHOP_WEAPONS:
        StateMachine::getInstance()->pushState<GSWeaponShopMenu>()->setShop(true, "IGM_WeaponShop");
        break;
    case MenuMgr::SHOP_CLOTHES:
        StateMachine::getInstance()->pushState<GSCustomShopMenu>()->setShop(true, "IGM_ClothShop");
        break;
    case MenuMgr::SHOP_VEHICLES:
        StateMachine::getInstance()->pushState<GSCarRentalMenu>()->setShop(true, "IGM_VehicleShop");
        break;
    case MenuMgr::SHOP_RESPECT:
        StateMachine::getInstance()->pushState<GSRespectShopMenu>();
        // The cash shop goes on top of the respect shop.
    default:
        StateMachine::getInstance()->pushState<GSCashShopMenu>();
        break;
    }
}
