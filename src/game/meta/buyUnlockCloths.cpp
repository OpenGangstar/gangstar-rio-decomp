// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class ShopItemManager {
public:
    void UnlockAllCloths();
};

class Application {
public:
    static Application *s_application;

    char unknown_0[0x17aec];
    ShopItemManager *shopItemManager;
};

void buyUnlockCloths(bool)
{
    Application::s_application->shopItemManager->UnlockAllCloths();
}
