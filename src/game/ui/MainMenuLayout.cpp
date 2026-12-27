// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

int exchangeAndAdd(int *value, int change); // unnamed in retail

namespace std {

template<class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template<class T> struct char_traits;

// The parts of the reference-counted libstdc++ string that this file uses.
template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    basic_string(const C *text, const Allocator &allocator = Allocator());
    ~basic_string() { (reinterpret_cast<_Rep *>(text) - 1)->_M_dispose(Allocator()); }
    const C *c_str() const { return text; }

private:
    C *text;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

}

namespace gameswf {

struct PlayerContext;
class Character;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(double number) : type(NUMBER), flags(0) { __builtin_memcpy(value.number, &number, sizeof number); }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        int number[2]; // A double without its alignment.
        void *object;
    } value;
};

// The size and the character buffer follow from the retail stack frame.
class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);
    void setMember(const char *name, const ASValue &value);
    bool isVisible() const;

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
    CharacterHandle find(const char *path, CharacterHandle parent);
    void preloadGlyphs(CharacterHandle character);
};

}

class MenuFlash : public gameswf::RenderFX {
public:
    MenuFlash(const char *name, const char *file);

private:
    unsigned char unknown_000[280];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

unsigned char unknown_00[188];
bool boxClosed;; // both box names inferred
int boxAnswer;;
unsigned char unknown_c4[52];
bool unknown_f8;;
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    void Quit();

    unsigned char unknown_00[97000];
    StringManager *strings;
};

class StateBase;

class GSBlockingReviewPopup {
public:
    GSBlockingReviewPopup();

    void *unknown_00;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    void _pushState(StateBase *state);

    template<class T> T *pushState()
    {
        T *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) T();
        _pushState(reinterpret_cast<StateBase *>(state));
        return state;
    }
};

void RescaleForIPhone5(std::string file, MenuFlash *flash);

extern bool gIsIPhone5;
extern const char *str_Main_;
extern int s_PopupReviewShowed;
extern bool IsPopupShow;

// Owns a Flash movie that is drawn over the game.
class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash) : flash(flash), ownsFlash(true) {}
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

class MainMenuLayout : public SpecialFlashLayout {
public:
    MainMenuLayout();
    virtual ~MainMenuLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void showReviewPopup2();
    void hideReviewPopup2();
    void showPopDisclaimer();
    void showAlert(int textId);
    bool isAlertVisible();
    void showLoading(bool show);
    void showUpdateMessage();
    bool isUpdateMessage();
    void ResetUpdateMessage();
    void popConfirmScreen();
    void ApplyParallax(int x, int y);

private:
    bool updateMessage;
};

MainMenuLayout::~MainMenuLayout()
{
    gameswf::clearFonts(0);
    gameswf::clearGlyphTextureCaches(0);
}

void MainMenuLayout::showReviewPopup2()
{
    flash->getRootHandle().invokeMethod("show_ReviewPopup2", 0, 0);
    s_PopupReviewShowed = 1;
}

void MainMenuLayout::hideReviewPopup2()
{
    flash->getRootHandle().invokeMethod("hide_ReviewPopup2", 0, 0);
    s_PopupReviewShowed = 0;
}

void MainMenuLayout::showPopDisclaimer()
{
    flash->getRootHandle().invokeMethod("show_PopupDisclaimer", 0, 0);
}

void MainMenuLayout::showAlert(int textId)
{
    std::string text(Application::s_application->strings->getString(textId));
    gameswf::ASValue arguments[2] = { gameswf::ASValue(text.c_str()), gameswf::ASValue(0.0) };
    flash->getRootHandle().invokeMethod("alert", arguments, 2);
}

bool MainMenuLayout::isAlertVisible()
{
    return flash->find("menu_confirm", gameswf::CharacterHandle(0)).isVisible();
}

void MainMenuLayout::showLoading(bool)
{
}

void MainMenuLayout::showUpdateMessage()
{
    updateMessage = true;
    std::string text(Application::s_application->strings->getString(16390));
    gameswf::ASValue arguments[2] = { gameswf::ASValue(text.c_str()), gameswf::ASValue(0.0) };
    flash->getRootHandle().invokeMethod("confirm", arguments, 2);
}

bool MainMenuLayout::isUpdateMessage()
{
    return updateMessage;
}

void MainMenuLayout::ResetUpdateMessage()
{
    updateMessage = false;
}

void MainMenuLayout::Update(int elapsed)
{
    SpecialFlashLayout::Update(elapsed);
    MenuMgr *menu = MenuMgr::getInstance();
    if (!menu->boxClosed)
        return;
    if (s_PopupReviewShowed) {
        StateMachine::getInstance()->pushState<GSBlockingReviewPopup>();
        IsPopupShow = false;
        return;
    }
    if (menu->boxAnswer == 2)
        Application::s_application->Quit();
    menu->boxClosed = false;
    menu->boxAnswer = 0;
    menu->unknown_f8 = false;
}

void MainMenuLayout::popConfirmScreen()
{
    if (s_PopupReviewShowed == 1)
        flash->getRootHandle().invokeMethod("release_device_btn_back_review", 0, 0);
    else
        flash->getRootHandle().invokeMethod("release_device_btn_back", 0, 0);
    MenuMgr::getInstance()->unknown_f8 = true;
}

void MainMenuLayout::Render()
{
    SpecialFlashLayout::Render();
}

void MainMenuLayout::ApplyParallax(int x, int y)
{
    gameswf::ASValue arguments[2] = { gameswf::ASValue(static_cast<double>(y)),
                                      gameswf::ASValue(static_cast<double>(x)) };
    flash->getRootHandle().invokeMethod("apply_parralax", arguments, 2);
}
