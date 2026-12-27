// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

// GSInGameMenu::dtor, which leaves the menu. Partial layouts; most member names are inferred from their use.
// Adapted from gangstar-mv-decomp src/game/ui/GSInGameMenu.cpp.

void CustomFree(void *pointer, int unknown_1);

template <class T> class GameAllocator;

namespace __gnu_cxx {
// The library's iterator class. Its temporary for end() in a loop condition keeps GCC from copying the loop header.
template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    int &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}
}

namespace std {
template <class T, class Allocator> class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace glitch {
namespace core {
template <class T> struct vector2d {
    T X, Y;
};
}
}

typedef glitch::core::vector2d<int> vector2di;

namespace glf {
template <class T> struct Point {
    T x, y;
};
}

namespace vox {
class EmitterHandle {
public:
    virtual ~EmitterHandle();

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(vox::EmitterHandle &emitter, float fade);
    void resetEmitterHandle(vox::EmitterHandle &emitter);
    void resumeAllSounds();
};

class TouchScreenBase {
public:
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void resume();
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    unsigned char unknown_04[196];
    bool unknown_c8;
};

class StateMachine;

class DayTime {
public:
    static DayTime *Get();

    unsigned char unknown_00[16];
    long long time;
    unsigned char unknown_18[28];
    bool paused;
};

class Skills {
public:
    void GetSkillsLevel(std::vector<int, GameAllocator<int> > &levels) const;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordMaxOutOneSkill();
    void recordMaxOutAllSkills();
};

class GSFailSkipMenu {
public:
    static bool s_goingToCashShop;
};

class Player {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0(bool unknown_1);
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual void slot_164();
    virtual void slot_168();
    virtual void slot_16c();
    virtual void slot_170();
    virtual void slot_174();
    virtual void slot_178();
    virtual void slot_17c();
    virtual void slot_180();
    virtual bool slot_184();

    bool hasStateFlags(unsigned long long mask) const { return (stateFlags & mask) == mask; }
    bool isInAVehicle() const { return vehicle && hasStateFlags(256); }

    unsigned char unknown_004[1567];
    bool unknown_623;
    bool unknown_624;
    unsigned char unknown_625[339];
    int unknown_778;
    unsigned char unknown_77c[264];
    void *vehicle;
    unsigned char unknown_888[48];
    unsigned long long stateFlags;
    unsigned char unknown_8c0[592];
    Skills skills;

    static Player *s_player;
};

extern bool g_throwGrenadeEnded;

class Rtti;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const = 0;
    virtual void ctor(const StateMachine *machine) = 0;
    virtual void dtor(const StateMachine *machine) = 0;
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine) = 0;
    virtual void draw(const StateMachine *machine) = 0;
    virtual void draw2d(const StateMachine *machine) = 0;
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

class GSInGameMenu : public StateBase {
public:
    virtual ~GSInGameMenu();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void wakeup();

    static Rtti sRtti;
    static bool s_skipFadeIn;
    static bool s_switchFadeIn;

private:
    enum eState { STATE_ENTER = 0, STATE_OPEN = 1, STATE_CLOSE = 2 };

    int unknown_04;
    vox::EmitterHandle music;
    int state;
    int timer;
    int fadeDuration;
    int unknown_3c;
    long long time;
    vector2di mapPosition;
    vector2di screenSize;
    vector2di unknown_58;
    glf::Point<short> touches[2];
    vector2di unknown_68;
    vector2di gpsPosition;
    bool mapActive;
    bool saveNextTouch;
    bool unknown_7a;
    bool gpsPositionSet;
    bool scrolling;
    bool restartScroll;
    bool mapMoved;
    bool unknown_7f;
    bool goToMainMenu;
    bool openGunRack;
    bool unknown_82;
    bool unknown_83;
    bool drawWorld;
    bool openCustomerCare;
    glf::Point<short> touchCenter;
    int unknown_8c;
    int touchDistance;
    float mapZoom;
    float previousZoom;
    float minimumZoom;
    float maximumZoom;
    float zoomSpeed;
    int mapSize;
};

void GSInGameMenu::dtor(const StateMachine *)
{
    if (!Player::s_player->isInAVehicle() && !Player::s_player->unknown_623 && !Player::s_player->unknown_624
        && !Player::s_player->unknown_778)
        Player::s_player->slot_c4();
    SoundManager *sound = SoundManager::getInstance();
    sound->stop(music, 0.0f);
    sound->resetEmitterHandle(music);
    ScriptManager::getInstance()->resume();
    TouchScreenBase::s_touchScreenBase->clear();
    DayTime::Get()->paused = false;

    std::vector<int, GameAllocator<int> > levels;
    Player::s_player->skills.GetSkillsLevel(levels);
    int maximumSkills = 0;
    for (std::vector<int, GameAllocator<int> >::iterator it = levels.begin(); it != levels.end(); ++it) {
        if (*it >= 15)
            ++maximumSkills;
    }
    if (maximumSkills > 0)
        AchievementManager::getInstance()->recordMaxOutOneSkill();
    if (maximumSkills > 3)
        AchievementManager::getInstance()->recordMaxOutAllSkills();
    MenuMgr::getInstance()->unknown_c8 = false;
    SoundManager::getInstance()->resumeAllSounds();
    g_throwGrenadeEnded = true;
    GSFailSkipMenu::s_goingToCashShop = false;
}
