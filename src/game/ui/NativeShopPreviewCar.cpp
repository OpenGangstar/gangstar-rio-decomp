// FLAGS: -fno-strict-aliasing
namespace gameswf {

class ASValue;
class ASObject;

class ASValue {
public:
    ASValue(bool value) : type(1), flags(0) { data.boolean = value; }
    ASValue(double value) : type(2), flags(0) { data.number = value; }
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *text);
    double toNumber() const;
    void dropRefs();
    ASObject *toObject() const { return type == 5 ? data.object : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        double number;
        ASObject *object;
    } __attribute__((packed, aligned(4))) data;
};

// Only the value stack is known here.
struct ASEnvironment {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->values[firstArgument - index]; }

    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *environment;
    int argumentCount;  // unverified
    int firstArgument;
};

}

class Player;

struct ShopItem {
    int unknown_00;
    int nameId;
    int price;
};

class ShopItemManager {
public:
    void ClearPreview(int index);
    void Preview(int index, Player *player);
    int getName(int index);
    ShopItem *getShopItem(int index);
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int GetLevelThatUnlockCarRentalItem(int nameId) const;
    int getReputation(int level) const;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void SaveDataForBestCheat(int reputation, int price);
};

class IAnimator {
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
    virtual void unknown_34(int);
};

struct PreviewSlot {
    unsigned char unknown_00[28];
    IAnimator *preview;
};

struct PreviewManager {
    unsigned char unknown_00[16];
    PreviewSlot *slot;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97004];
    ShopItemManager *shopItemManager;
    PreviewManager *previewManager;  // name inferred
};

void NativeShopPreviewCar(const gameswf::FunctionCall &call)
{
    int index = int(call.arg(0).toNumber());
    ShopItemManager *shop = Application::s_application->shopItemManager;
    shop->ClearPreview(index);

    PreviewSlot *slot = Application::s_application->previewManager->slot;
    if (slot->preview)
        slot->preview->unknown_34(0);
    slot->preview = 0;
    shop->Preview(index, 0);

    int level = StoryManager::getInstance()->GetLevelThatUnlockCarRentalItem(shop->getName(index));
    int reputation = StoryManager::getInstance()->getReputation(level);
    int price = shop->getShopItem(index)->price;
    MenuMgr::getInstance()->SaveDataForBestCheat(reputation, price);
}
