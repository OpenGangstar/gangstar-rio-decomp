// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glf {
class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

namespace gameswf {

struct ASValue {
    double toNumber() const;
    unsigned char unknown_00[12];
};

struct ASEnvironment {
    ASValue *stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    ASEnvironment *environment;
    int argumentCount;
    int firstArgument;
};

}

class Player {
public:
    static Player *s_player;
};

class InGameTextLayout {
public:
    void showTutorial(int title, int text, int unknown);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
};

class Shop {
public:
    virtual ~Shop();
    virtual void buy(int item, Player *player);
};

struct ShopManager {
    unsigned char unknown_00[16];
    Shop *currentShop;
};

class Application {
public:
    bool getPowerAConnected();

    static Application *s_application;

    unsigned char unknown_00000[97008];
    ShopManager *shopManager;
};

class GSCarRentalMenu {
public:
    static bool s_tutoCarRental;
};

extern bool isFlagPowerAOnNatives;

void NativeRentCar(const gameswf::FunctionCall &call)
{
    int item = static_cast<int>(call.arg(0).toNumber());
    Application::s_application->shopManager->currentShop->buy(item, Player::s_player);
    if (!GSCarRentalMenu::s_tutoCarRental) {
        if (MenuMgr::getInstance()->textLayout) {
            // The text depends on the controls of the device.
            if (Application::s_application->getPowerAConnected()) {
                MenuMgr::getInstance()->textLayout->showTutorial(12580, 12929, 0);
            } else if (!isFlagPowerAOnNatives) {
                if (glf::App::GetInstance()->isXperia())
                    MenuMgr::getInstance()->textLayout->showTutorial(12580, 12901, 0);
                else
                    MenuMgr::getInstance()->textLayout->showTutorial(12580, 12581, 0);
            }
            isFlagPowerAOnNatives = false;
        }
        GSCarRentalMenu::s_tutoCarRental = true;
    }
}
