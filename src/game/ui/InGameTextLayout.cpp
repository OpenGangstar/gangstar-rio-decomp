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
    ASValue(double number) : type(NUMBER), flags(0) { setDouble(number); }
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

    bool hasReviewPopupWaited() const
    {
        unsigned int now = Application::s_application->device->timer->getTime();
        return review_popup_time + 500 <= now;
    }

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

InGameTextLayout::~InGameTextLayout()
{
    gameswf::clearFonts(NULL);
    gameswf::clearGlyphTextureCaches(NULL);
}

void InGameTextLayout::showXtraMissionComplete(bool shown, const Structs::Mission *mission)
{
    xtra_mission_shown = shown;
    if (mission != NULL) {
        xtra_title = mission->title;
        xtra_subtitle = mission->subtitle;
        xtra_best_label = 45077;
        xtra_waves_label = 45076;
        xtra_waves = StoryManager::getInstance()->getMaxWavesSucceeded();
        xtra_best_waves = StoryManager::getInstance()->getBestWavesSurvived();
    }
}

bool InGameTextLayout::showXtraMissionComplete()
{
    if (!xtra_mission_shown)
        return false;
    StateBase *state = StateMachine::getInstance()->currentState();
    if (state != NULL && state->isKindOf(&GSFailure::sRtti))
        return false;
    return GS3DStuff::isInGame();
}

void InGameTextLayout::Render()
{
    if (MenuMgr::getInstance()->unknown_b6 || paused)
        return;
    SpecialFlashLayout::Render();
}

void InGameTextLayout::setNewObjective(int id, int)
{
    GameString message(text(id));
    setText(message.c_str(), NEW_OBJECTIVE);
}

void InGameTextLayout::setMissionComplete(int id, int)
{
    GameString message(text(id));
    setText(message.c_str(), MISSION_COMPLETE);
}

void InGameTextLayout::setXtraMissionComplete(int title, int subtitle, int)
{
    GameString title_text(text(title));
    GameString subtitle_text(text(subtitle));
    gameswf::ASValue arguments[2] = { gameswf::ASValue(title_text.c_str()), gameswf::ASValue(subtitle_text.c_str()) };
    flash->getRootHandle().invokeMethod("show_ReplayableMissionComplete", arguments, 2);
}

void InGameTextLayout::setXtraMissionCompleteSurvival()
{
    GameString title(text(xtra_title));
    GameString subtitle(text(xtra_subtitle));
    GameString waves_label(text(xtra_waves_label));
    GameString best_label(text(xtra_best_label));
    gameswf::ASValue arguments[6] = { gameswf::ASValue(title.c_str()), gameswf::ASValue(subtitle.c_str()),
        gameswf::ASValue(waves_label.c_str()), gameswf::ASValue(static_cast<double>(xtra_waves)),
        gameswf::ASValue(best_label.c_str()), gameswf::ASValue(static_cast<double>(xtra_best_waves)) };
    flash->getRootHandle().invokeMethod("show_ReplayableMissionComplete", arguments, 6);
}

void InGameTextLayout::setBigMessage(const char *message, int)
{
    setText(message, MISSION_COMPLETE);
}

void InGameTextLayout::setObjective(int id, int)
{
    GameString message(text(id));
    setText(message.c_str(), OBJECTIVE);
}

void InGameTextLayout::setMissionTitle(int id)
{
    GameString message(text(id));
    setText(message.c_str(), MISSION_TITLE);
}

void InGameTextLayout::setCarName(int id)
{
    GameString message(text(id));
    setText(message.c_str(), CAR_NAME);
}

void InGameTextLayout::setTimer(bool shown, int minutes, int seconds, int hundredths)
{
    gameswf::ASValue arguments[4] = { gameswf::ASValue(shown), gameswf::ASValue(static_cast<double>(minutes)),
        gameswf::ASValue(static_cast<double>(seconds)), gameswf::ASValue(static_cast<double>(hundredths)) };
    flash->getRootHandle().invokeMethod("set_timer", arguments, 4);
}

void InGameTextLayout::setWarning(int id)
{
    GameString message(text(id));
    setText(message.c_str(), WARNING);
}

void InGameTextLayout::setRaceTimer(const char *message)
{
    setText(message, WARNING);
}

void InGameTextLayout::setReputationGainTextLong(const char *message)
{
    if (message == NULL || strlen(message) <= 1 || GS3DStuff::isInGame()) {
        gameswf::ASValue shown[2] = { gameswf::ASValue(message), gameswf::ASValue(static_cast<double>(REPUTATION_GAIN_LONG)) };
        gameswf::ASValue hidden[2] = { gameswf::ASValue(""), gameswf::ASValue(static_cast<double>(REPUTATION_GAIN_SHORT)) };
        flash->getRootHandle().invokeMethod("set_in_game_text", shown, 2);
        flash->getRootHandle().invokeMethod("set_in_game_text", hidden, 2);
    }
}

void InGameTextLayout::setReputationGainTextShort(const char *message)
{
    if (message == NULL || strlen(message) <= 1 || GS3DStuff::isInGame()) {
        gameswf::ASValue shown[2] = { gameswf::ASValue(message), gameswf::ASValue(static_cast<double>(REPUTATION_GAIN_SHORT)) };
        gameswf::ASValue hidden[2] = { gameswf::ASValue(""), gameswf::ASValue(static_cast<double>(REPUTATION_GAIN_LONG)) };
        flash->getRootHandle().invokeMethod("set_in_game_text", shown, 2);
        flash->getRootHandle().invokeMethod("set_in_game_text", hidden, 2);
    }
}

void InGameTextLayout::setRacePosition(const char *message)
{
    setText(message, RACE_POSITION);
}

void InGameTextLayout::setLoadingCinematic(int id)
{
    GameString message(text(id));
    setText(message.c_str(), LOADING_CINEMATIC);
}

void InGameTextLayout::setInGameTextDialog(int id)
{
    GameString message(text(id));
    setText(message.c_str(), DIALOG);
}

void InGameTextLayout::setInGameTextSpeaker(int id)
{
    GameString message;
    if (id == -1)
        message = "";
    else if (id == -2)
        message = "&nbsp;";
    else
        message = Application::s_application->strings->getString(id);
    setText(message.c_str(), SPEAKER);
}

void InGameTextLayout::setInGameTextStunt(int id)
{
    setText(Application::s_application->strings->getString(id), STUNT);
}

void InGameTextLayout::setlevelUp(const char *message)
{
    setText(message, LEVEL_UP);
}

void InGameTextLayout::showTutorial(int title, int text, int blocking)
{
    if (StoryManager::getInstance()->flags & 1) {
        if (text != -1 || title != -1)
            SoundManager::getInstance()->play("tutorial_appear", 0);
        if (blocking == 1)
            StateMachine::getInstance()->pushState<GSBlockingTutorial>();
        else
            CHudManager::getInstance()->radio->hideRadio();
        gameswf::ASValue arguments[3] = { gameswf::ASValue(Application::s_application->strings->getString(title)),
            gameswf::ASValue(Application::s_application->strings->getString(text)),
            gameswf::ASValue(static_cast<double>(blocking)) };
        if (title == 12584 || title == 12586 || title == 12588 || title == 12578)
            IsPopupShow = true;
        flash->getRootHandle().invokeMethod("showTutorial", arguments, 3);
    }
}

void InGameTextLayout::showSniper(bool shown, int type)
{
    GameString name;
    switch (type) {
    case 0:
        name = "normal";
        break;
    case 2:
        name = "anti-tank";
        break;
    case 1:
        name = "voodoo";
        break;
    }
    gameswf::ASValue arguments[2] = { gameswf::ASValue(name.c_str()), gameswf::ASValue(shown) };
    flash->getRootHandle().invokeMethod("showSniperScope", arguments, 2);
}

void InGameTextLayout::showConfirmBox(int id)
{
    MenuMgr::getInstance()->unknown_f8 = true;
    setText(Application::s_application->strings->getString(id), CONFIRM_BOX);
}

void InGameTextLayout::showBribeBox(int id, int amount)
{
    StringManager *strings = Application::s_application->strings;
    GameString message(id == -1 ? "" : strings->getString(id));
    if (!message.empty() && amount >= 0) {
        message += " ";
        message += strings->formatAmount(amount, true, true);
    }
    gameswf::ASValue arguments[3] = { gameswf::ASValue(message.c_str()), gameswf::ASValue(static_cast<double>(FAIL_BOX)) };
    flash->getRootHandle().invokeMethod("set_in_game_text", arguments, 2);
}

void InGameTextLayout::showAchievementCompleted(const AchievementManager::Achievement *achievement)
{
    StringManager *strings = Application::s_application->strings;
    GameString title(achievement->title == -1 ? "" : strings->getString(achievement->title));
    GameString description(achievement->description == -1 ? "" : strings->getString(achievement->description));
    gameswf::ASValue arguments[3] = { gameswf::ASValue(title.c_str()), gameswf::ASValue(description.c_str()),
        gameswf::ASValue(static_cast<double>(achievement->points)) };
    if (achievement->title != 0 && achievement->description != 0)
        flash->getRootHandle().invokeMethod("show_achievement", arguments, 3);
    else
        flash->getRootHandle().invokeMethod("hide_achievement", NULL, 0);
}

void InGameTextLayout::closeTutorial()
{
    flash->getRootHandle().invokeMethod("close_all_tutorials", NULL, 0);
}

void InGameTextLayout::showReviewPopup()
{
    flash->getRootHandle().invokeMethod("show_ReviewPopup", NULL, 0);
    s_PopupReviewShowed = 1;
}

void InGameTextLayout::hideReviewPopup()
{
    flash->getRootHandle().invokeMethod("hide_ReviewPopup", NULL, 0);
    s_PopupReviewShowed = 0;
}

void InGameTextLayout::setDebugText(GameString text)
{
    gameswf::ASValue arguments[1] = { gameswf::ASValue(text.c_str()) };
    flash->getRootHandle().invokeMethod("DEBUG_txt", arguments, 1);
}

void InGameTextLayout::pause()
{
    paused = true;
}

void InGameTextLayout::resume()
{
    paused = false;
}

void InGameTextLayout::clearAllText()
{
    setNewObjective(-1, 3000);
    setObjective(-1, 3000);
    setMissionComplete(-1, 3000);
    setBigMessage("", 3000);
    setMissionTitle(-1);
    setCarName(-1);
    setTimer(false, 0, 0, 0);
    setWarning(-1);
    setRaceTimer("");
    setRacePosition("");
    setLoadingCinematic(-1);
    setInGameTextDialog(-1);
    closeTutorial();
    setlevelUp("");
    setReputationGainTextShort("");
    setReputationGainTextLong("");
}

void InGameTextLayout::showFailBox(const char *message)
{
    setText(message, FAIL_BOX);
}

void InGameTextLayout::showMissionSkipBox(const char *text)
{
    gameswf::ASValue arguments[1] = { gameswf::ASValue(text) };
    flash->getRootHandle().invokeMethod("show_SkipPopup", arguments, 1);
}
