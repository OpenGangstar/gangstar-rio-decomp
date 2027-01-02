// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING: Mission::update: 11 of 474 words differ. The code and the order of the blocks equal retail.
//   All 11 come from one choice: retail keeps the mission's data in r6 and the value of s_isInInGameMenu in r7,
//   here they are exchanged. (The two exchanged pairs of mov before the sounds follow from it, because the
//   scheduler counts the later redefinition of r7.) GCC colours the value with the larger weight first: the flag
//   has 53 and the data 31, because the block behind "not in the menu and a layout exists" gets 35% of the block
//   that saves. It would have to get about 65%.
//   What fixed the layout in round 14 (6 attempts):
//   - A flag for the failure instead of a goto. GCC threads it away later, but it takes half of the estimate from
//     the message test, which then follows STATE_ENDED as in retail.
//   - The cases in the order of their numbers, and the test "type != 4" with its arms in that order.
//   - isReadyToSave() as a predicate. Written out, the block that saves starts with a call and gets 29%, which is
//     below the limit for a place in the trace (5% of the entry).
//   Without effect on the 11 words: 48 forms of the display test (nested, a named bool, predicates, a helper),
//   the order of the step and chapter tests, and the form of the sound calls. The predicate
//   expanded late gives 1872 bytes.
//   Older findings: gangstar-mv-decomp matches only with a static trace level that is never set; that is dummy
//   code and was not used. -fno-early-inlining breaks Mission::message.
//   Round 15, 6 attempts (about 190 forms) in a merged file of the whole unit: all 40 functions of Mission in retail's
//   order, getFrameModuleRect and the two static objects, with -fno-toplevel-reorder and without any stand-in. 44 of
//   its 45 functions match, and update keeps the same 11 words. So the neighbours are not the cause.
//   - The registers can be put right: a helper that returns the layout, or 0 in the menu, and a test of that pointer
//     ("InGameTextLayout *layout = s_isInInGameMenu ? 0 : MenuMgr::getInstance()->textLayout; if (layout)"). The
//     pointer estimate gives the block 70% and all 11 words are right. Then only the block that saves the best waves
//     moves behind the function (1900 bytes).
//   - GCC keeps that block in place if twice its weight reaches the weight of the edge around it. In whole numbers
//     that holds for a weight of 5.2 to 6.5 or 8.6 to 9.5; it is 6.75 with the helper and 3 without.
//   - An early return for STATE_FAILED gives 6 and puts the block right, but repeats the failure's end (1920 bytes).
//   - No effect on the weight: forms of the type, step and chapter tests, goto, the display as a member that is
//     expanded late. The loop over the conditions as a member gives other stack slots than retail.
//   Round 16, 6 searches (157 forms): the order and returns of isReadyToSave, savePending in the caller, the type, step
//   and chapter tests, the failure flag, shared and single helpers.
//   - Best: 10 words, with the layout helper and the whole STATE_RUNNING case in a member checkConditions() that returns
//     false for each failure. Its early returns lower the weight of STATE_ENDED by 5%, so the best waves weigh 6.4 and
//     all of STATE_ENDED and the order of all blocks are right. What is left comes from the member: its SaveGame gets the
//     stack slot sp+0 (retail sp+8, shared with the save of STATE_ENDED) and the loop test is "cmp r5, r3" for
//     "cmp r3, r5". It also needs "used" as a diagnostic, because GCC otherwise expands it before it estimates. So
//     retail has these weights with the loop written in update itself.
//   - The number of cases has no effect: the weights are scaled by the loop in STATE_RUNNING, which has the same share.
//   - A test of a flag for STATE_FAILED (weight 8.2) moves the waves block of the loop out of line, so the weight of the
//     loop must stay within about 5% of this form.
//   - One helper for both copies of the waves block is not expanded: both calls count as cold.
//   - No other function in src/game tests s_isInInGameMenu and the text layout together, so the helper has no owner.
//   Round 21, 4 searches (about 110 compiles), all with the layout helper of round 15, none nearer than the draft:
//   - The step and chapter test as a bool or a predicate puts the best waves into retail's place (1896 bytes), but
//     gives both tests 28%, so the chapter test moves behind the function instead (65 words).
//   - No effect on the weights: bools or predicates for the type, the best waves and a single test, and eight forms of
//     isReadyToSave(). Early returns in it, with "return true" at the end, move the whole block that saves.
//   - "continue" in the loop, or "failed" set first and one fail() at the end, raises the weight of the best waves to
//     about 9.4. STATE_ENDED is then right, but the waves block of the loop moves out of line (421 of 474 words equal).
// The other functions here match and live in src/game; they are kept so the file compiles.
// Story mission driver. Adapted from gangstar-mv-decomp src/game/missions/Mission.cpp.
// Rio adds the encoded completion counters, the streaming wait before the final save,
// the extra missions and the tracking events. Types are partial views of this unit's use;
// names without a retail symbol are inferred, and unknown_NN members are named by offset.

#define MISSION_SOURCE "../../project_vs2008/../sources_spec/Game/Scripts/Mission.cpp"

extern "C" void *memset(void *destination, int value, __SIZE_TYPE__ size);
extern "C" long lrand48();

void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

inline void *operator new[](__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

template <class T> class GameAllocator {};

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep()._M_refdata()) {}
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(); }

private:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(_S_empty_rep_storage); }

        T *_M_refdata() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        unsigned int length;
        unsigned int capacity;
        int references;
    };

    T *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
namespace core {
template <typename T> class vector3d;

template <typename T> class rect {
public:
    rect(T x, T y, T x2, T y2) : left(x), top(y), right(x2), bottom(y2) {}

    T left;
    T top;
    T right;
    T bottom;
};
}

namespace video {
class SColor {
public:
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
        : R(r), G(g), B(b), A(a)
    {
    }

    unsigned char R, G, B, A;
} __attribute__((aligned(4)));

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int> &position, const core::rect<int> *clip);
};
}
}

namespace vox {
enum EmitterExternState {};

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};

// Name inferred; retail's code for an empty EmitterHandle requires a polymorphic base.
class HandleBase {
public:
    HandleBase() : unknown_08(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~HandleBase() {}

private:
    long long unknown_08;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public HandleBase {
public:
    EmitterHandle() {}
    virtual ~EmitterHandle();
};
}

class ITimer {
public:
    virtual ~ITimer();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime() const;
};

struct Device {
    unsigned char unknown_00[12];
    glitch::video::C2DDriver *driver;
    unsigned char unknown_10[12];
    ITimer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    void GetScreenDimensions(int &width, int &height) const;
    unsigned int getTime() const { return device->timer->getTime(); }

    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance();
    // Body of getInstance, which the retail build expanded in some callers only.
    static SoundManager *expandedInstance()
    {
        if (!s_soundManager) {
            vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }
    static bool isSuspended();
    vox::EmitterHandle playEx(const char *name, const glitch::core::vector3d<float> *position, bool unknown1,
                              float unknown2, float unknown3, bool unknown4, float unknown5,
                              void (*callback)(vox::EmitterHandle &, void *, vox::EmitterExternState));
    void stop(const char *name, float fade);
    void playPriorityAudio(const char *name, bool loop);
    void setSfxVolume(float volume);
    void resetVolumeSlidersToOptionDefault();

    static SoundManager *s_soundManager;

    unsigned char unknown_000[316];
    bool unknown_13c;
    unsigned char unknown_13d[27];
};

class CHudManager {
public:
    CHudManager();
    ~CHudManager();
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    void hideMinisave();
    void activateScreen();
    void deactivateScreen();
    void lock();
    void unlock();
    void show();
    void hide();
    bool isVisible() const;
    void setMissionObjective(int text, int duration);
    void setMessage(int text, int duration);
};

namespace Structs {
struct Mission;
}

class InGameTextLayout {
public:
    void setMissionComplete(int text, int duration);
    void setXtraMissionComplete(int title, int text, int duration);
    void showXtraMissionComplete(bool succeeded, const Structs::Mission *mission);
};

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
    static MenuMgr *getInstance()
    {
        static MenuMgr mgr;
        return &mgr;
    }

    int unknown_00;
    InGameTextLayout *textLayout;
    unsigned char unknown_08[104];
    bool unknown_70;
    unsigned char unknown_71[109];
    bool showReviewPopup; // name inferred
};

class ResStream;

class Stream {
public:
    virtual void unknown_00();
    virtual ~Stream() {}
};

class ResStream : public Stream {
public:
    ResStream(const char *file, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_04[1052];
};

class DataStream : public Stream {
public:
    enum endian {
        ENDIAN_0
    };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    int ReadInt();
    void ReadString(GameString &text);

private:
    Stream *stream;
    int unknown_08;
    int unknown_0c;
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    static const char *GetDefaultScriptsFilename();
    void SampleAndSave(const char *filename);
    void SampleAndSaveScripts(const char *filename);

private:
    int unknown_00;
    int unknown_04;
};

class Player {
public:
    void addCash(int amount, int duration);
    int getCash();
    int getReputation();
    void setReputation(int reputation);
    void clearPhotoTargets();

    static Player *s_player;

    unsigned char unknown_000[1660];
    int level; // name inferred
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordMissionCash(int cash);
    void recordMissionEnded();

private:
    int unknown_00;
};

class WantedLevelManager {
public:
    WantedLevelManager();
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }
    void resetWantedLevel();

    static WantedLevelManager *sWlm;

private:
    unsigned char unknown_00[128];
};

class Script;

class ScriptManager {
public:
    ScriptManager();
    ~ScriptManager();
    static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }
    bool isChapterStartup(const Script *script) const;
    bool areBlockingCommandsSkipped() const;
    bool isInCinematic() const;
    bool checkScreenPress();

    unsigned char unknown_00[20];
    Script *currentScript;
    unsigned char unknown_18[1776];
    int wave; // name inferred
};

class SideMissionManager {
public:
    static void stop(bool success);
};

class GSFailSkipMenu {
public:
    static void resetMissionFailedCount(bool unknown);
    static void addMissionFailedCount();
    static void update();
};

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
};

class StateBase {
public:
    virtual ~StateBase();
};

class GSMissionIntro : public StateBase {
public:
    GSMissionIntro();
    void setTitle(int title);

private:
    int unknown_04;
    int unknown_08;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    template <class State> State *pushState()
    {
        State *state = new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) State();
        _pushState(state);
        return state;
    }
    void _pushState(StateBase *state);
    void popState();

    static bool s_isInInGameMenu;
    static bool s_isMissionIntro;
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
    // Both functions are unnamed in retail; the names are inferred.
    void trackMission(int type, int mission, int event, unsigned int seconds, int level, int cash, int reputation,
                      int totalCash);
    void trackMissionDriving(int type, int mission, int event, unsigned int seconds, int level, float unknown6,
                             float unknown7, int totalCash);
};
}

class IMissionCondition {
public:
    virtual ~IMissionCondition();
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int failureCause() = 0;
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();

private:
    int unknown_00[11];
};

namespace Structs {
struct Mission {
    void Read(DataStream &stream)
    {
        cash = stream.ReadInt();
        chapter = stream.ReadInt();
        text = stream.ReadInt();
        stream.ReadString(unknown_0c);
        unknown_10 = stream.ReadInt();
        unknown_14 = stream.ReadInt();
        step = stream.ReadInt();
        type = stream.ReadInt();
        stream.ReadString(unknown_20);
        number = stream.ReadInt();
        unknown_28 = stream.ReadInt();
        reputation = stream.ReadInt();
        title = stream.ReadInt();
        trackingId = stream.ReadInt();
        unknown_38 = stream.ReadInt();
    }

    int cash;
    int chapter;
    int text;
    GameString unknown_0c;
    int unknown_10;
    int unknown_14;
    int step;
    int type;
    GameString unknown_20;
    int number;
    int unknown_28;
    int reputation;
    int title;
    int trackingId;
    int unknown_38;
};
}

extern bool race_isInRaceMission;
extern unsigned int g_mission_start_time;

class Race {
public:
    void decode()
    {
        int value = encodedCompleted / key;
        if (completed != value)
            completed = value;
    }
    void encode()
    {
        int keys[] = {13, 17, 19, 29, 31, 57, 97};
        key = keys[lrand48() % 7];
        encodedCompleted = completed * key;
    }
    void addCompleted()
    {
        decode();
        ++completed;
        encode();
    }

    unsigned char unknown_00[36];
    int total;

private:
    int completed;
    int key;
    int encodedCompleted;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void setFailurable(bool failurable);
    void setFailureStringID(int text);
    void setMaxWavesSucceeded(int waves);
    int getBestWavesSurvived() const;
    void setBestWavesSurvived(int waves);

    static bool s_reviewPopup;

    int unknown_00;
    class Mission *mission;
    Race *race;
};

class Mission {
public:
    enum eState {
        STATE_IDLE = 0,
        STATE_FADE = 1,
        STATE_INTRO = 2,
        STATE_FADE_IN = 3,
        STATE_START = 4,
        STATE_RUNNING = 5,
        STATE_ENDED = 6,
        STATE_FAILED = 7
    };

    Mission();
    virtual ~Mission();
    int setTextToPrint(int text);
    void load(const char *file);
    Structs::Mission *mission(int index) const;
    bool start(int index, int duration, bool resume);
    void restartLastFailedMission();
    int getMissionMask(int chapter, int mission) const;
    void setMissionInMissionMask(int chapter, int mission, int step);
    bool startSilent(int index);
    int getLastObjectiveText() const;
    int getCurrentMessage() const;
    bool objective(int text, bool silent);
    void message(int text);
    bool end(bool save);
    void fail();
    void idle();
    void resume(int index);
    void registerCondition(IMissionCondition *condition);
    void removeCondition(IMissionCondition *condition);
    void clearConditions();
    bool isMessageOver() const { return currentMessage >= 0 && (textDuration <= 0 || textTimer <= 0); }
    // Waits for the streaming before the progress is saved.
    bool isReadyToSave()
    {
        if (!savePending)
            return false;
        if (!streamingRequested)
            streamingRequested = true;
        return GS3DStuff::IsAllStreamingDone();
    }
    void update(int elapsed);
    void draw();
    void setState(eState newState);
    void setFailureCause(int newCause);
    int getState() const;
    int failureCause() const;
    int failureCount() const;
    void skipFadeOut();
    void resumeFadeOut();
    void setFailureCount(int count);
    int *getMissionMasks();
    void SendTrackingInfoOfSkippedMission();
    int getCurrentTrackMissionType() const;
    bool isCurrentExtraMission() const;
    int getMissionChapter(int index) const;

    void decode()
    {
        int story = encodedStoryCompleted / key;
        int side = encodedSideCompleted / key;
        int other = encodedOtherCompleted / key;
        if (storyCompleted != story)
            storyCompleted = story;
        if (sideCompleted != side)
            sideCompleted = side;
        if (otherCompleted != other)
            otherCompleted = other;
    }
    void encode()
    {
        int keys[] = {13, 17, 19, 29, 31, 57, 97};
        key = keys[lrand48() % 7];
        encodedStoryCompleted = storyCompleted * key;
        encodedSideCompleted = sideCompleted * key;
        encodedOtherCompleted = otherCompleted * key;
    }

private:
    static int s_lastFailedMissionIndex;
    static Script *s_lastFailedMissionScript;
    static int s_lastSkippedMission;

    int key;
    int encodedStoryCompleted;
    int encodedSideCompleted;
    int encodedOtherCompleted;
    int currentMissionId;
    int textTimer;
    int textDuration;
    int unknown_20;
    int currentMessage;
    int lastObjectiveText;
    int storyCompleted;
    int unknown_30;
    int sideCompleted;
    int otherCompleted;
    int state;
    bool chapterStartup;
    AnimObject intro;
    Structs::Mission **missions;
    int chapterCount;
    int missionCount;
    int storyCount;
    int sideCount;
    IMissionCondition *conditions[8];
    int conditionCount;
    int cause;
    int failures;
    bool hudWasVisible;
    bool fadeOutSkipped;
    float savedSfxVolume;
    int unknown_b8;
    float unknown_bc;
    float unknown_c0;
    bool unknown_c4;
    bool savePending;
    bool streamingRequested;
    int missionMask[8];
};

Mission::Mission()
    : currentMissionId(-1), textTimer(-1), textDuration(0), unknown_20(1), currentMessage(-1), lastObjectiveText(-1),
      storyCompleted(0), unknown_30(0), sideCompleted(0), otherCompleted(0), state(0), chapterStartup(false),
      missions(0), chapterCount(0), missionCount(0), storyCount(0), sideCount(0), conditionCount(0), cause(-1),
      failures(0), hudWasVisible(false), fadeOutSkipped(false), unknown_b8(0), unknown_bc(0.0f), unknown_c0(0.0f),
      savePending(false), streamingRequested(false)
{
    encode();
    memset(conditions, 0, sizeof(conditions));
    memset(missionMask, 0, sizeof(missionMask));
}

Mission::~Mission()
{
    clearConditions();
    if (missions) {
        for (int i = 0; i < missionCount; ++i)
            delete missions[i];
        delete[] missions;
        missions = 0;
    }
}

int Mission::setTextToPrint(int text)
{
    return currentMessage = text;
}

void Mission::load(const char *file)
{
    ResStream stream(file, 1);
    DataStream data(stream, DataStream::ENDIAN_0);
    missionCount = data.ReadInt();
    if (missionCount > 0) {
        missions = new (MISSION_SOURCE, 151, 2) Structs::Mission *[missionCount];
        memset(missions, 0, missionCount * sizeof(Structs::Mission *));
        for (int i = 0; i < missionCount; ++i) {
            Structs::Mission *mission = new (MISSION_SOURCE, 155, 1) Structs::Mission();
            mission->Read(data);
            missions[i] = mission;
            if (mission->type == 0) {
                ++storyCount;
                if (mission->chapter > chapterCount)
                    ++chapterCount;
            }
            if (mission->type == 1) {
                ++sideCount;
                if (mission->chapter > chapterCount)
                    ++chapterCount;
            }
            if (mission->type == 2) {
                ++StoryManager::getInstance()->race->total;
                if (mission->chapter > chapterCount)
                    ++chapterCount;
            }
            if (mission->type == 4) {
                if (mission->chapter > chapterCount)
                    ++chapterCount;
            }
        }
    }
}

Structs::Mission *Mission::mission(int index) const
{
    if (index < 0 || index >= missionCount)
        return 0;
    return missions[index];
}

bool Mission::start(int index, int duration, bool resume)
{
    unknown_bc = 0.0f;
    unknown_c0 = 0.0f;
    unknown_b8 = 0;
    if (index < 0 || index >= missionCount)
        return false;
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
    save.SampleAndSaveScripts(SaveGame::GetDefaultScriptsFilename());
    currentMissionId = index;
    cause = -1;
    lastObjectiveText = -1;
    CHudManager::getInstance()->hideMinisave();
    if (!resume) {
        state = STATE_FADE;
        CHudManager::getInstance()->deactivateScreen();
        textTimer = duration;
        textDuration = duration;
        if (duration == -1) {
            if (!fadeOutSkipped) {
                textTimer = 100;
                textDuration = 100;
                unknown_20 = 1;
            } else {
                fadeOutSkipped = false;
                textTimer = 100;
                textDuration = 100;
                state = STATE_INTRO;
            }
        }
        Structs::Mission *data = missions[currentMissionId];
        getMissionMask(data->chapter, data->number);
        StateMachine::getInstance()->pushState<GSMissionIntro>()->setTitle(data->title);
        CHudManager::getInstance()->lock();
        hudWasVisible = CHudManager::getInstance()->isVisible();
        if (hudWasVisible)
            CHudManager::getInstance()->hide();
        if (data->type == 2)
            race_isInRaceMission = true;
    } else {
        textTimer = 100;
        textDuration = 100;
        fadeOutSkipped = false;
        state = STATE_INTRO;
    }
    SideMissionManager::stop(false);
    WantedLevelManager::getInstance()->resetWantedLevel();
    int type = getCurrentTrackMissionType();
    if (type != 0) {
        g_mission_start_time = Application::GetInstance()->getTime();
        glot::TrackingManager::GetInstance()->trackMission(type, missions[currentMissionId]->trackingId, 9005, 0,
                                                           Player::s_player->level + 1, 0, 0,
                                                           Player::s_player->getCash());
    }
    return true;
}

void Mission::restartLastFailedMission()
{
    currentMissionId = s_lastFailedMissionIndex;
    fadeOutSkipped = false;
    textTimer = 100;
    textDuration = 100;
    state = STATE_INTRO;
}

int Mission::getMissionMask(int chapter, int mission) const
{
    return (missionMask[chapter - 1] >> ((mission - 1) * 5)) & 31;
}

void Mission::setMissionInMissionMask(int chapter, int mission, int step)
{
    missionMask[chapter - 1] |= 1 << ((mission - 1) * 5 + (step - 1));
}

bool Mission::startSilent(int index)
{
    if (index < 0 || index >= missionCount)
        return false;
    state = STATE_START;
    chapterStartup = ScriptManager::getInstance()->isChapterStartup(ScriptManager::getInstance()->currentScript);
    CHudManager::getInstance()->hideMinisave();
    return true;
}

int Mission::getLastObjectiveText() const
{
    if (state == STATE_RUNNING)
        return lastObjectiveText;
    return -1;
}

int Mission::getCurrentMessage() const
{
    return currentMessage;
}

bool Mission::objective(int text, bool silent)
{
    lastObjectiveText = text;
    if (!silent)
        message(text);
    return true;
}

// Marks the listener object while its sound starts. Name and purpose inferred.
class SoundScope {
public:
    explicit SoundScope(SoundManager *manager) : manager(manager) { manager->unknown_13c = true; }
    ~SoundScope() { manager->unknown_13c = false; }

private:
    SoundManager *manager;
};

static inline vox::EmitterHandle playInterfaceSound(SoundManager *manager, const char *name)
{
    if (SoundManager::isSuspended())
        return vox::EmitterHandle();
    SoundScope scope(manager);
    return manager->playEx(name, 0, false, 1.0f, 0.0f, true, 1.0f, 0);
}

void Mission::message(int text)
{
    if (currentMessage != text) {
        setTextToPrint(text);
        if (text != -1)
            playInterfaceSound(SoundManager::expandedInstance(), "mission_task_appear");
    }
    int duration = text != -1 ? 4000 : 0;
    textTimer = duration;
    textDuration = duration;
    CHudManager::getInstance()->setMissionObjective(currentMessage, textDuration);
}

bool Mission::end(bool save)
{
    if (currentMissionId < 0)
        return false;
    GSFailSkipMenu::resetMissionFailedCount(true);
    clearConditions();
    textTimer = 3000;
    textDuration = 3000;
    if (save)
        savePending = true;
    Player::s_player->addCash(missions[currentMissionId]->cash, textDuration);
    AchievementManager::getInstance()->recordMissionCash(missions[currentMissionId]->cash);
    Player *player = Player::s_player;
    player->setReputation(player->getReputation() + missions[currentMissionId]->reputation);
    Player::s_player->clearPhotoTargets();
    state = STATE_ENDED;
    chapterStartup = false;
    if (missions[currentMissionId]->type == 0) {
        decode();
        ++storyCompleted;
        encode();
    }
    if (missions[currentMissionId]->type == 1) {
        decode();
        ++sideCompleted;
        encode();
    }
    if (missions[currentMissionId]->type == 2)
        StoryManager::getInstance()->race->addCompleted();
    if (s_lastSkippedMission != currentMissionId)
        ++unknown_30;
    bool review = unknown_30 > 0 && unknown_30 % 7 == 0 && !StoryManager::s_reviewPopup;
    MenuMgr::getInstance()->showReviewPopup = review;
    AchievementManager::getInstance()->recordMissionEnded();
    WantedLevelManager::getInstance()->resetWantedLevel();
    failures = 0;
    Structs::Mission *data = missions[currentMissionId];
    setMissionInMissionMask(data->chapter, data->number, data->step);
    int type = getCurrentTrackMissionType();
    if (type != 0) {
        unsigned int seconds = (Application::GetInstance()->getTime() - g_mission_start_time) / 1000;
        glot::TrackingManager::GetInstance()->trackMission(
            type, missions[currentMissionId]->trackingId, 9007, seconds, Player::s_player->level + 1,
            missions[currentMissionId]->cash, missions[currentMissionId]->reputation, Player::s_player->getCash());
        glot::TrackingManager::GetInstance()->trackMissionDriving(
            type, missions[currentMissionId]->trackingId, 9007, seconds, Player::s_player->level + 1, unknown_bc,
            unknown_c0, Player::s_player->getCash());
    }
    return true;
}

void Mission::fail()
{
    if (currentMissionId >= 0 && state == STATE_RUNNING) {
        if (missions[currentMissionId]->type != 4)
            GSFailSkipMenu::addMissionFailedCount();
        s_lastFailedMissionIndex = currentMissionId;
        s_lastFailedMissionScript = ScriptManager::getInstance()->currentScript;
        ++failures;
        state = STATE_FAILED;
        textTimer = 0;
        textDuration = 0;
        setTextToPrint(-1);
        clearConditions();
        Player::s_player->clearPhotoTargets();
    }
}

void Mission::idle()
{
    currentMissionId = -1;
    textTimer = 0;
    textDuration = 0;
    setTextToPrint(-1);
    clearConditions();
    CHudManager::getInstance();
    CHudManager::getInstance();
    state = STATE_IDLE;
}

void Mission::resume(int index)
{
    if (state == STATE_IDLE)
        currentMissionId = index;
}

void Mission::registerCondition(IMissionCondition *condition)
{
    if (conditionCount < 8)
        conditions[conditionCount++] = condition;
}

void Mission::removeCondition(IMissionCondition *condition)
{
    if (conditionCount <= 0)
        return;

    bool found = false;
    for (int i = 0; i < conditionCount; ++i) {
        if (conditions[i] == condition) {
            delete condition;
            conditions[i] = 0;
            found = true;
        } else if (found) {
            conditions[i - 1] = conditions[i];
        }
    }
    conditions[--conditionCount] = 0;
}

void Mission::clearConditions()
{
    for (int i = 0; i < conditionCount; ++i) {
        delete conditions[i];
        conditions[i] = 0;
    }
    conditionCount = 0;
}

void Mission::update(int elapsed)
{
    if (textTimer > 0)
        textTimer -= elapsed;
    GSFailSkipMenu::update();

    bool failed = false;
    switch (state) {
    case STATE_FADE:
        if (textTimer <= 0 || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
            textTimer = 100;
            textDuration = 100;
            state = STATE_INTRO;
        }
        break;
    case STATE_INTRO:
        if (ScriptManager::getInstance()->checkScreenPress()
            || ScriptManager::getInstance()->areBlockingCommandsSkipped() || textDuration <= 0 || textTimer <= 0) {
            textTimer = 100;
            textDuration = 100;
            state = STATE_FADE_IN;
            unknown_20 = 0;
            if (!StateMachine::s_isMissionIntro || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
                textTimer = 0;
                textDuration = 0;
                state = STATE_START;
                chapterStartup = ScriptManager::getInstance()->isChapterStartup(
                    ScriptManager::getInstance()->currentScript);
            }
            CHudManager::getInstance();
        }
        break;
    case STATE_FADE_IN:
        if (textTimer <= 0 || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
            textTimer = 0;
            textDuration = 0;
            if (ScriptManager::getInstance()->areBlockingCommandsSkipped() || !StateMachine::s_isMissionIntro) {
                state = STATE_START;
                chapterStartup = ScriptManager::getInstance()->isChapterStartup(
                    ScriptManager::getInstance()->currentScript);
                CHudManager::getInstance();
                SoundManager::getInstance()->setSfxVolume(savedSfxVolume);
            } else if (MenuMgr::getInstance()->unknown_70) {
                if (StateMachine::s_isMissionIntro) {
                    StateMachine::getInstance()->popState();
                    state = STATE_START;
                }
                textTimer = 500;
                textDuration = 500;
            }
        }
        break;
    case STATE_START:
        CHudManager::getInstance()->activateScreen();
        if (hudWasVisible && !ScriptManager::getInstance()->isInCinematic())
            CHudManager::getInstance()->show();
        CHudManager::getInstance()->unlock();
        state = STATE_RUNNING;
        StoryManager::getInstance()->setFailurable(true);
        break;
    case STATE_RUNNING:
        if (getState() == STATE_FAILED) {
            fail();
            failed = true;
            break;
        }
        for (int i = 0; i < conditionCount; ++i) {
            if (!conditions[i]->evaluate(elapsed)) {
                Structs::Mission *data = missions[currentMissionId];
                if (data->step == 10 && data->chapter == 7) {
                    StoryManager::getInstance()->setFailurable(false);
                    int waves = ScriptManager::getInstance()->wave - 1;
                    StoryManager::getInstance()->setMaxWavesSucceeded(waves);
                    if (waves > StoryManager::getInstance()->getBestWavesSurvived()) {
                        StoryManager::getInstance()->setBestWavesSurvived(waves);
                        SaveGame save;
                        save.SampleAndSave(SaveGame::GetDefaultFilename());
                    }
                    MenuMgr::getInstance()->textLayout->showXtraMissionComplete(false, data);
                } else {
                    StoryManager::getInstance()->setFailurable(true);
                    cause = conditions[i]->failureCause();
                    StoryManager::getInstance()->setFailureStringID(cause);
                }
                fail();
                failed = true;
                break;
            }
        }
        break;
    case STATE_ENDED:
        if (isReadyToSave()) {
            SaveGame save;
            save.SampleAndSave(SaveGame::GetDefaultFilename());
            save.SampleAndSaveScripts(SaveGame::GetDefaultScriptsFilename());
            savePending = false;
            streamingRequested = false;
            SoundManager *sound = SoundManager::getInstance();
            sound->stop("mission_start", 0.0f);
            sound->stop("mission_end", 0.0f);
            sound->playPriorityAudio("mission_end", false);
            if (!StateMachine::s_isInInGameMenu && MenuMgr::getInstance()->textLayout) {
                Structs::Mission *data = mission(currentMissionId);
                if (data->type != 4) {
                    MenuMgr::getInstance()->textLayout->setMissionComplete(data->text, 3000);
                    setTextToPrint(missions[currentMissionId]->text);
                    CHudManager::getInstance()->setMessage(currentMessage, textDuration);
                } else {
                    if (data->step == 10 && data->chapter == 7) {
                        StoryManager::getInstance()->setFailurable(false);
                        int waves = ScriptManager::getInstance()->wave - 1;
                        StoryManager::getInstance()->setMaxWavesSucceeded(waves);
                        if (waves > StoryManager::getInstance()->getBestWavesSurvived()) {
                            StoryManager::getInstance()->setBestWavesSurvived(waves);
                            SaveGame waveSave;
                            waveSave.SampleAndSave(SaveGame::GetDefaultFilename());
                        }
                        MenuMgr::getInstance()->textLayout->showXtraMissionComplete(true, data);
                    } else {
                        MenuMgr::getInstance()->textLayout->setXtraMissionComplete(
                            12869, missions[currentMissionId]->text, 3000);
                    }
                }
            }
        }
        if (savePending)
            break;
        if (textDuration <= 0 || textTimer <= 0 || ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
            state = STATE_IDLE;
            SoundManager::getInstance()->resetVolumeSlidersToOptionDefault();
            currentMissionId = -1;
            setTextToPrint(-1);
            if (MenuMgr::getInstance()->textLayout)
                MenuMgr::getInstance()->textLayout->setMissionComplete(-1, 3000);
        }
        break;
    }

    if (failed || isMessageOver())
        setTextToPrint(-1);
}

void Mission::draw()
{
    Application *application = Application::GetInstance();
    int width, height;
    application->GetScreenDimensions(width, height);
    glitch::video::C2DDriver *driver = application->device->driver;

    switch (state) {
    case STATE_FADE: {
        int alpha = textDuration > 0 ? textTimer * 255 / textDuration : 255;
        if (unknown_20 == 1)
            alpha = 255 - alpha;
        driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0), glitch::core::rect<int>(0, 0, width, height), 0);
        break;
    }
    case STATE_FADE_IN: {
        int alpha = textDuration > 0 ? textTimer * 255 / textDuration : 0;
        if (unknown_20 == 1)
            alpha = 255 - alpha;
        driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0), glitch::core::rect<int>(0, 0, width, height), 0);
        break;
    }
    case STATE_INTRO:
    case STATE_ENDED:
        break;
    default:
        for (int i = 0; i < conditionCount; ++i)
            conditions[i]->draw();
        break;
    }
}

void Mission::setState(eState newState)
{
    state = newState;
}

void Mission::setFailureCause(int newCause)
{
    cause = newCause;
}

int Mission::getState() const
{
    return state;
}

int Mission::failureCause() const
{
    return cause;
}

int Mission::failureCount() const
{
    return failures;
}

void Mission::skipFadeOut()
{
    fadeOutSkipped = true;
}

void Mission::resumeFadeOut()
{
    fadeOutSkipped = false;
}

void Mission::setFailureCount(int count)
{
    failures = count;
}

int *Mission::getMissionMasks()
{
    return missionMask;
}

void Mission::SendTrackingInfoOfSkippedMission()
{
    int type = getCurrentTrackMissionType();
    if (type != 0) {
        unsigned int seconds = (Application::GetInstance()->getTime() - g_mission_start_time) / 1000;
        glot::TrackingManager::GetInstance()->trackMissionDriving(
            type, missions[currentMissionId]->trackingId, 9006, seconds, Player::s_player->level + 1, unknown_bc,
            unknown_c0, Player::s_player->getCash());
    }
}

int Mission::getCurrentTrackMissionType() const
{
    switch (missions[currentMissionId]->type) {
    case 0:
        return 8941;
    case 1:
        return 8942;
    case 2:
        return 8943;
    case 4:
        return 20847;
    }
    return 0;
}

bool Mission::isCurrentExtraMission() const
{
    if (currentMissionId < 0)
        return false;
    return missions[currentMissionId]->type == 4;
}

int Mission::getMissionChapter(int index) const
{
    if (index < 0 || index >= missionCount)
        return -1;
    return missions[index]->chapter;
}
