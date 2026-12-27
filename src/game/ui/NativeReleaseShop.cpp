// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf { struct FunctionCall; }

template<class T> class GameAllocator {
};

namespace std {

template<class T, class Allocator> class vector {
    T *first;
    T *last;
    T *endOfStorage;
};

}

struct CustomItem {
    unsigned char unknown_00[24];
    int id;
};

struct CustomLists {
    std::vector<CustomItem, GameAllocator<CustomItem> > lists[5];
};

class PlayerCustoms {
public:
    void UnEquipCustomList(std::vector<CustomItem, GameAllocator<CustomItem> > &items);
    void RevertPrevisualize(int slot);
    void Equip(CustomItem *item);
    void CopyFrom(PlayerCustoms &other);

    CustomItem *getEquipped(int slot) const { return equipped[slot]; }

    unsigned char unknown_00[16];
    CustomItem *equipped[3];
    unsigned char unknown_1c[20];
    CustomLists *lists;
};

class Player {
public:
    PlayerCustoms *getCustoms() const;

    static Player *s_player;

unsigned char unknown_00[1660];
int level;; // name inferred from the tracking call
};

struct ShopScene {
    unsigned char unknown_00[12];
    Player *player;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void EnterShopMenu(bool enter);

unsigned char unknown_00[20];
ShopScene *shopScene;;
unsigned char unknown_18[204];
int currentShop;;
};

class Script {
public:
    enum eType { UNKNOWN_0 };

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

namespace glot {

class TrackingManager {
public:
    static TrackingManager *GetInstance();
    void trackCustomPurchase(int item, int level); // unnamed in retail, name inferred
};

}

extern bool g_openWithIgm;

inline void runScript(const char *name)
{
    Script *script = ScriptManager::getInstance()->getScriptFromName(name, Script::UNKNOWN_0);
    script->run();
    script->update(0);
}

void NativeReleaseShop(const gameswf::FunctionCall &)
{
    Player *model = MenuMgr::getInstance()->shopScene->player;
    if (model) {
        PlayerCustoms *customs = model->getCustoms();
        CustomItem *top = Player::s_player->getCustoms()->getEquipped(0);
        CustomItem *bottom = Player::s_player->getCustoms()->getEquipped(1);
        CustomItem *shoes = Player::s_player->getCustoms()->getEquipped(2);
        PlayerCustoms *owned = Player::s_player->getCustoms();
        owned->UnEquipCustomList(owned->lists->lists[2]);
        owned->UnEquipCustomList(owned->lists->lists[3]);
        owned->UnEquipCustomList(owned->lists->lists[4]);
        if (!customs->equipped[0]) {
            customs->RevertPrevisualize(0);
            customs->Equip(top);
        }
        if (!customs->equipped[1]) {
            customs->RevertPrevisualize(1);
            customs->Equip(bottom);
        }
        if (!customs->equipped[2]) {
            customs->RevertPrevisualize(2);
            customs->Equip(shoes);
        }
        if (top != customs->getEquipped(0))
            glot::TrackingManager::GetInstance()->trackCustomPurchase(customs->equipped[0]->id,
                                                                      Player::s_player->level + 1);
        if (bottom != customs->getEquipped(1))
            glot::TrackingManager::GetInstance()->trackCustomPurchase(customs->equipped[1]->id,
                                                                      Player::s_player->level + 1);
        if (shoes != customs->getEquipped(2))
            glot::TrackingManager::GetInstance()->trackCustomPurchase(customs->equipped[2]->id,
                                                                      Player::s_player->level + 1);
        Player::s_player->getCustoms()->CopyFrom(*customs);
    }
    if (!g_openWithIgm)
        runScript("CloseShopClothes");
    else
        runScript("CloseShopClothesFromIGM");
    MenuMgr::getInstance()->currentShop = -1;
    MenuMgr::getInstance()->EnterShopMenu(false);
}
