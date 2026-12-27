// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NOT MATCHING GSInGameMenu::translate: one compare has swapped operands at +0x7c.
// NOT MATCHING GSInGameMenu::_scrollMap: block order differs from +0x9c.
// NOT MATCHING GSInGameMenu::_zoomMap: block order differs from +0x9c.
// NOT MATCHING GSInGameMenu::UpdateMap: 16 of 156 words differ, a block and two registers are placed differently.
// NOT MATCHING GSInGameMenu::saveTouch: 3 of 52 words differ; retail keeps the center's x as an int until the store.
// The __builtin_expect only shows the block order of retail; its cause is unknown.
// Adapted from gangstar-mv-decomp src/game/ui/GSInGameMenu.cpp.

extern "C" {
void *memcpy(void *destination, const void *source, unsigned int size);
int printf(const char *format, ...);
}

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);
void CustomFree(void *pointer, int unknown_1);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}
inline void *operator new(unsigned int, void *pointer) throw()
{
    return pointer;
}

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer) { CustomFree(pointer, 0); }
};

namespace std {
struct _List_node_base {
    void hook(_List_node_base *position);

    _List_node_base *next;
    _List_node_base *previous;
};

template <class T> struct _List_node : public _List_node_base {
    T data;
};

template <class T, class Allocator> class list {
public:
    typedef _List_node<T> Node;

    class const_iterator {
    public:
        const_iterator(const _List_node_base *node) : node(node) {}
        const T &operator*() const { return static_cast<const Node *>(node)->data; }
        const_iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator==(const const_iterator &other) const { return node == other.node; }
        bool operator!=(const const_iterator &other) const { return other.node != node; }

    private:
        const _List_node_base *node;
    };

    list()
    {
        head.next = &head;
        head.previous = &head;
    }
    ~list()
    {
        Node *current = static_cast<Node *>(head.next);
        while (current != &head) {
            Node *next = static_cast<Node *>(current->next);
            CustomFree(current, 0);
            current = next;
        }
    }
    const_iterator begin() const { return head.next; }
    const_iterator end() const { return &head; }
    bool empty() const { return head.next == &head; }
    unsigned int size() const
    {
        int count = 0;
        for (const _List_node_base *node = head.next; node != &head; node = node->next)
            ++count;
        return count;
    }
    const T &front() const { return static_cast<const Node *>(head.next)->data; }
    const T &back() const { return static_cast<const Node *>(head.previous)->data; }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        new (&node->data) T(value);
        node->hook(&head);
    }

private:
    _List_node_base head;
};

template <class T, class Allocator> class vector {
public:
    typedef T *iterator;

    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    iterator begin() { return start; }
    iterator end() { return finish; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace glitch {
namespace core {
template <class T> struct vector2d {
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    bool operator==(const vector2d &other) const { return X == other.X && Y == other.Y; }
    bool operator!=(const vector2d &other) const { return X != other.X || Y != other.Y; }
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X, Y;
};
template <class T> struct vector3d;
}
}

typedef glitch::core::vector2d<int> vector2di;

namespace glf {
template <class T> struct Point {
    Point() {}
    Point(const T &x, const T &y) : x(x), y(y) {}
    Point &operator=(const Point &other)
    {
        x = other.x;
        y = other.y;
        return *this;
    }
    bool operator==(const Point &other) const { return x == other.x && y == other.y; }
    bool operator!=(const Point &other) const { return !(*this == other); }

    T x, y;
};

class App {
public:
    static App *GetInstance();

    unsigned char unknown_00[16];
    float stickX;
    float stickY;
};

class Console {
public:
    static void Println(const char *format, ...);
};

void AndroidLaunchCustomerCare();
}

typedef std::list<glf::Point<short> *, GameAllocator<glf::Point<short> *> > PointList;

namespace vox {
class EmitterHandle {
public:
    EmitterHandle()
        : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0)
    {
    }
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};
}

namespace gameswf {
class PlayerContext;
class Character;

void clearGlyphTextureCaches(PlayerContext *context);

class ASValue {
public:
    explicit ASValue(double value) : type(2), flags(0) { memcpy(payload.words, &value, sizeof(value)); }
    ~ASValue() { dropRefs(); }
    void dropRefs();

private:
    unsigned char type;
    unsigned char flags;
    union {
        int words[2]; // an unaligned double
        void *object;
    } payload;
};

class CharacterHandle {
public:
    CharacterHandle(Character *character);
    CharacterHandle(const CharacterHandle &other);
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
    void preloadGlyphs(CharacterHandle character);
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle getEmitter(const char *name, const glitch::core::vector3d<float> *position);
    vox::EmitterHandle play(const char *name, bool loop);
    void play(vox::EmitterHandle &emitter, bool loop, float fade);
    void stop(vox::EmitterHandle &emitter, float fade);
    void resetEmitterHandle(vox::EmitterHandle &emitter);
    bool isSoundPlaying(vox::EmitterHandle &emitter);
    void resumeAllSounds();
};

class ScreenPoint;
struct Touch;

class TouchScreenBase {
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
    virtual glf::Point<short> *getPosition(Touch *touch);
    virtual void slot_40();
    virtual void slot_44(Touch *touch);
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual std::list<Touch *, GameAllocator<Touch *> > getTouches();

    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class CControlManager {
public:
    void enterSniping(bool enable);
};

class Application {
public:
    void GetScreenDimensions(int &width, int &height) const;
    void GetScreenScaleFactors(float &x, float &y) const;
    void SetDrawAll(bool draw);

    unsigned char unknown_00000[97012];
    CControlManager *controlManager;

    static Application *s_application;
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
    void pause();
    void resume();
    Script *getScriptFromName(const char *name, Script::eType type) const;
    void WaitForStreaming(bool wait);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    void hide();
    void replaceWeaponSelectorByDefault();
};

class MenuLayout {
public:
    virtual void slot_00();
    virtual ~MenuLayout();
    virtual void update(int elapsed);
    virtual void draw();
};

class InGameTextLayout {
public:
    virtual ~InGameTextLayout();
    virtual void update(int elapsed);
    virtual void draw();

    void pause();
    void resume();
};

class InGameMenuLayout {
public:
    InGameMenuLayout();
    virtual ~InGameMenuLayout();
    virtual void update(int elapsed);
    virtual void draw();

    gameswf::RenderFX *flash;

private:
    int unknown_08[3];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void RemoveUnusedTexture();

    void enterInGameMenu()
    {
        if (!inGameMenu)
            inGameMenu = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1130) InGameMenuLayout;
        if (textLayout)
            textLayout->pause();
    }
    void exitInGameMenu()
    {
        if (textLayout)
            textLayout->resume();
        delete inGameMenu;
        inGameMenu = 0;
    }

    int unknown_00;
    InGameTextLayout *textLayout;
    unsigned char unknown_08[16];
    InGameMenuLayout *inGameMenu;
    unsigned char unknown_1c[172];
    bool unknown_c8;
    unsigned char unknown_c9[4];
    bool unknown_cd;
    float unknown_d0;
    float unknown_d4;
    float unknown_d8;
    unsigned char unknown_dc[8];
    int unknown_e4;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    double getTimeStamp() const;
    void popState();

    static bool s_isInInGameMenu;
};

class GS3DStuff {
public:
    static void draw();
    static int GetCurrentLocation();

    static bool s_skipFadeIn;
};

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

class SpawnMgr {
public:
    static SpawnMgr *Get();
    void Update(int elapsed);

    unsigned char unknown_0000[57633];
    bool isBusy; // inferred: the menu waits while it is set
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void setManualDestination(const vector2di &position);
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

extern bool gDrawDebugOnMap;
extern bool g_throwGrenadeEnded;
extern bool isInSniping;
extern vector2di xpe_vecTouch;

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
    GSInGameMenu();
    virtual ~GSInGameMenu();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void wakeup();

    static void skipFadeIn();
    static void switchFadein(bool fadeIn);
    void stopGameAndGoToMainMenu();
    void UpdateMap();
    void askForClosing();
    void InitMap();
    void setMapPosition(vector2di position);
    void translate(vector2di offset);
    void zoom(int distance);
    void _scrollMap(const PointList &points);
    void _zoomMap(const PointList &points);
    void _replacement();
    void saveTouch(const PointList &points);
    void setNewGPSPosition(vector2di position);
    void handleIpodChange();
    void playIgmMusic();
    bool HandleSetSoundValue();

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

void GSInGameMenu::UpdateMap()
{
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
    if (xpe_vecTouch != vector2di(0, 0)) {
        mapMoved = true;
        translate(xpe_vecTouch);
        xpe_vecTouch.X = 0;
        xpe_vecTouch.Y = 0;
        return;
    }
    TouchScreenBase *screen = TouchScreenBase::s_touchScreenBase;
    std::list<Touch *, GameAllocator<Touch *> > activeTouches = screen->getTouches();
    PointList points;
    if (activeTouches.empty()) {
        unknown_58 = vector2di(0, 0);
    } else {
        for (std::list<Touch *, GameAllocator<Touch *> >::const_iterator it = activeTouches.begin();
             it != activeTouches.end(); ++it) {
            screen->slot_44(*it);
            points.push_back(screen->getPosition(*it));
        }
    }
    if (mapActive) {
        if (saveNextTouch)
            saveTouch(points);
        else if (points.size() == 1)
            _scrollMap(points);
        else
            switch (points.size()) {
            case 2:
                _zoomMap(points);
            }
    }
    if (glf::App::GetInstance()->stickX != 0.0f || glf::App::GetInstance()->stickY != 0.0f) {
        _scrollMap(points);
        glf::App::GetInstance()->stickX = 0.0f;
        glf::App::GetInstance()->stickY = 0.0f;
    }
}

void GSInGameMenu::translate(vector2di offset)
{
    int limit = static_cast<int>(static_cast<float>(mapSize) * mapZoom);
    mapPosition.X += offset.X;
    mapPosition.Y += offset.Y;
    mapPosition.X = limit < mapPosition.X ? limit : (-limit < mapPosition.X ? mapPosition.X : -limit);
    mapPosition.Y = limit / 2 < mapPosition.Y ? limit / 2 : (-limit < mapPosition.Y ? mapPosition.Y : -limit);
    gameswf::ASValue arguments[2] = {gameswf::ASValue(static_cast<double>(mapPosition.X)),
                                     gameswf::ASValue(static_cast<double>(mapPosition.Y))};
    MenuMgr::getInstance()->inGameMenu->flash->getRootHandle().invokeMethod("CallBack_mapTranslation", arguments, 2);
}

void GSInGameMenu::_scrollMap(const PointList &points)
{
    if (glf::App::GetInstance()->stickX == 0.0f && glf::App::GetInstance()->stickY == 0.0f) {
        scrolling = true;
        float scaleX = 0.0f;
        float scaleY = 0.0f;
        Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
        const glf::Point<short> *point = points.front();
        short x = point->x;
        short y = point->y;
        if (restartScroll) {
            touches[0].x = x;
            touches[0].y = y;
            restartScroll = false;
        } else {
            int offsetX = static_cast<int>(static_cast<float>(x - touches[0].x) / scaleX);
            int offsetY = static_cast<int>(static_cast<float>(y - touches[0].y) / scaleY);
            printf("diff x %i, y %i\n", offsetX, offsetY);
            if (offsetX != 0 && offsetY != 0)
                mapMoved = true;
            touches[0].x = x;
            touches[0].y = y;
            translate(vector2di(offsetX, offsetY));
        }
    }
    if (glf::App::GetInstance()->stickX != 0.0f || glf::App::GetInstance()->stickY != 0.0f) {
        scrolling = true;
        float scaleX = 0.0f;
        float scaleY = 0.0f;
        Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
        int x = static_cast<int>(glf::App::GetInstance()->stickX * -10.0f);
        int y = static_cast<int>(glf::App::GetInstance()->stickY * -10.0f);
        if (!restartScroll) {
            int offsetX = static_cast<int>(static_cast<float>(x) / scaleX);
            int offsetY = static_cast<int>(static_cast<float>(y) / scaleY);
            printf("diff x %i, y %i\n", offsetX, offsetY);
            if (offsetX != 0 && offsetY != 0)
                mapMoved = true;
            touches[0].x = x;
            touches[0].y = y;
            translate(vector2di(offsetX, offsetY));
        } else {
            touches[0].x = x;
            touches[0].y = y;
            restartScroll = false;
        }
    }
}

void GSInGameMenu::_zoomMap(const PointList &points)
{
    restartScroll = true;
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
    const glf::Point<short> *first = points.front();
    const glf::Point<short> *second = points.back();
    float height = static_cast<float>(second->y - first->y) / scaleY;
    float width = static_cast<float>(second->x - first->x) / scaleX;
    int distance = static_cast<int>(width * width + height * height);
    if (scrolling) {
        touchDistance = distance;
        memcpy(&touches[0], first, sizeof(touches[0]));
        memcpy(&touches[1], second, sizeof(touches[1]));
        scrolling = false;
        touchCenter = glf::Point<short>((first->x + second->x) / 2, (first->y + second->y) / 2);
        return;
    }
    glf::Point<short> center((first->x + second->x) / 2, (first->y + second->y) / 2);
    if (touchCenter != center) {
        mapMoved = true;
        if (touches[0] != *first && touches[1] != *second && touchCenter != center) {
            glf::Point<short> offset(center.x - touchCenter.x, center.y - touchCenter.y);
            touchCenter = center;
            translate(vector2di(offset.x, offset.y));
            restartScroll = true;
        }
    }
    if (touchDistance != distance) {
        int change = distance - touchDistance;
        if (change != 0)
            mapMoved = true;
        zoom(change);
        touchDistance = distance;
        touchCenter = center;
        _replacement();
    }
}

void GSInGameMenu::saveTouch(const PointList &points)
{
    int index = 0;
    for (PointList::const_iterator it = points.begin(); it != points.end(); ++it) {
        const glf::Point<short> point = **it;
        touches[index++] = point;
    }
    if (__builtin_expect(points.size() == 2, 0)) {
        float height = static_cast<float>(touches[1].y - touches[0].y);
        float width = static_cast<float>(touches[1].x - touches[0].x);
        touchCenter = glf::Point<short>((touches[0].x + touches[1].x) / 2, (touches[0].y + touches[1].y) / 2);
        touchDistance = static_cast<int>(width * width + height * height);
    }
    saveNextTouch = false;
}
