// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Differs from retail only in the order of the three unlikely blocks at the end (18 of 126 words).
// Partial layouts; members named unknown_ and most other member names are inferred.
namespace glf {
int AndroidGetWifiState();
}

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

}

class Timer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual unsigned int getTime();
};

class Device {
public:
    Timer *getTimer() const { return timer; }

private:
    unsigned char unknown_00[28];
    Timer *timer;
};

struct RespectStore {
    bool refreshing;
    unsigned char unknown_04[8];
    int state; // Negative values are errors; values above 2 mean ready.
};

class Application {
public:
    static Application *s_application;
    unsigned int getTime() const { return device->getTimer()->getTime(); }
    RespectStore *getRespectStore() const { return respectStore; }

private:
    unsigned char unknown_00000[96956];
    Device *device;
    unsigned char unknown_17ac0[60];
    RespectStore *respectStore;
};

extern int InitIAP;
extern bool g_shopAlreadyInitializing;
extern bool g_shopShouldBeRefreshed;
extern unsigned int g_shopLastRefreshTime;

void InAppShopDisplayedMessage(int text);

enum {
    TEXT_SHOP_UNAVAILABLE = 4426, // Meanings inferred from the conditions.
    TEXT_NO_CONNECTION = 4427,
    REFRESH_INTERVAL = 3600000
};

void NativeCheckRespectStoreState(const gameswf::FunctionCall &call)
{
    RespectStore *const store = Application::s_application->getRespectStore();
    if (!g_shopAlreadyInitializing || g_shopShouldBeRefreshed ||
        Application::s_application->getTime() - g_shopLastRefreshTime >= REFRESH_INTERVAL) {
        store->refreshing = true;
        g_shopAlreadyInitializing = true;
        g_shopShouldBeRefreshed = false;
        g_shopLastRefreshTime = Application::s_application->getTime();
        if (__builtin_expect(InitIAP == 0, true))
            InAppShopDisplayedMessage(TEXT_SHOP_UNAVAILABLE);
        else if (glf::AndroidGetWifiState() == 0)
            InAppShopDisplayedMessage(TEXT_NO_CONNECTION);
        *call.result = gameswf::ASValue(false);
    } else {
        if (store->state == -2)
            InAppShopDisplayedMessage(TEXT_NO_CONNECTION);
        else if (store->state == -3)
            InAppShopDisplayedMessage(TEXT_NO_CONNECTION);
        else if (store->state <= 2 && InitIAP == 0)
            InAppShopDisplayedMessage(TEXT_SHOP_UNAVAILABLE);
        *call.result = gameswf::ASValue(store->state > 2);
    }
}
