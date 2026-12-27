// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

struct ASValue {
    ASValue(bool value) : type(1), flags(0), boolean(value) {}
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

    unsigned char type;
    unsigned char flags;
    bool boolean __attribute__((aligned(4)));
    unsigned char unknown_05[7];
};

struct FunctionCall {
    ASValue *result;
};

}

class GSWeaponShopMenu {
public:
    void clearSelectedItem();

    unsigned char unknown_00[12];
    bool isWeaponShop;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class T> T *getStateT();
};

void NativeGetIsWeaponShop(const gameswf::FunctionCall &call)
{
    GSWeaponShopMenu *menu = StateMachine::getInstance()->getStateT<GSWeaponShopMenu>();
    *call.result = gameswf::ASValue(menu->isWeaponShop);
    menu->clearSelectedItem();
}
