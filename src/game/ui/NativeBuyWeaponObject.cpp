// FLAGS: -fno-strict-aliasing
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);


namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(TYPE_BOOL), flags(0) { data.boolean = value; }
    explicit ASValue(double value) : type(TYPE_NUMBER), flags(0) { memcpy(data.number, &value, sizeof(value)); }
    explicit ASValue(int value) : type(TYPE_NUMBER), flags(0)
    {
        double number = value;
        memcpy(data.number, &number, sizeof(number));
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    bool toBool() const;
    double toNumber() const;
    int toInt() const { return static_cast<int>(toNumber()); }

private:
    enum { TYPE_BOOL = 1, TYPE_NUMBER = 2 };

    unsigned char type;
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

class Player {
public:
    static Player *s_player;
};

class CommonShop {
public:
    virtual ~CommonShop();
    virtual bool Buy(int item, Player *player);
};

class ShopItemManager {
public:
    void Equip(int item, Player *player);
};

class ShopManager {
public:
    unsigned char unknown_00[16];
    CommonShop *weaponShop;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97004];
    ShopItemManager *shopItemManager;
    ShopManager *shopManager;
};

void NativeBuyWeaponObject(const gameswf::FunctionCall &call)
{
    int item = call.arg(0).toInt();
    Player *player = Player::s_player;
    if (Application::s_application->shopManager->weaponShop->Buy(item, player))
        Application::s_application->shopItemManager->Equip(item, player);
}
