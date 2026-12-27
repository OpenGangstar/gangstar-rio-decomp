// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Members without a retail symbol are named after their use.
namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(BOOLEAN), flags(0) { data.boolean = value; }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    enum Type { BOOLEAN = 1 };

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

} // namespace gameswf

namespace glf {
int AndroidGetWifiState();
}

class Clock {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual unsigned int getTime();
};

struct Device {
    int unknown_00[7];
    Clock *clock;
};

struct CashStore {
    bool isInitializing;
    int unknown_04[2];
    int state;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
    int unknown_17ac0[15];
    CashStore *cashStore;
};

void InAppShopDisplayedMessage(int text);

extern int InitIAP;
extern bool g_shopAlreadyInitializing;
extern bool g_shopShouldBeRefreshed;
extern unsigned int g_shopLastRefreshTime;

// Not matching: retail compares the two offline states separately and places the network test last; 54 of 126 words
// differ.
// Tells the menu whether the store is ready, and refreshes the store at most once an hour.
void NativeCheckCashStoreState(const gameswf::FunctionCall &call)
{
    CashStore *const store = Application::s_application->cashStore;
    if (!g_shopAlreadyInitializing || g_shopShouldBeRefreshed ||
        Application::s_application->device->clock->getTime() - g_shopLastRefreshTime >= 3600000) {
        store->isInitializing = true;
        g_shopAlreadyInitializing = true;
        g_shopShouldBeRefreshed = false;
        g_shopLastRefreshTime = Application::s_application->device->clock->getTime();
        if (InitIAP != 0) {
            if (glf::AndroidGetWifiState() == 0)
                InAppShopDisplayedMessage(4427);
        } else {
            InAppShopDisplayedMessage(4426);
        }
        *call.result = gameswf::ASValue(false);
    } else {
        const int state = store->state;
        if (state == -2 || state == -3)
            InAppShopDisplayedMessage(4427);
        else if (state <= 2 && InitIAP == 0)
            InAppShopDisplayedMessage(4426);
        *call.result = gameswf::ASValue(store->state > 2);
    }
}
