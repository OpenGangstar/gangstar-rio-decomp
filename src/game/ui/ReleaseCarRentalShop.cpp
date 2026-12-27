// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf { struct FunctionCall; }

class Script {
public:
    enum eType { STORY = 0 }; // enumerator name is uncertain

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void EnterShopMenu(bool enter);
    void clearCurrentShop() { currentShop = -1; }

private:
    unsigned char unknown_00[228];
    int currentShop; // name inferred from use
};

extern bool g_openWithIgm;

void ReleaseCarRentalShop(const gameswf::FunctionCall &)
{
    if (!g_openWithIgm) {
        Script *script = ScriptManager::getInstance()->getScriptFromName("CloseShopCarRental", Script::STORY);
        script->run();
        script->update(0);
    } else {
        Script *script = ScriptManager::getInstance()->getScriptFromName("CloseShopCarRentalFromIGM", Script::STORY);
        script->run();
        script->update(0);
    }
    MenuMgr::getInstance()->clearCurrentShop();
    MenuMgr::getInstance()->EnterShopMenu(false);
}
