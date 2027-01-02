// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
namespace gameswf {

class ASValue;

class CharacterHandle {
public:
    ~CharacterHandle();
    // Retail schedules the calls as for a function with a result; its type is inferred.
    int invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    unsigned char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};

}

// Partial layout; the class and its members are inferred.
struct MenuFlash {
    int unknown_00;
    gameswf::RenderFX *flash;
};

// Partial layout.
class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0x18];
    MenuFlash *inGameMenu;
};

// Hides the message that asks the player to wait for a purchase.
void dismissInAppPurchaseAlertView()
{
    MenuMgr::getInstance()->inGameMenu->flash->getRootHandle().invokeMethod("hideTransactionWaitingDialog", 0, 0);
}
