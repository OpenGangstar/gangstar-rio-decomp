namespace gameswf {
struct FunctionCall;
}

class Script {
public:
    enum eType { TYPE_0 = 0 };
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
    void EnterShopMenu(bool show);

    unsigned char unknown_00[228];
    int unknown_e4;
};

extern bool g_openWithIgm;

void NativeReleaseRespectShop(const gameswf::FunctionCall &)
{
    if (g_openWithIgm) {
        Script *script = ScriptManager::getInstance()->getScriptFromName("ShopWeaponFromIGM", Script::TYPE_0);
        script->run();
        script->update(0);
    }
    MenuMgr::getInstance()->unknown_e4 = -1;
    MenuMgr::getInstance()->EnterShopMenu(false);
}
