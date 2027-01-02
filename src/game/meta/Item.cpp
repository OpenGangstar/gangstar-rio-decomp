// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Reused from gangstar-mv-decomp (src/game/meta/Item.cpp) and adapted to Rio.

#include "../world/GameObjectType.h"
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

extern "C" {
long lrand48();
int sprintf(char *text, const char *format, ...);
char *strcat(char *text, const char *tail);
}

void *CustomAlloc(unsigned int size);
inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }
void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        void _M_dispose(const Alloc &allocator);
        Char *_M_grab(const Alloc &own, const Alloc &other);

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    basic_string(const basic_string &other);
    basic_string &operator=(const basic_string &other)
    {
        if (data != other.data) {
            const Alloc allocator = get_allocator();
            Char *text = other.rep()->_M_grab(allocator, other.get_allocator());
            rep()->_M_dispose(allocator);
            data = text;
        }
        return *this;
    }
    ~basic_string() { rep()->_M_dispose(get_allocator()); }
    const Char *c_str() const { return data; }
    __SIZE_TYPE__ size() const { return (reinterpret_cast<_Rep *>(data) - 1)->length; }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }
    Alloc get_allocator() const { return Alloc(); }

    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace std {
template <typename T>
class allocator {
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

namespace glf {
struct Rtti;
}

namespace glitch {
namespace core {

template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T getDistanceFromSQ(const vector3d &other) const;
    vector3d &operator*=(T scale)
    {
        X *= scale;
        Y *= scale;
        Z *= scale;
        return *this;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }

    T X, Y, Z;
};

float reciprocal_squareroot(float value);

inline void normalize(vector3d<float> &vector)
{
    const float length = vector.X * vector.X + vector.Y * vector.Y + vector.Z * vector.Z;
    // The switch keeps GCC from estimating how often the vector is not null.
    switch (length != 0.0f) {
    case false:
        break;
    default:
        vector *= reciprocal_squareroot(length);
    }
}

template <typename T>
class CMatrix4 {
public:
    CMatrix4() : is_identity(false) { makeIdentity(); }
    void makeIdentity();
    void setTranslationZ(T z)
    {
        is_identity = false;
        elements[14] = z;
    }

    T elements[16];
    bool is_identity;
};

class quaternion;

}

namespace video {
class IVideoDriver;
}

namespace collada {
class CColladaFactory;
}

class IReferenceCountedBase {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object); // Not inlined here.
void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(T *pointer, bool add_reference) : px(pointer)
    {
        if (px && add_reference)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

class ITimelineController {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void setClip(const char *name);
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void setLoop(bool loop);

    typedef void (*Callback)(ITimelineController *controller, void *data);

    int state;
    Callback callback;
    void *callback_data;
};

class ISceneNodeAnimator {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual ITimelineController *&getTimelineController();
};

// Circular intrusive list; the header is its own end.
struct AnimatorLink {
    // Compared as numbers, which is the operand order that retail has.
    bool empty() const { return reinterpret_cast<__SIZE_TYPE__>(next) == reinterpret_cast<__SIZE_TYPE__>(this); }

    AnimatorLink *next;
    AnimatorLink *previous;
    ISceneNodeAnimator *animator;
};

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual ~ISceneNode();
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    void setRelativeTransformation(const core::CMatrix4<float> &transformation);
    const AnimatorLink &getAnimators() const;
};

class ICameraSceneNode {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual const core::vector3d<float> &getPosition() const;
};
}
}

class b2Body;
class DataStream;

namespace Structs {

struct GameObjectBasic {
    GameObjectBasic() : unknown_0c(0), unknown_10(0), unknown_14(0) {}
    ~GameObjectBasic();
    void Read(DataStream &stream);

    int unknown_00;
    GameString unknown_04;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    int unknown_18[4];
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
    int unknown_38[11];
};

struct Marker : GameObjectBasic {
};

struct Item;

}

class DataStream {
public:
    int ReadInt();
    void ReadString(GameString &text);
};

struct Structs::Item : Structs::Marker {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        armor_type = stream.ReadInt();
        stream.ReadString(pickup_sound);
        amount = stream.ReadInt();
        respawn_delay = stream.ReadInt();
        weapon_type = stream.ReadInt();
    }

    int armor_type;
    GameString pickup_sound;
    int amount;
    int respawn_delay;
    int weapon_type;
};

class LevelObject;
class Character;

// The two bases own the virtual tables at +0 and +4; their retail names are not known.
class LevelObjectInterface {
public:
    virtual const glf::Rtti * GetRtti() const;
};

class LevelObjectListener {
public:
    virtual void notify(int, LevelObject *);
};

// Virtual functions follow the retail table. Return types that this file does not use are void.
class LevelObject : public LevelObjectInterface, public LevelObjectListener {
public:
    virtual glitch::scene::ISceneNode * grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual void getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
    virtual void getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual void getSpawnType();
    virtual void getReputationReward() const;
    virtual void getHighlightOffset() const;
    virtual void GetMeshID() const;
    virtual void GetMatID() const;
    virtual void GetTriID() const;
    virtual void GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void GetRotation() const;
    virtual void GetRight() const;
    virtual void GetFront() const;
    virtual void SetPosition(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual b2Body * getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual void isAlive() const;
    virtual void getSpeed() const;
    virtual void getLinearVelocity() const;
    virtual void getHeight() const;
    virtual void getLockScale() const;
    virtual void getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual void getSkinMesh();
    virtual void getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void getSunOcclusion();
    virtual void updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual void hasLod() const;
    virtual void canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    LevelObject(bool unknown);
    int getMapIcon() const;
    bool hasNodePool() const;
    int getNodePoolID() const;

    enum { ENABLED = 1, SHOWN = 2, TARGETED = 0x20, DROPPED = 0x200, DROPPED_FAR = 0x800 }; // Names are inferred.

    unsigned int flags;                    // +0x08
    class GameObjectManager *manager;      // +0x0c
    unsigned char unknown_10[20];
    glitch::scene::ISceneNode *scene_node; // +0x24
    unsigned char unknown_28[12];
    class ObjectSector *sector;            // +0x34
    unsigned char unknown_38[24];
    int metatype;                          // +0x50
    int unknown_54;
};

class Transformation : public LevelObject {
public:
    Transformation(bool unknown);
    virtual ~Transformation() {}
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void GetRotation() const;
    virtual void GetRight() const;
    virtual void GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    void Load(const Structs::Marker &data, glitch::collada::CColladaFactory *factory);

private:
    int unknown_58[12];
};

class ObjectSector {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void update(LevelObject *object);
};

class CLightFactory {
public:
    static glitch::collada::CColladaFactory *getInstance();
};

namespace GS3DStuff {
bool isInGame();
}

class GameObjectManager {
public:
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject *object, int list);
    void disable(LevelObject *object, bool unknown);

    static GameObjectManager sGom;

private:
    int unknown_00;
};

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    void manage(int pool, LevelObject *object, int unknown);
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject *object, bool animated);
    void deregisterForMapTracking(LevelObject *object);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    static void displayOnMinimap(LevelObject *object, bool shown, bool animated);
    void pokeWeaponSelector();
    void pokeHealthBar(bool unknown);

    unsigned char unknown_00[200];
    MiniMap *mini_map; // +0xc8
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance();
    void reduceWantedLevel(int amount);

    int unknown_00;
    int level;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ICameraSceneNode *getCamera() const;
};

class InGameTextLayout {
public:
    void setRacePosition(const char *text);
};

namespace std {

// The parts of the libstdc++ list and vector that this file uses.
struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position); // Unnamed in retail.
    void unhook();                        // Unnamed in retail.
};

template <typename T>
struct _List_node : _List_node_base {
    T value;
};

template <typename T, typename Alloc>
class list {
public:
    list() { reset(); }
    ~list() { freeNodes(); }
    void clear()
    {
        freeNodes();
        reset();
    }

    class iterator {
    public:
        explicit iterator(_List_node_base *node_) : node(node_) {}
        T &operator*() const { return static_cast<_List_node<T> *>(node)->value; }
        T *operator->() const { return &static_cast<_List_node<T> *>(node)->value; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    iterator begin() { return iterator(root.next); }
    iterator end() { return iterator(&root); }
    void push_back(const T &value)
    {
        _List_node<T> *node = static_cast<_List_node<T> *>(CustomAlloc(sizeof(_List_node<T>)));
        new (&node->value) T(value);
        node->hook(&root);
    }
    iterator erase(iterator position)
    {
        iterator following(position.node->next);
        position.node->unhook();
        CustomFree(static_cast<_List_node<T> *>(position.node), 0);
        return following;
    }

private:
    void reset()
    {
        root.next = &root;
        root.previous = &root;
    }
    void freeNodes()
    {
        _List_node<T> *node = static_cast<_List_node<T> *>(root.next);
        while (node != &root) {
            _List_node<T> *released = node;
            node = static_cast<_List_node<T> *>(node->next);
            CustomFree(released, 0);
        }
    }

    _List_node_base root;
};

// Only the calls that this file needs; retail keeps push_back and size out of line.
template <typename T>
class __normal_iterator {
public:
    explicit __normal_iterator(T *const &position) : current(position) {}

    T &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    T *const &base() const { return current; }

private:
    T *current;
};

template <typename T>
inline bool operator!=(const __normal_iterator<T> &left, const __normal_iterator<T> &right)
{
    return left.base() != right.base();
}

template <typename T, typename Alloc>
class vector {
public:
    typedef __normal_iterator<T> iterator;

    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    T &operator[](__SIZE_TYPE__ index) { return start[index]; }
    void push_back(const T &value);
    __SIZE_TYPE__ size() const;
    __SIZE_TYPE__ count() const { return finish - start; }
    void clear() { finish = start; }

private:
    T *start;
    T *finish;
    T *end_of_storage;
};

struct _Bit_reference {
    operator bool() const { return (*word & mask) != 0; }

    unsigned long *word;
    unsigned long mask;
};

struct _Bit_iterator {
    int operator-(const _Bit_iterator &other) const { return (word - other.word) * 32 + offset - other.offset; }

    unsigned long *word;
    unsigned int offset;
};

template <typename Alloc>
class vector<bool, Alloc> {
public:
    __SIZE_TYPE__ size() const { return finish - start; }
    _Bit_reference operator[](__SIZE_TYPE__ index);

private:
    _Bit_iterator start;
    _Bit_iterator finish;
    unsigned long *end_of_storage;
};

}

typedef std::vector<bool, GameAllocator<bool> > SwitchVector;

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

    static SwitchVector s_ballCollectibleSwitch;
    static SwitchVector s_carCollectibleSwitch;
    static SwitchVector s_cashCollectibleSwitch;

private:
    int unknown_00[2];
};

struct TrackingSpot {
    LevelObject *object;
    int icon;
    int id;
    int unknown_0c;
};

class MenuMgr {
    typedef std::list<TrackingSpot, GameAllocator<TrackingSpot> > TrackingSpotList;

public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void ReleaseTrackingSpot(LevelObject *object);
    InGameTextLayout *getInGameTextLayout() const { return in_game_text; }

    void RemoveTrackingSpot(LevelObject *object)
    {
        TrackingSpotList::iterator spot = tracking_spots.begin();
        const TrackingSpotList::iterator end = tracking_spots.end();
        while (spot != end) {
            TrackingSpotList::iterator following = spot;
            ++following;
            if (object == spot->object)
                tracking_spots.erase(spot);
            spot = following;
        }
    }

private:
    int unknown_00;
    InGameTextLayout *in_game_text;
    unsigned char unknown_08[244];
    TrackingSpotList tracking_spots; // +0xfc
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static void setDefaultMaterialTechnique(boost::intrusive_ptr<glitch::scene::ISceneNode> node, std::string mesh);
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[10];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name, const glitch::core::vector3d<float> *position); // Unnamed in retail.
};

class ConsumableItem {
public:
    bool isMaxed();
    void addOne();
};

class WeaponInfos;

class Weapon {
public:
    bool isGrenade() const;
    int getWeaponType() const;
    int getWeaponClass() const;
    void reload(WeaponInfos *infos);

    unsigned char unknown_00[80];
    int metatype; // +0x50
};

class Character : public LevelObject {
public:
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void selectWeapon(int weapon); // The slots from here on are named after their use.
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual struct Vehicle *getVehicle();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual Weapon *getCurrentWeapon();
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void addHealth(int amount, bool unknown);
};

struct Vehicle {
    unsigned char unknown_000[868];
    int turret; // The name is not known.
};

class Player : public Character {
public:
    static Player *s_player;
    static int s_collectibleTimer;

    static const unsigned long long IN_VEHICLE = 256;
    bool hasState(unsigned long long mask) const { return (state & mask) == mask; }

    void addCash(int amount, int duration);
    void setArmor(int amount);
    void encode();
    void decode();

    unsigned char unknown_058[1460];
    int armor_type;               // +0x60c
    unsigned char unknown_610[240];
    WeaponInfos *weapon_infos;    // +0x700
    unsigned char unknown_704[384];
    Vehicle *vehicle;             // +0x884
    unsigned char unknown_888[24];
    int armor;                    // +0x8a0
    unsigned char unknown_8a4[20];
    unsigned long long state;     // +0x8b8
    unsigned char unknown_8c0[636];
    int nitro_count;              // +0xb3c
    unsigned char unknown_b40[20];
    ConsumableItem *medkit;       // +0xb54
    ConsumableItem *bloodlust;    // +0xb58
    ConsumableItem *voodoo;       // +0xb5c
    ConsumableItem *defense;      // +0xb60
    unsigned char unknown_b64[48];
    int unknown_b94;
};

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void pickupWeapon(int weapon, int ammo, Character *character);
    Weapon *getWeaponInList(int weapon, WeaponInfos &infos);
    bool isBetterThan(int weapon, int other);
    bool isWeaponUsable(Character &character, Weapon *weapon);
};

class Item;

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    void recordDrink();
    void recordDroppedCash(int amount);
    void recordBadgesEscaped(int amount);
    void recordArmor(const Item &item);
    void recordHealthPack(const Item &item);
    void recordBloodlustPack(const Item &item);
    void recordVoodooScrollPack(const Item &item);
    void recordDefensePack(const Item &item);
    void recordNitroPack(const Item &item);
    void recordBallCollectible(const Item &item);
    void recordCarCollectible(const Item &item);
    void recordCashCollectible(const Item &item);

private:
    int unknown_00; // The real size is not known.
};

struct Mission {
    unsigned char unknown_00[188];
    float collected_cash; // +0xbc
};

class StoryManager {
public:
    static StoryManager *getInstance();
    bool isInMission() const;

    int unknown_00;
    Mission *mission;
};

typedef std::vector<Item *, GameAllocator<Item *> > ItemVector;

class Item : public Transformation {
public:
    Item(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual ~Item() {}
    virtual void Release();
    virtual void WarmUp();
    virtual void SetPosition(const glitch::core::vector3d<float> &position);
    virtual void Update(int elapsed);
    virtual void debug(glitch::video::IVideoDriver *driver);

    static Item *New(bool unknown);
    static Item *NewAndLoad(DataStream &stream, bool unknown);
    static Item *NewAndLoad(const Structs::Item &data, bool unknown);
    static void place(int metatype, glitch::core::vector3d<float> position);
    static Item *drop(int metatype, glitch::core::vector3d<float> position, int amount, bool scatter);
    static void removeAllPlacedItems();
    static void resetAchievementCounters();

    void Load(const Structs::Item &data);
    void show();
    void hide();
    void lock();
    void unlock();
    bool unlocked() const;
    void pickup(bool unknown);
    bool isUsable();
    void add(bool unknown);
    void addWeapon(int weapon, int ammo, bool select);
    void playPickupSound();
    void displayCounter();
    void animate(bool start, bool dropped);
    void removeGlow();
    int getWeaponType() const;
    int getId() const;

    static const glf::Rtti sRtti;
    static int s_numBallCollectible;
    static int s_numCarCollectible;
    static int s_numCashCollectible;
    static ItemVector s_ballCollectibles;
    static ItemVector s_carCollectibles;
    static ItemVector s_cashCollectibles;
    static ItemVector s_placedItems;

private:
    enum { NO_ICON = -1, NO_WEAPON = -1, NO_AMOUNT = -1 };

    // Names follow the function that each type leads to.
    enum Metatype {
        ARMOR_LIGHT = 17,
        ARMOR_HEAVY = 19,
        BLOODLUST = 53,
        CASH = 78,
        DROPPED_CASH = 79,
        BALL_COLLECTIBLE = 157,
        CAR_COLLECTIBLE = 158,
        CASH_COLLECTIBLE = 159,
        DEFENSE = 181,
        DRINK = 206,
        HEALTH_PACK = 247,
        MEDKIT = 273,
        CASH_BAG = 320,
        NITRO = 336,
        BADGE = 367,
        VOODOO_SCROLL = 522
    };

    bool skip_update;           // +0x88
    int weapon_type;            // +0x8c
    unsigned int respawn_delay; // +0x90
    unsigned int respawn_timer; // +0x94
    short amount;               // +0x98
    short armor_type;           // +0x9a
    bool collected;             // +0x9c
    GameString pickup_sound;    // +0xa0
    int id;                     // +0xa4
    static GameObjectType::Enum sType;
};

#define GAME_OBJECT_MANAGER_FILE "../../sources/Game/World/GameObjectManager.h"

// Creates the variant of an item that lies in the world, next to the position when it is scattered.
Item *Item::drop(int metatype, glitch::core::vector3d<float> position, int amount, bool scatter)
{
    switch (metatype) {
    case 1:
        metatype = 4;
        break;
    case 2:
        metatype = 3;
        break;
    case 8:
        metatype = 9;
        break;
    case 15:
        metatype = 16;
        break;
    case 51:
        metatype = 52;
        break;
    case CASH:
        if (amount)
            metatype = DROPPED_CASH;
        break;
    case 79:
        metatype = 78;
        break;
    case 80:
        metatype = 81;
        break;
    case 176:
        metatype = 179;
        break;
    case 177:
        metatype = 178;
        break;
    case 194:
        metatype = 195;
        break;
    case 196:
        metatype = 199;
        break;
    case 197:
        metatype = 198;
        break;
    case 200:
        metatype = 201;
        break;
    case 202:
        metatype = 205;
        break;
    case 203:
        metatype = 204;
        break;
    case 245:
        metatype = 246;
        break;
    case 248:
        metatype = 249;
        break;
    case 268:
        metatype = 269;
        break;
    case 294:
        metatype = 295;
        break;
    case 301:
        metatype = 302;
        break;
    case 309:
        metatype = 310;
        break;
    case 321:
        metatype = 322;
        break;
    case 326:
        metatype = 327;
        break;
    case 333:
        metatype = 334;
        break;
    case 379:
        metatype = 382;
        break;
    case 380:
        metatype = 381;
        break;
    case 401:
        metatype = 402;
        break;
    case 410:
        metatype = 411;
        break;
    case 416:
        metatype = 418;
        break;
    case 506:
        metatype = 509;
        break;
    case 507:
        metatype = 508;
        break;
    }

    Item *item = static_cast<Item *>(GameObjectManager::sGom.CreateGameObjectFromMetatype(metatype));
    if (scatter) {
        glitch::core::vector3d<float> offset(0.0f, 0.0f, 0.0f);
        offset.X = (lrand48() % 201 - 100) * 0.01f;
        offset.Y = (lrand48() % 201 - 100) * 0.01f;
        normalize(offset);
        offset *= 30.0f;
        offset += position;
        offset.Z += 75.0f;
        item->SetPosition(offset);
    } else {
        item->SetPosition(position);
    }
    if (amount != NO_AMOUNT)
        item->amount = amount;
    item->flags |= DROPPED | ENABLED;
    GameObjectManager::sGom.Add(item, 1);
    item->unlock();
    item->OnSpawn();
    return item;
}

const glf::Rtti *Item::GetRtti() const
{
    return &sRtti;
}

Item *Item::New(bool unknown)
{
    return new (GAME_OBJECT_MANAGER_FILE, 227, 1) Item(unknown);
}

Item *Item::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Item data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

Item *Item::NewAndLoad(const Structs::Item &data, bool unknown)
{
    Item *item = New(unknown);
    item->Load(data);
    item->WarmUp();
    return item;
}

void Item::Load(const Structs::Item &data)
{
    Transformation::Load(data, CLightFactory::getInstance());
    weapon_type = data.weapon_type;
    respawn_delay = data.respawn_delay;
    amount = data.amount;
    armor_type = data.armor_type;
    pickup_sound = data.pickup_sound;
    if (metatype == BADGE && WantedLevelManager::getInstance()->level == 0) {
        lock();
        respawn_timer = respawn_delay - 1;
    } else {
        unlock();
    }

    if (GS3DStuff::isInGame()) {
        switch (metatype) {
        case CASH_COLLECTIBLE:
            id = s_numCashCollectible;
            if (id < SaveGame::s_cashCollectibleSwitch.size() && SaveGame::s_cashCollectibleSwitch[id]) {
                lock();
                collected = true;
            }
            ++s_numCashCollectible;
            s_cashCollectibles.push_back(this);
            break;
        case BALL_COLLECTIBLE:
            id = s_numBallCollectible;
            if (id < SaveGame::s_ballCollectibleSwitch.size() && SaveGame::s_ballCollectibleSwitch[id])
                collected = true;
            ++s_numBallCollectible;
            s_ballCollectibles.push_back(this);
            break;
        case CAR_COLLECTIBLE:
            id = s_numCarCollectible;
            if (id < SaveGame::s_carCollectibleSwitch.size() && SaveGame::s_carCollectibleSwitch[id]) {
                lock();
                collected = true;
            }
            ++s_numCarCollectible;
            s_carCollectibles.push_back(this);
            break;
        }
    }
}

void Item::place(int metatype, glitch::core::vector3d<float> position)
{
    if (metatype == -1)
        return;
    Item *item = static_cast<Item *>(GameObjectManager::sGom.CreateGameObjectFromMetatype(metatype));
    item->SetPosition(position);
    item->flags |= ENABLED;
    GameObjectManager::sGom.Add(item, 1);
    item->unlock();
    s_placedItems.push_back(item);
}

void Item::removeAllPlacedItems()
{
    for (int i = 0; i < s_placedItems.count(); ++i) {
        s_placedItems[i]->dropSceneNode();
        GameObjectManager::sGom.disable(s_placedItems[i], false);
    }
    s_placedItems.clear();
}

void Item::resetAchievementCounters()
{
    s_numBallCollectible = 0;
    s_numCarCollectible = 0;
    s_numCashCollectible = 0;
}

Item::Item(bool unknown)
    : Transformation(unknown), skip_update(false), weapon_type(NO_WEAPON), respawn_delay(0), respawn_timer(-1), amount(0),
      collected(false), id(-1)
{
}

void Item::Release()
{
    dropSceneNode();
    LevelObject::Release();
}

glitch::scene::ISceneNode *Item::grabSceneNode(int, void ***, bool unknown)
{
    void **parameters = 0;
    Transformation::grabSceneNode(0, &parameters, unknown);
    glitch::scene::ISceneNode *node = scene_node;
    animate(true, metatype == DROPPED_CASH);
    return node;
}

void Item::dropSceneNode()
{
    Transformation::dropSceneNode();
}

void Item::setupSceneNode(int id, glitch::scene::ISceneNode *node, int count, void **parameters)
{
    LevelObject::setupSceneNode(id, node, count, parameters);
}

void Item::WarmUp()
{
    LevelObject::WarmUp();
    if (hasNodePool()) {
        SceneNodeManager *nodes = SceneNodeManager::getInstance();
        nodes->manage(getNodePoolID(), this, 0);
    }
}

void Item::SetPosition(const glitch::core::vector3d<float> &position)
{
    LevelObject::SetPosition(position);
    Transformation::SetPosition(position);
}

// Shows, hides and respawns the item with its distance to the camera and the wanted level.
void Item::Update(int elapsed)
{
    if (skip_update) {
        skip_update = false;
        return;
    }
    if (IsVisible())
        LevelObject::Update(elapsed);

    if (unlocked()) {
        if (metatype == BADGE && WantedLevelManager::getInstance()->level == 0) {
            lock();
            flags &= ~TARGETED;
            respawn_timer = respawn_delay - 1;
            MiniMap *mini_map = CHudManager::getInstance()->mini_map;
            if (mini_map)
                mini_map->deregisterForMapTracking(this);
            MenuMgr::getInstance()->ReleaseTrackingSpot(this);
            return;
        }

        const float distance = GetPosition().getDistanceFromSQ(CameraManager::getInstance()->getCamera()->getPosition());
        if (!(flags & SHOWN)) {
            if (distance <= 25000000.0f)
                show();
        } else if (distance > 25000000.0f) {
            if (flags & DROPPED)
                flags |= DROPPED_FAR;
            else
                hide();
        }
    } else if (metatype != BADGE || WantedLevelManager::getInstance()->level != 0) {
        respawn_timer += elapsed;
        if (respawn_timer >= respawn_delay && respawn_delay != 0) {
            unlock();
            flags |= TARGETED;
            MiniMap *mini_map = CHudManager::getInstance()->mini_map;
            if (mini_map)
                mini_map->registerForMapTracking(this, true);
            MenuMgr::getInstance()->AddTrackingSpot(this);
        }
    }
}

void Item::debug(glitch::video::IVideoDriver *)
{
}

void Item::show()
{
    grabSceneNode(0, 0, true);
    flags |= SHOWN;
    if (getMapIcon() != NO_ICON && metatype != BADGE) {
        CHudManager::displayOnMinimap(this, true, true);
        MenuMgr::getInstance()->RemoveTrackingSpot(this);
    }
    sector->update(this);
    manager->Add(this, 0);
}

void Item::hide()
{
    dropSceneNode();
    flags &= ~SHOWN;
    if (getMapIcon() != NO_ICON && metatype != BADGE) {
        CHudManager::displayOnMinimap(this, false, true);
        MenuMgr::getInstance()->RemoveTrackingSpot(this);
    }
    sector->update(this);
    manager->Add(this, 1);
}

void Item::lock()
{
    if (flags & DROPPED) {
        dropSceneNode();
        manager->disable(this, true);
        return;
    }
    if (flags & SHOWN)
        hide();
    respawn_timer = 0;
}

void Item::unlock()
{
    respawn_timer = respawn_delay;
}

bool Item::unlocked() const
{
    return respawn_timer >= respawn_delay && respawn_delay != 0;
}

void Item::pickup(bool unknown)
{
    if (unlocked() && isUsable()) {
        add(unknown);
        playPickupSound();
        displayCounter();
        lock();
    }
}

#define ITEM_COUNTER_FORMAT "%d/%d "

void Item::displayCounter()
{
    char text[64];
#define SHOW_COUNTER(TYPE, ITEMS, TEXT)                                                                       \
    if (metatype == TYPE) {                                                                                   \
        collected = true;                                                                                     \
        int count = 0;                                                                                        \
        for (ItemVector::iterator item = ITEMS.begin(); item != ITEMS.end(); ++item) {                        \
            if ((*item)->collected)                                                                           \
                ++count;                                                                                      \
        }                                                                                                     \
        sprintf(text, ITEM_COUNTER_FORMAT, count, ITEMS.size());                                              \
        strcat(text, Application::s_application->strings->getString(TEXT));                                   \
        if (MenuMgr::getInstance()->getInGameTextLayout())                                                    \
            MenuMgr::getInstance()->getInGameTextLayout()->setRacePosition(text);                             \
        Player::s_collectibleTimer = 1000;                                                                    \
    }
    SHOW_COUNTER(BALL_COLLECTIBLE, s_ballCollectibles, 12791)
    SHOW_COUNTER(CAR_COLLECTIBLE, s_carCollectibles, 12793)
    SHOW_COUNTER(CASH_COLLECTIBLE, s_cashCollectibles, 12790)
#undef SHOW_COUNTER
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
}

void Item::playPickupSound()
{
    if (pickup_sound.size())
        SoundManager::getInstance()->play(pickup_sound.c_str(), 0);
}

bool Item::isUsable()
{
    if (getWeaponType() != NO_WEAPON)
        return true;
    switch (metatype) {
    case ARMOR_LIGHT:
    case ARMOR_LIGHT + 1:
    case ARMOR_HEAVY:
        return amount > Player::s_player->armor;
    case BLOODLUST:
        return !Player::s_player->bloodlust->isMaxed();
    case MEDKIT:
        return !Player::s_player->medkit->isMaxed();
    case VOODOO_SCROLL:
        return !Player::s_player->voodoo->isMaxed();
    case DEFENSE:
        return !Player::s_player->defense->isMaxed();
    case CASH:
    case BALL_COLLECTIBLE:
    case CAR_COLLECTIBLE:
    case CASH_COLLECTIBLE:
    case CASH_BAG:
        return true;
    case DRINK:
    case HEALTH_PACK:
        return Player::s_player->getHealth() < Player::s_player->getMaxHealth();
    case NITRO: {
        Player *player = Player::s_player;
        player->decode();
        return player->nitro_count < 10;
    }
    case BADGE:
        return WantedLevelManager::getInstance()->level != 0;
    }
    return false;
}

int Item::getWeaponType() const
{
    return weapon_type;
}

void Item::addWeapon(int weapon, int ammo, bool select)
{
    WeaponManager *weapons = WeaponManager::getInstance();
    Player *player = Player::s_player;
    weapons->pickupWeapon(weapon, ammo, player);
    Weapon *added = weapons->getWeaponInList(weapon, *player->weapon_infos);
    if (!added->isGrenade()) {
        Weapon *current = player->getCurrentWeapon();
        const bool better = weapons->isBetterThan(weapon, player->getCurrentWeapon()->getWeaponType());
        const bool usable = weapons->isWeaponUsable(*player, added);
        const int added_class = added->getWeaponClass();
        const int current_class = current->getWeaponClass();
        const bool busy = player->vehicle && player->hasState(Player::IN_VEHICLE) && player->getVehicle()->turret;
        if (usable && (better || added_class == current_class || select) && !busy) {
            player->selectWeapon(weapon);
            player->getCurrentWeapon()->reload(player->weapon_infos);
            CHudManager::getInstance()->pokeWeaponSelector();
        }
    }
    player->unknown_b94 = 0;
}

int Item::getId() const
{
    return id;
}

void onDropAnimationFinished(glitch::scene::ITimelineController *controller, void *data);

// Counts the reference in place; retail does not call intrusive_ptr_add_ref here.
static inline boost::intrusive_ptr<glitch::scene::ISceneNode> shareNode(glitch::scene::ISceneNode *node)
{
    boost::intrusive_ptr<glitch::scene::ISceneNode> shared(node, false);
    if (node)
        node->grab();
    return shared;
}

void Item::animate(bool start, bool dropped)
{
    glitch::scene::ISceneNode *node = scene_node;
    Application::setDefaultMaterialTechnique(shareNode(node), "pickup_glow-mesh");
    if (start && node) {
        const glitch::scene::AnimatorLink &animators = node->getAnimators();
        if (!animators.empty()) {
            glitch::scene::ITimelineController *controller = animators.next->animator->getTimelineController();
            if (controller) {
                if (dropped) {
                    controller->setLoop(false);
                    controller->callback_data = this;
                    controller->callback = onDropAnimationFinished;
                } else {
                    controller->setLoop(true);
                    Application::setDefaultMaterialTechnique(node, "muzzle_flash-mesh");
                }
                controller->setClip("pickup");
            }
        }
    }
}

// Moves the glow out of sight.
void Item::removeGlow()
{
    if (scene_node) {
        boost::intrusive_ptr<glitch::scene::ISceneNode> glow(scene_node->getSceneNodeFromUID("pickup_glow-node").get());
        if (glow) {
            glitch::core::CMatrix4<float> transformation;
            transformation.setTranslationZ(10000.0f);
            glow->setRelativeTransformation(transformation);
        }
    }
}

GameObjectType::Enum Item::sType = GameObjectType::ITEM;
