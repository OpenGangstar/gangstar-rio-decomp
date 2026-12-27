// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The constructor of the debug menu that spawns objects. It is kept apart from SpawnDebugs.cpp because it needs the
// string streams of the library. Layouts are partial; member names follow the menu.

typedef unsigned int size_t;

extern "C" size_t strlen(const char *text);

void CustomFree(void *memory, int hint);
int exchangeAndAdd(int *value, int amount); // unnamed in retail

namespace std {

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
};

template <class T> class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &assign(const T *text, size_t size);
    basic_string &operator=(const T *text) { return assign(text, Traits::length(text)); }
    const T *c_str() const { return data; }

    // What the destructor does, with _M_dispose expanded.
    void release() { rep()->release(); }

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];

        void _M_dispose(const Allocator &allocator);
        void release()
        {
            if (__builtin_expect(this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

class ios_base {
public:
    enum iostate { badbit = 1 };

protected:
    unsigned char unknown_00[20];
    int state;
    unsigned char unknown_18[112];
};

inline ios_base::iostate operator|(ios_base::iostate left, ios_base::iostate right)
{
    return ios_base::iostate(int(left) | int(right));
}

class ios : public ios_base {
public:
    void clear(iostate newState);
    void setstate(iostate newState) { clear(iostate(state | newState)); }
};

class ostream : virtual public ios {
public:
    ostream &operator<<(int value);
    ostream &operator<<(unsigned int value); // expanded in retail: the callee is what it calls
};

ostream &__ostream_insert(ostream &stream, const char *text, int size);
ostream &operator<<(ostream &stream, const char *text);

// What operator<< does with text. Retail calls the operator in the loop and expands it behind the loop.
inline ostream &insert(ostream &stream, const char *text)
{
    if (!text)
        stream.setstate(ios_base::badbit);
    else
        __ostream_insert(stream, text, char_traits<char>::length(text));
    return stream;
}

class stringbuf {
public:
    string str() const;

private:
    int unknown_00[10];
};

class istream : virtual public ios {
private:
    int unknown_04;
};

class iostream : public istream, public ostream {};

class stringstream : public iostream {
public:
    stringstream();
    ~stringstream();
    string str() const { return buffer.str(); }

private:
    stringbuf buffer;
};

template <class T, class Allocator> class vector {
public:
    void push_back(const T &value);
    size_t size() const { return last - first; }
    bool empty() const { return first == last; }
    T &operator[](size_t index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};

}

template <class T> class GameAllocator {
public:
    GameAllocator() {}
    ~GameAllocator() {}
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

inline void *operator new(size_t, void *place) throw() { return place; }

// A temporary string whose cleanup is expanded. In retail GCC stops inlining between the cleanup of two of the seven
// names in the constructor and that of the other five.
class ExpandedString {
public:
    ExpandedString(const char *text, const GameAllocator<char> &allocator = GameAllocator<char>())
    {
        new (storage) String(text, allocator);
    }
    ~ExpandedString() { get().release(); }
    operator const String &() { return get(); }

private:
    String &get() { return *reinterpret_cast<String *>(storage); }

    int storage[1];
};

namespace glf {
namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();

protected:
    // A node of the tree that groups the tweaks.
    struct Group {
        unsigned char unknown_00[28];
        Group *parent;
    };

    unsigned char unknown_04[56];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};
}
}

namespace glitch {
class IDevice;

namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(IDevice *device) : device(device) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, std::string &value);
    void setRangeDesc(const char *name, const char *range, const char *description);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    IDevice *device;
};
}
}

// The names of the fields are inferred.
struct MetatypeInfo {
    const char *name;
    int unknown_04[3];
    int kind;
    int unknown_14[4];
    std::vector<int, GameAllocator<int> > wantedLevels;
    int unknown_30[2];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    int unknown_00[4];
    std::vector<MetatypeInfo, GameAllocator<MetatypeInfo> > metatypes;
};

struct SpawnInfo {
    const char *name;
    int unknown_04[12];
};

extern SpawnInfo gSpawnInfos[];

class SpawnMgr {
public:
    unsigned char unknown_0000[57600];
    bool showSpawnCircle;
};

extern SpawnMgr gSpawnMgr;

extern std::string btn;

extern std::vector<int, GameAllocator<int> > g_NPCMetatype;
extern std::vector<int, GameAllocator<int> > g_CopMetatype;
extern std::vector<int, GameAllocator<int> > g_motoMetatype;
extern std::vector<int, GameAllocator<int> > g_boatMetatype;
extern std::vector<int, GameAllocator<int> > g_helicopterMetatype;
extern std::vector<int, GameAllocator<int> > g_airplaneMetatype;
extern std::vector<int, GameAllocator<int> > g_carMetatype;
extern std::vector<String, GameAllocator<String> > g_NPCName;
extern std::vector<String, GameAllocator<String> > g_CopName;
extern std::vector<String, GameAllocator<String> > g_motoName;
extern std::vector<String, GameAllocator<String> > g_boatName;
extern std::vector<String, GameAllocator<String> > g_helicopterName;
extern std::vector<String, GameAllocator<String> > g_airplaneName;
extern std::vector<String, GameAllocator<String> > g_carName;

class SpawnDebugs : public glitch::debugger::CTweakable {
public:
    SpawnDebugs(glitch::IDevice *device);
    virtual ~SpawnDebugs();
    void activateSpawnType(int type);
    virtual void onSetValue(const std::string &name);

private:
    int other;
    int npc;
    int cop;
    int moto;
    int boat;
    int helicopter;
    int airplane;
    int car;
    int item;
    int gameObject;
    int activeType;
    bool shutdown;
    bool addOther;
    bool addNpc;
    bool addVehicle;
    bool addItem;
    bool addGameObject;
    bool canDespawnOther;
    bool canDespawnNpc;
    bool canDespawnVehicle;
    bool canDespawnItem;
    bool canDespawnGameObject;
    bool spawnNpcInVehicle;
    bool activeSpawn;
};

SpawnDebugs::SpawnDebugs(glitch::IDevice *device)
    : CTweakable(device), other(-1), npc(-1), cop(-1), moto(-1), boat(-1), helicopter(-1), airplane(-1), car(-1),
      item(-1), gameObject(-1), activeType(0), shutdown(false), addOther(true), addNpc(true), addVehicle(true),
      addItem(true), addGameObject(true), canDespawnOther(true), canDespawnNpc(true), canDespawnVehicle(true),
      canDespawnItem(true), canDespawnGameObject(true), spawnNpcInVehicle(false), activeSpawn(false)
{
    instanceName = "Spawn";

    std::stringstream npcs;
    std::stringstream cops;
    std::stringstream motos;
    std::stringstream boats;
    std::stringstream helicopters;
    std::stringstream airplanes;
    std::stringstream cars;
    std::stringstream items;
    std::stringstream gameObjects;
    std::stringstream others;
    for (int i = 1; i < GameObjectManager::sGom.metatypes.size(); ++i) {
        MetatypeInfo &info = GameObjectManager::sGom.metatypes[i];
        switch (info.kind) {
        case 10:
            if (!info.wantedLevels.empty() && info.wantedLevels[0] >= 0) {
                cops << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
                if (cop == -1)
                    cop = i;
                g_CopMetatype.push_back(i);
                g_CopName.push_back(GameObjectManager::sGom.metatypes[i].name);
            } else {
                npcs << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
                if (npc == -1)
                    npc = i;
                g_NPCMetatype.push_back(i);
                g_NPCName.push_back(GameObjectManager::sGom.metatypes[i].name);
            }
            break;
        case 5:
            motos << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
            if (moto == -1)
                moto = i;
            g_motoMetatype.push_back(i);
            g_motoName.push_back(ExpandedString(GameObjectManager::sGom.metatypes[i].name));
            break;
        case 6:
            boats << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
            if (boat == -1)
                boat = i;
            g_boatMetatype.push_back(i);
            g_boatName.push_back(ExpandedString(GameObjectManager::sGom.metatypes[i].name));
            break;
        case 7:
        case 41:
            helicopters << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
            if (helicopter == -1)
                helicopter = i;
            g_helicopterMetatype.push_back(i);
            g_helicopterName.push_back(ExpandedString(GameObjectManager::sGom.metatypes[i].name));
            break;
        case 8:
            airplanes << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
            if (airplane == -1)
                airplane = i;
            g_airplaneMetatype.push_back(i);
            g_airplaneName.push_back(ExpandedString(GameObjectManager::sGom.metatypes[i].name));
            break;
        case 4:
            cars << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
            if (car == -1)
                car = i;
            g_carMetatype.push_back(i);
            g_carName.push_back(ExpandedString(GameObjectManager::sGom.metatypes[i].name));
            break;
        case 24:
            items << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
            if (item == -1)
                item = i;
            break;
        case 3:
        case 35:
        case 36:
        case 37:
        case 38:
        case 39:
            gameObjects << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
            if (gameObject == -1)
                gameObject = i;
            break;
        default:
            others << i << "=" << GameObjectManager::sGom.metatypes[i].name << ";";
            if (other == -1)
                other = i;
            break;
        }
    }

    pushGroup("manager");
    {
        std::stringstream types;
        insert(insert(insert(types << 0u, "="), gSpawnInfos[0].name), ";");
        insert(insert(insert(types << 1u, "="), gSpawnInfos[1].name), ";");
        insert(insert(insert(types << 2u, "="), gSpawnInfos[2].name), ";");
        insert(insert(insert(types << 3u, "="), gSpawnInfos[3].name), ";");
        insert(insert(insert(types << 4u, "="), gSpawnInfos[4].name), ";");
        insert(insert(insert(types << 5u, "="), gSpawnInfos[5].name), ";");
        registerVariable("showSpawnCircle", gSpawnMgr.showSpawnCircle);
        registerVariable("spawnType", activeType);
        setRangeDesc("spawnType", types.str().c_str(), "");
        activateSpawnType(0);
    }
    popGroup();

    pushGroup("NPCs");
    registerVariable("Add NPC tab", addNpc);
    registerVariable("Can despawn Npc", canDespawnNpc);
    registerVariable("Shutdown", shutdown);
    registerVariable("NPC", npc);
    setRangeDesc("NPC", npcs.str().c_str(), "");
    registerVariable("Spawn NPC", btn);
    registerVariable("Cop", cop);
    setRangeDesc("Cop", cops.str().c_str(), "");
    registerVariable("Spawn cop", btn);
    popGroup();

    pushGroup("Vehicles");
    registerVariable("Add vehicle tab", addVehicle);
    registerVariable("Can despawn vehicle", canDespawnVehicle);
    registerVariable("Do an active spawn", activeSpawn);
    registerVariable("Spawn NPC in vehicle", spawnNpcInVehicle);
    registerVariable("Moto", moto);
    setRangeDesc("Moto", motos.str().c_str(), "");
    registerVariable("Spawn Moto", btn);
    registerVariable("Boat", boat);
    setRangeDesc("Boat", boats.str().c_str(), "");
    registerVariable("Spawn Boat", btn);
    registerVariable("Helicopter", helicopter);
    setRangeDesc("Helicopter", helicopters.str().c_str(), "");
    registerVariable("Spawn Helicopter", btn);
    registerVariable("Airplane", airplane);
    setRangeDesc("Airplane", airplanes.str().c_str(), "");
    registerVariable("Spawn Airplane", btn);
    registerVariable("Car", car);
    setRangeDesc("Car", cars.str().c_str(), "");
    registerVariable("Spawn Car", btn);
    popGroup();

    pushGroup("Items");
    registerVariable("Add items tab", addItem);
    registerVariable("Can despawn item", canDespawnItem);
    registerVariable("Item", item);
    setRangeDesc("Item", items.str().c_str(), "");
    registerVariable("Spawn Item", btn);
    popGroup();

    pushGroup("GameObjects");
    registerVariable("Add GO tab", addGameObject);
    registerVariable("Can despawn GO", canDespawnGameObject);
    registerVariable("GameObject", gameObject);
    setRangeDesc("GameObject", gameObjects.str().c_str(), "");
    registerVariable("Spawn GO", btn);
    popGroup();

    pushGroup("Others");
    registerVariable("Add tab", addOther);
    registerVariable("Can despawn", canDespawnOther);
    registerVariable("Other", other);
    setRangeDesc("Other", others.str().c_str(), "Warning: some metatypes will crash the game.");
    registerVariable("Spawn Other", btn);
    popGroup();
}
