// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace gameswf {
class ASValue {
public:
    ASValue(double value) : type(NUMBER), unknown_01(0)
    {
        __builtin_memcpy(number, &value, sizeof(number));
    }
    ~ASValue() { dropRefs(); }
    void operator=(const ASValue &other);
    void dropRefs();

private:
    enum { NUMBER = 2 };
    unsigned char type;
    unsigned char unknown_01;
    int number[2]; // a double stored with four-byte alignment
};

class FunctionCall {
public:
    ASValue *result;
};
}

struct Shop {
    unsigned char unknown_00[8];
    int type; // +0x08
};

struct ShopHolder {
    unsigned char unknown_00[0x10];
    Shop *shop; // +0x10
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17af0];
    ShopHolder *shopHolder; // meaning inferred from this caller only
};

extern bool g_openWithIgm;

void NativeGetShopType(const gameswf::FunctionCall &call)
{
    Shop *shop = Application::s_application->shopHolder->shop;
    if (shop && !g_openWithIgm)
        *call.result = gameswf::ASValue((double)shop->type);
    else if (g_openWithIgm)
        *call.result = gameswf::ASValue(0.0);
}
