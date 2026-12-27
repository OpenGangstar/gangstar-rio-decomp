// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

// Partial layout of a 12-byte script value.
class ASValue {
public:
    double toNumber() const;
    bool toBool() const;

private:
    int unknown_00[3];
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

// Partial layout. The names of the two members are uncertain.
class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xe4];
    int requested_shop;     // +0xe4
    bool is_shop_requested; // +0xe8
};

void NativeSwitchShopFromIGM(int shop)
{
    MenuMgr::getInstance()->requested_shop = shop;
    MenuMgr::getInstance()->is_shop_requested = true;
}

void NativeSwitchShopFromIGM(const gameswf::FunctionCall &call)
{
    NativeSwitchShopFromIGM(static_cast<int>(call.arg(0).toNumber()));
}
