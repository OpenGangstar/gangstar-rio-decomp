// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
namespace gameswf {

class ASValue {
public:
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();

private:
    unsigned char type;
    unsigned char flags;
    union {
        int number[2]; // An unaligned double.
        void *object;
    } value;
};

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

class StringManager {
public:
    const char *getString(const char *section, const char *key) const;
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17ae8];
    StringManager *stringManager;
};

void showTransactionResultDialog(const char *key);

// Asks the player to wait for a purchase, or reports that it could not be started.
void showInAppPurchaseAlertView(bool started)
{
    if (started) {
        gameswf::ASValue message(Application::s_application->stringManager->getString("menu", "waiting_for_server"));
        MenuMgr::getInstance()->inGameMenu->flash->getRootHandle().invokeMethod("showTransactionWaitingDialog", &message, 1);
    } else {
        showTransactionResultDialog("shop_purchase_failed");
    }
}
