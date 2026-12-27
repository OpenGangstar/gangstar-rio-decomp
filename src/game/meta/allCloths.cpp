// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class ShopItemManager {
public:
    void UnlockAllCloths();
    void BuyAllCloths();
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17aec];
    ShopItemManager *shopItemManager;
};

// Debug command: unlocks and buys every piece of clothing.
void allCloths(bool)
{
    Application::s_application->shopItemManager->UnlockAllCloths();
    Application::s_application->shopItemManager->BuyAllCloths();
}
