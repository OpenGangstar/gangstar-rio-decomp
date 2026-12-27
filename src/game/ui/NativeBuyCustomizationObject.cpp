// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(TYPE_BOOL), flags(0) { data.boolean = value; }
    explicit ASValue(double value) : type(TYPE_NUMBER), flags(0) { memcpy(data.number, &value, sizeof value); }
    explicit ASValue(int value) : type(TYPE_NUMBER), flags(0)
    {
        double number = value;
        memcpy(data.number, &number, sizeof number);
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    double toNumber() const;
    int toInt() const { return static_cast<int>(toNumber()); }

private:
    enum { TYPE_BOOL = 1, TYPE_NUMBER = 2 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // an unaligned double
        void *object;
    } data;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return (*stack)[firstArgument + index]; }

    ASValue *result;
    void *thisPointer;
    void *environment;
    ASValue **stack;
    int argumentCount;
    int firstArgument;
};

}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[10];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    // Retail keeps this function without a name.
    vox::EmitterHandle play(const char *name);
};

class Player {
public:
    static Player *s_player;
};

class CommonShop {
public:
    virtual ~CommonShop();
    virtual bool Buy(int item, Player *player);
};

class ShopManager {
public:
    unsigned char unknown_00[16];
    CommonShop *customizationShop;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97008];
    ShopManager *shopManager;
};

void NativeBuyCustomizationObject(const gameswf::FunctionCall &call)
{
    CommonShop *shop = Application::s_application->shopManager->customizationShop;
    Player *player = Player::s_player;
    shop->Buy(call.arg(0).toInt(), player);
    SoundManager::getInstance()->play("menu_buy");
}
