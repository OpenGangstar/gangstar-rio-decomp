// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

class ASValue {
public:
    ASValue(int value) : type(NUMBER), flags(0)
    {
        double number = value;
        __builtin_memcpy(data.number, &number, sizeof number);
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
        void *object;
    } data;
};

struct FunctionCall {
    ASValue *result;
};

}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xc8];
    bool unknown_c8;
    unsigned char unknown_c9[0xe4 - 0xc9];
    int shopToOpen;
};

void NativeShopFromIGMToOpen(const gameswf::FunctionCall &call)
{
    int shop = MenuMgr::getInstance()->shopToOpen == -1 ? 4 : MenuMgr::getInstance()->shopToOpen;
    MenuMgr::getInstance()->unknown_c8 = false;
    *call.result = gameswf::ASValue(shop);
}
