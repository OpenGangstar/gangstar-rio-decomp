// FLAGS: -fno-strict-aliasing

namespace gameswf {
struct FunctionCall;
}

// The concrete type of the preview object is unknown; only the call through
// vtable offset 0x34 is observed.
class ShopPreview {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34(int value);
};

class Shop {
public:
    void unselect()
    {
        if (selected)
            selected->unknown_34(0);
        selected = 0;
    }

    unsigned char unknown_00[28];
    ShopPreview *selected;
};

class ShopOwner {
public:
    unsigned char unknown_00[16];
    Shop *shop;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17af0];
    ShopOwner *shopOwner;
};

void NativeUnselectShopItem(const gameswf::FunctionCall &)
{
    Shop *shop = Application::s_application->shopOwner->shop;
    if (shop)
        shop->unselect();
}
