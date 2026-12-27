// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// The message box of the cash shop.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
#define GAME_INLINE_STRING_GRAB
#include "../core/StructsRecords.h"

namespace gameswf {

class ASValue {
public:
    ASValue() : type(0), flags(0) {}
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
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

typedef gameswf::RenderFX MenuFlash; // Class inferred from the calls made on it.

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *strings;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    MenuFlash *GetShopsFlash();
};

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash, bool ownsFlash) : flash(flash), ownsFlash(ownsFlash) {}
    virtual ~SpecialFlashLayout()
    {
        if (ownsFlash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool ownsFlash;
};

class CashShopLayout : public SpecialFlashLayout {
public:
    CashShopLayout();
    virtual ~CashShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void NativeBackKeyinBoostShop();
    void inAppShopDisplayedMessage(int title, int message);
};

// Shows a message box; -1 stands for no text.
void CashShopLayout::inAppShopDisplayedMessage(int title, int message)
{
    gameswf::ASValue arguments[2];
    const String titleText(title == -1 ? "" : Application::s_application->strings->getString(title));
    arguments[0] = gameswf::ASValue(titleText.data());
    const String messageText(message == -1 ? "" : Application::s_application->strings->getString(message));
    arguments[1] = gameswf::ASValue(messageText.data());
    flash->getRootHandle().invokeMethod("menuIAPShowMessage", arguments, 2);
}

// The library keeps a shared copy of the string assignment. Emitting it here gives the release of a
// string a second caller, as in retail, which decides the operand order of the test at +0x15c.
namespace std {
template basic_string<char, char_traits<char>, GameAllocator<char> > &
basic_string<char, char_traits<char>, GameAllocator<char> >::assign(const basic_string &other);
}
