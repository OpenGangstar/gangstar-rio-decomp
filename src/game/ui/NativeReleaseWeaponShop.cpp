// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf {
class FunctionCall;
}

class GSWeaponShopMenu {
public:
    unsigned char unknown_00[0x0c];
    bool unknown_0c;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class T> T *getStateT();
};

class Script {
public:
    enum eType { TYPE_0 };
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

    unsigned char unknown_00[0xe4];
    int unknown_e4;
};

extern bool g_openWithIgm;

void NativeReleaseWeaponShop(const gameswf::FunctionCall &)
{
    if (StateMachine::getInstance()->getStateT<GSWeaponShopMenu>()->unknown_0c) {
        if (!g_openWithIgm) {
            Script *script = ScriptManager::getInstance()->getScriptFromName("CloseShopWeapon", Script::TYPE_0);
            script->run();
            script->update(0);
        }
    } else {
        Script *script = ScriptManager::getInstance()->getScriptFromName("CloseSafeHouseGunRack", Script::TYPE_0);
        script->run();
        script->update(0);
    }
    MenuMgr::getInstance()->EnterShopMenu(false);
    MenuMgr::getInstance()->unknown_e4 = -1;
}
