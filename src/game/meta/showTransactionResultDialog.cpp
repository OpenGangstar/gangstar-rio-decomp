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
    int unknown_04[2];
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

class StringManager {
public:
    const char *getString(const char *sheet, const char *name) const;
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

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

void dismissInAppPurchaseAlertView();

// Shows a message and an OK button when a purchase ends.
void showTransactionResultDialog(const char *message)
{
    dismissInAppPurchaseAlertView();
    StringManager *strings = Application::s_application->strings;
    gameswf::ASValue arguments[] = {strings->getString("menu", message), strings->getString("menu", "sk_ok")};
    MenuMgr::getInstance()->inGameMenu->flash->getRootHandle().invokeMethod("showTransactionResultDialog", arguments, 2);
}
