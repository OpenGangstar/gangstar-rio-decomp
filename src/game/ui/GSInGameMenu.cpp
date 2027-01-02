// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted from gangstar-mv-decomp src/game/ui/GSInGameMenu.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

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

    vector2d &operator+=(const vector2d &other)
    {
        X += other.X;
        Y += other.Y;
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
    Point(T x, T y) : x(x), y(y) {}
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

namespace glitch {
namespace core {
template <class T> class rect;
}
}

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
    virtual void update(double time);
    virtual bool canUpdate() const;
    virtual float getLeftBound() const;
    virtual float getRightBound() const;
    virtual float getTopBound() const;
    virtual float getBottomBound() const;
    virtual void touchBegan(const glf::Point<short> &point, long id, int type);
    virtual void touchMoved(const glf::Point<short> &point, long id, int type);
    virtual void touchEnded(const glf::Point<short> &point, long id, int type);
    virtual void touchCancelled(const glf::Point<short> &, long id, int);
    virtual bool isRegionPressed(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float> &region) const;
    virtual glf::Point<short> *getTouchPoint(long id);
    virtual int getTouchType(long id);
    virtual void getFirstTouchPoint(long touch);
    virtual int getNumPoints(long id) const;
    virtual glf::Point<short> getTouchDisplacement(long id) const;
    virtual int getSwipeDirection(long id) const;
    virtual std::list<long, GameAllocator<long> > getTouchIDList() const;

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

class AIController;
class BoundingBox;
class Character;
class LevelObject;
class Rtti;
class Vector3;
class Vehicle;
class Weapon;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
}
namespace scene {
class ISceneNode;
}
namespace video {
class IVideoDriver;
}
}

class Player {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual bool takeCover(bool unknown);
    virtual void leaveCover(bool unknown);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int damage);
    virtual int damageAbsorbtion(int damage);
    virtual void notifyAttacked(LevelObject *attacker);
    virtual void addHealth(int amount, bool raiseMaximum);
    virtual AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;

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

const Rtti *GSInGameMenu::GetRtti() const
{
    return &sRtti;
}

void GSInGameMenu::wakeup()
{
    playIgmMusic();
}

GSInGameMenu::GSInGameMenu()
    : state(STATE_ENTER), timer(0), fadeDuration(0), unknown_3c(0), mapActive(false), saveNextTouch(false),
      unknown_7a(false), gpsPositionSet(false), scrolling(false), restartScroll(false), mapMoved(false),
      unknown_7f(false), goToMainMenu(false), openGunRack(false), unknown_83(false), drawWorld(false),
      openCustomerCare(false), touchDistance(0), mapZoom(1.0f), previousZoom(1.0f), minimumZoom(0.75f),
      maximumZoom(1.5f), zoomSpeed(0.002f * 0.002f), mapSize(512)
{
    CHudManager::getInstance()->replaceWeaponSelectorByDefault();
    MenuMgr::getInstance()->enterInGameMenu();
    StateMachine::s_isInInGameMenu = true;
    gameswf::clearGlyphTextureCaches(0);
    if (gDrawDebugOnMap)
        GS3DStuff::draw();
}

GSInGameMenu::~GSInGameMenu()
{
    MenuMgr::getInstance()->exitInGameMenu();
    MenuMgr::getInstance()->RemoveUnusedTexture();
    StateMachine::s_isInInGameMenu = false;
}

void GSInGameMenu::ctor(const StateMachine *)
{
    timer = fadeDuration = 350;
    ScriptManager::getInstance()->pause();
    music = SoundManager::getInstance()->getEmitter("map", 0);
    playIgmMusic();
    CHudManager::getInstance()->hide();
    TouchScreenBase::s_touchScreenBase->clear();
    InitMap();
    DayTime *dayTime = DayTime::Get();
    dayTime->paused = true;
    time = dayTime->time;
    if (GS3DStuff::GetCurrentLocation() == 2) {
        MenuMgr *menu = MenuMgr::getInstance();
        menu->unknown_cd = false;
        menu->unknown_d0 = 0.0f;
        menu->unknown_d4 = 0.0f;
        menu->unknown_d8 = 0.0f;
    }
}

void GSInGameMenu::update(StateMachine *)
{
    Application *application = Application::s_application;
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->update(static_cast<int>(StateMachine::getInstance()->getTimeStamp()));
    switch (state) {
    case STATE_ENTER:
        state = STATE_OPEN;
        application->SetDrawAll(false);
        CHudManager::getInstance()->hide();
        TouchScreenBase::s_touchScreenBase->clear();
        if (MenuMgr::getInstance()->textLayout) {
            glf::Console::Println("GSInGameMenu::update() : GSInGameMenu::Enter");
            MenuMgr::getInstance()->inGameMenu->flash->preloadGlyphs(gameswf::CharacterHandle(0));
        }
        break;
    case STATE_OPEN: {
        static int s_countdown = -1;
        if (s_countdown >= 0) {
            stopGameAndGoToMainMenu();
            if (++s_countdown >= 20)
                s_countdown = -1;
        } else if (!goToMainMenu && !SpawnMgr::Get()->isBusy) {
            MenuMgr::getInstance()->inGameMenu->update(static_cast<int>(StateMachine::getInstance()->getTimeStamp()));
            UpdateMap();
            if (openCustomerCare) {
                glf::AndroidLaunchCustomerCare();
                openCustomerCare = false;
            }
        } else if (!goToMainMenu && SpawnMgr::Get()->isBusy) {
            SpawnMgr::Get()->Update(1);
        } else {
            ++s_countdown;
        }
        break;
    }
    case STATE_CLOSE: {
        if (drawWorld) {
            application->SetDrawAll(true);
            drawWorld = false;
        }
        Script *script = ScriptManager::getInstance()->getScriptFromName("CloseInGameMenu", Script::TYPE_0);
        script->run();
        script->update(0);
        if (Player::s_player->isInSnipingHUD() && isInSniping)
            Application::s_application->controlManager->enterSniping(true);
        if (openGunRack) {
            Script *gunRack = ScriptManager::getInstance()->getScriptFromName("ShopSafeHouseGunRack", Script::TYPE_0);
            gunRack->run();
            gunRack->update(0);
        } else {
            Player::s_player->show(openGunRack);
        }
        GS3DStuff::s_skipFadeIn = true;
        StateMachine::getInstance()->popState();
        ScriptManager::getInstance()->WaitForStreaming(true);
        break;
    }
    }
}

void GSInGameMenu::draw(const StateMachine *)
{
}

void GSInGameMenu::draw2d(const StateMachine *)
{
    if (MenuMgr::getInstance()->textLayout)
        MenuMgr::getInstance()->textLayout->draw();
    if (state == STATE_OPEN && MenuMgr::getInstance()->unknown_e4 == -1 && MenuMgr::getInstance()->inGameMenu)
        MenuMgr::getInstance()->inGameMenu->draw();
}

void GSInGameMenu::skipFadeIn()
{
    s_skipFadeIn = true;
}

void GSInGameMenu::switchFadein(bool fadeIn)
{
    s_switchFadeIn = fadeIn;
}

void GSInGameMenu::askForClosing()
{
    state = STATE_CLOSE;
}

void GSInGameMenu::InitMap()
{
    int height, width;
    Application::s_application->GetScreenDimensions(width, height);
    screenSize.Y = height;
    screenSize.X = width;
}

void GSInGameMenu::setMapPosition(vector2di position)
{
    mapPosition = position;
}

void GSInGameMenu::translate(vector2di offset)
{
    int limit = static_cast<int>(static_cast<float>(mapSize) * mapZoom);
    mapPosition += offset;
    mapPosition.X = limit < mapPosition.X ? limit : (-limit < mapPosition.X ? mapPosition.X : -limit);
    mapPosition.Y = limit / 2 < mapPosition.Y ? limit / 2 : (-limit < mapPosition.Y ? mapPosition.Y : -limit);
    gameswf::ASValue arguments[2] = {gameswf::ASValue(static_cast<double>(mapPosition.X)),
                                     gameswf::ASValue(static_cast<double>(mapPosition.Y))};
    MenuMgr::getInstance()->inGameMenu->flash->getRootHandle().invokeMethod("CallBack_mapTranslation", arguments, 2);
}

void GSInGameMenu::zoom(int distance)
{
    previousZoom = mapZoom;
    if (distance < 0)
        mapZoom -= static_cast<float>(-distance) * zoomSpeed;
    else
        mapZoom += static_cast<float>(distance) * zoomSpeed;
    mapZoom = maximumZoom < mapZoom ? maximumZoom : (minimumZoom > mapZoom ? minimumZoom : mapZoom);
    gameswf::ASValue argument(static_cast<double>(mapZoom));
    MenuMgr::getInstance()->inGameMenu->flash->getRootHandle().invokeMethod("CallBack_mapZoom", &argument, 1);
}

void GSInGameMenu::_replacement()
{
    int offset = static_cast<int>((previousZoom - mapZoom) * 512.0f);
    translate(vector2di(offset, offset));
}

void GSInGameMenu::setNewGPSPosition(vector2di position)
{
    gpsPositionSet = true;
    gpsPosition = position;
    GPSManager::getInstance()->setManualDestination(gpsPosition);
}

void GSInGameMenu::handleIpodChange()
{
    if (!SoundManager::getInstance()->isSoundPlaying(music))
        SoundManager::getInstance()->play(music, true, 0.0f);
}

void GSInGameMenu::playIgmMusic()
{
    handleIpodChange();
}

bool GSInGameMenu::HandleSetSoundValue()
{
    if (!SoundManager::getInstance()->isSoundPlaying(music))
        music = SoundManager::getInstance()->play("map", true);
    return true;
}
