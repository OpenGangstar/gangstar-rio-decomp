// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include <stddef.h>

void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

extern "C" size_t strlen(const char *text);
void CustomFree(void *pointer, int hint);
int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
class allocator {
};

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static size_t _S_empty_rep_storage[];

        void dispose(const Alloc &)
        {
            // Retail compares the two addresses as integers.
            if (__builtin_expect(reinterpret_cast<size_t>(this) != reinterpret_cast<size_t>(&_S_empty_rep_storage), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        size_t length;
        size_t capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { rep()->dispose(Alloc()); }
    basic_string &operator=(const Char *text);
    basic_string &operator+=(const Char *text);
    const Char *c_str() const { return data; }
    bool empty() const { return rep()->length == 0; }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

// The general string releases its storage out of line.
template <>
void string::_Rep::dispose(const allocator<char> &allocator);

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class App {
public:
    static App *GetInstance();
};

}

namespace gameswf {

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue() : type(UNDEFINED), flags(0) {}
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(double number) { flags = 0; type = NUMBER; setDouble(number); }
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ~ASValue() { dropRefs(); }
    void dropRefs();
    void setString(const char *text);
    void setDouble(double number) { __builtin_memcpy(value.number, &number, sizeof number); }

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        int number[2]; // An unaligned double.
        void *object;
    } value;
};

// The size and the character buffer follow from the retail stack frame.
class Character;

class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    bool isVisible() const;
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class PlayerContext;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
    CharacterHandle find(const char *name, CharacterHandle parent);
};

}

class MenuFlash : public gameswf::RenderFX {
public:
    MenuFlash(const char *name, const char *file);

private:
    unsigned char unknown_000[280];
};

class StringManager {
public:
    const char *getString(int id) const;
    const char *formatAmount(int amount, bool unknown_0, bool unknown_1) const;
};

class Timer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime();
};

class Device {
public:
    unsigned char unknown_00[0x1c];
    Timer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
    unsigned char unknown_17ac0[0x28];
    StringManager *strings;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xb6];
    bool unknown_b6;
    unsigned char unknown_b7[0xde - 0xb7];
    bool review_popup_pending;
    bool review_popup_requested;
    unsigned char unknown_e0[0xf8 - 0xe0];
    bool unknown_f8;
};

class StateBase {
public:
    virtual ~StateBase();
    virtual const glf::Rtti *GetRtti() const;

    bool isKindOf(const glf::Rtti *kind) const
    {
        for (const glf::Rtti *rtti = GetRtti(); rtti != NULL; rtti = rtti->parent) {
            if (rtti == kind)
                return true;
        }
        return false;
    }
};

class GSBlockingReviewPopup : public StateBase {
public:
    GSBlockingReviewPopup();
};

class GSBlockingTutorial : public StateBase {
public:
    GSBlockingTutorial();
};

class GSFailure : public StateBase {
public:
    static const glf::Rtti sRtti;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    void _pushState(StateBase *state);

    template <typename State>
    void pushState()
    {
        _pushState(new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) State());
    }

    size_t depth() const { return states_end - states_begin; }
    StateBase *currentState() const { return depth() > 0 ? states_end[-1] : NULL; }

    static bool s_isInInGameMenu;
    static bool s_isInMainMenu;
    static bool s_isInShopMenu;

private:
    unsigned char unknown_00[16];
    StateBase **states_begin;
    StateBase **states_end;
};

class GS3DStuff {
public:
    static bool isInGame();
};

class GSFailSkipMenu {
public:
    static void update();
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int unknown_67c;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int getMaxWavesSucceeded() const;
    int getBestWavesSurvived() const;

    unsigned int flags;
};

class Radio {
public:
    void hideRadio();
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[164];
    Radio *radio;
};

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[11];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name, int unknown); // Unnamed in retail.
};

class AchievementManager {
public:
    struct Achievement {
        int unknown_00;
        int points;
        unsigned char unknown_08[12];
        int description;
        int title;
    };
};

namespace Structs {
struct Mission {
    unsigned char unknown_00[8];
    int subtitle;
    unsigned char unknown_0c[0x24];
    int title;
};
}

extern bool isSlideChange;
extern bool isKeyEnabled;
extern bool XPERIAisSTU;
extern int keyReleased_CtoF;
extern bool IsPopupShow;
extern int s_PopupReviewShowed;

extern bool gIsIPhone5;

void RescaleForIPhone5(std::string file, MenuFlash *flash);

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash_) : flash(flash_), owns_flash(true), paused(false) {}
    virtual ~SpecialFlashLayout()
    {
        if (owns_flash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool owns_flash;
    bool paused;
};

static unsigned int getNow();
class InGameTextLayout : public SpecialFlashLayout {
public:
    InGameTextLayout();
    virtual ~InGameTextLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void showXtraMissionComplete(bool shown, const Structs::Mission *mission);
    bool showXtraMissionComplete();
    void setNewObjective(int text, int duration);
    void setMissionComplete(int text, int duration);
    void setXtraMissionComplete(int title, int subtitle, int duration);
    void setXtraMissionCompleteSurvival();
    void setBigMessage(const char *text, int duration);
    void setObjective(int text, int duration);
    void setMissionTitle(int text);
    void setCarName(int text);
    void setTimer(bool shown, int minutes, int seconds, int hundredths);
    void setWarning(int text);
    void setRaceTimer(const char *text);
    void setReputationGainTextLong(const char *text);
    void setReputationGainTextShort(const char *text);
    void setRacePosition(const char *text);
    void setLoadingCinematic(int text);
    void setInGameTextDialog(int text);
    void setInGameTextSpeaker(int text);
    void setInGameTextStunt(int text);
    void setlevelUp(const char *text);
    void showTutorial(int title, int text, int blocking);
    void showSniper(bool shown, int type);
    void showConfirmBox(int text);
    void showBribeBox(int text, int amount);
    void showAchievementCompleted(const AchievementManager::Achievement *achievement);
    void closeTutorial();
    void showReviewPopup();
    void hideReviewPopup();
    void setDebugText(GameString text);
    void pause();
    void resume();
    void clearAllText();
    void showFailBox(const char *text);
    void showMissionSkipBox(const char *text);

private:
    // Positions of the texts in the Flash movie.
    enum TextType {
        CAR_NAME = 0,
        MISSION_COMPLETE = 1,
        OBJECTIVE = 2,
        MISSION_TITLE = 3,
        NEW_OBJECTIVE = 4,
        LEVEL_UP = 6,
        WARNING = 7,
        RACE_POSITION = 8,
        LOADING_CINEMATIC = 9,
        DIALOG = 10,
        REPUTATION_GAIN_LONG = 11,
        SPEAKER = 12,
        FAIL_BOX = 14,
        CONFIRM_BOX = 15,
        REPUTATION_GAIN_SHORT = 18,
        STUNT = 19
    };

    static const char *text(int id) { return id == -1 ? "" : Application::s_application->strings->getString(id); }

    bool isHiddenX() { if (flash) { if (flash->find("anim_txt_mission_objective", gameswf::CharacterHandle(NULL)).isVisible()) return false; } return true; }
    void updateSurvival() { if (!showXtraMissionComplete()) return; if (flash && flash->find("anim_txt_mission_objective", gameswf::CharacterHandle(NULL)).isVisible()) return; setXtraMissionCompleteSurvival(); showXtraMissionComplete(false, NULL); }
    bool isWaited() { if (review_popup_time == 0) return false; if (getNow() < review_popup_time + 500) return false; return true; }
    static bool isReviewDue() { if (MenuMgr::getInstance()->review_popup_requested) return true; return Player::s_player != NULL && Player::s_player->unknown_67c == 0 && MenuMgr::getInstance()->review_popup_pending; }
    bool hasReviewPopupWaited() const
    {
        unsigned int now = Application::s_application->device->timer->getTime();
        return review_popup_time + 500 <= now;
    }

    bool isShown(const char *name) { if (!flash) return false; return flash->find(name, gameswf::CharacterHandle(NULL)).isVisible(); }
    bool isVisible(const char *name) { return flash->find(name, gameswf::CharacterHandle(NULL)).isVisible(); }

    void setText(const char *text, TextType type)
    {
        gameswf::ASValue arguments[2] = { gameswf::ASValue(text), gameswf::ASValue(static_cast<double>(type)) };
        flash->getRootHandle().invokeMethod("set_in_game_text", arguments, 2);
    }

    unsigned int review_popup_time;
    bool xtra_mission_shown;
    int xtra_title;
    int xtra_subtitle;
    int xtra_waves_label;
    int xtra_best_label;
    int xtra_waves;
    int xtra_best_waves;
};

#define NATIVE_MENU_MGR_FILE "../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp"

InGameTextLayout::InGameTextLayout()
    : SpecialFlashLayout(new (NATIVE_MENU_MGR_FILE, 1097, 1) MenuFlash("InGameTextLayout", "./in_game_text.abc")),
      review_popup_time(0), xtra_mission_shown(false)
{
    gameswf::clearFonts(NULL);
    gameswf::clearGlyphTextureCaches(NULL);
    if (gIsIPhone5)
        RescaleForIPhone5("./in_game_text.abc", flash);
}

static unsigned int getNow() { return Application::s_application->device->timer->getTime(); }
// Right size, first difference at +0xa4. One difference remains: retail places the block that shows the survival text
// near the end, before the "slideChange" block. The words in between differ only because the first block has moved.
// The survival block moves when GCC predicts the objective text as visible: with __builtin_expect on isShown() it goes
// to the end of the function, one block too far, and 40 words differ. Retail's prediction must lie in between.
// Tried: 72 forms of helpers and tests for that block, and 12 forms of the number constructor, which all give the same
// order of the two stores.
// Round 12: one condition around the survival block with one call of GSFailSkipMenu::update() gives 960 bytes; "used" on
// isVisible() 952 with the same block order, on a helper for the whole test 944, on the number constructor 932.
// Round 14, five attempts (searches of 24 to 48 forms): the argument of "updateIngame" is an array of one value, which
// settles the order of its two stores. From the log of the block reordering pass: the survival block has frequency 2012
// here and must lie between 82 ("slideChange") and 139 (the block that reads review_popup_pending). A hint on the whole
// isShown() gives 1, a hint on only one of its two tests 934 or 1546. With that first hint only the place of the block
// differs (34 words). Forms that put the result of the tests in a bool give 960 to 972 bytes, because the block is copied.
void InGameTextLayout::Update(int elapsed)
{
    if (MenuMgr::getInstance()->unknown_b6 || paused)
        return;
    SpecialFlashLayout::Update(elapsed);
    if (!StateMachine::s_isInInGameMenu && !StateMachine::s_isInMainMenu && !StateMachine::s_isInShopMenu) {
        glf::App::GetInstance();
        if (isSlideChange) {
            glf::App::GetInstance();
            isSlideChange = false;
            glf::App::GetInstance();
            gameswf::ASValue argument(XPERIAisSTU && isKeyEnabled);
            flash->getRootHandle().invokeMethod("slideChange", &argument, 1);
        }
        if (keyReleased_CtoF > 0) {
            gameswf::ASValue argument[1] = { gameswf::ASValue(static_cast<double>(keyReleased_CtoF)) };
            flash->getRootHandle().invokeMethod("updateIngame", argument, 1);
            keyReleased_CtoF = 0;
        }
    }

    if (review_popup_time == 0
        && (MenuMgr::getInstance()->review_popup_requested
            || (Player::s_player != NULL && Player::s_player->unknown_67c == 0
                && MenuMgr::getInstance()->review_popup_pending)))
        review_popup_time = getNow();
    if (review_popup_time != 0) {
        if (getNow() >= review_popup_time + 500) {
            MenuMgr::getInstance()->review_popup_requested = false;
            MenuMgr::getInstance()->review_popup_pending = false;
            StateMachine::getInstance()->pushState<GSBlockingReviewPopup>();
            review_popup_time = 0;
        }
    }

    if (!showXtraMissionComplete()) {
        GSFailSkipMenu::update();
        return;
    }
    if (flash && isVisible("anim_txt_mission_objective")) {
        GSFailSkipMenu::update();
        return;
    }
    setXtraMissionCompleteSurvival();
    showXtraMissionComplete(false, NULL);
    GSFailSkipMenu::update();
}
