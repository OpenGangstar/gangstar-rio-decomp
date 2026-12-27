// FLAGS: -fno-strict-aliasing -fsigned-char
class GSWeaponShopMenu {
public:
    void clearSelectedItem();
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class T> T *getStateT();
};

struct Shop {
    unsigned char unknown_00[8];
    int type;
};

struct ShopManager {
    unsigned char unknown_00[16];
    Shop *currentShop;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97008];
    ShopManager *shopManager;
};

namespace gameswf {
struct FunctionCall;
}

void NativeUnselectWeaponShopItem(const gameswf::FunctionCall &)
{
    Shop *shop = Application::s_application->shopManager->currentShop;
    if (shop && shop->type == 1)
        StateMachine::getInstance()->getStateT<GSWeaponShopMenu>()->clearSelectedItem();
}
