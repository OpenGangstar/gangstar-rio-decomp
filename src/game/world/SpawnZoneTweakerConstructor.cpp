// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// The constructors of SpawnZoneTweaker, kept apart from SpawnZoneTweaker.cpp because the declarations differ. Layouts
// are partial; the names of most members are inferred.
//
// - "used" on VariableMap::find() is a stand-in. It delays the expansion, as other callers in retail's file would.
//   Without it both constructors have 876 bytes.
// - Fitted: find() keeps the header of the name in a void pointer that is set on both ways. GCC's copyrename pass then
//   cannot join it with the value in front of the loop, and retail holds the two in different places. A pointer to the
//   length does not do it (880 bytes).
// - The header is not const. A read through a const pointer gets another rank in the reassoc pass, which exchanges the
//   operands of the last comparison of the lengths.

typedef unsigned int size_t;

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *left, const void *right, size_t size);
int sprintf(char *text, const char *format, ...);
}

int exchangeAndAdd(volatile int *value, int amount);  // __gnu_cxx::__exchange_and_add, unnamed in retail

namespace std {

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
    static int compare(const T *left, const T *right, size_t size) { return memcmp(left, right, size); }
};

template <class T> class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <class T> inline const T &min(const T &left, const T &right) { return right < left ? right : left; }

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &assign(const T *text, size_t size);
    basic_string &operator=(const T *text) { return assign(text, Traits::length(text)); }
    const T *c_str() const { return data; }
    void *header() const { return rep(); }
    size_t size() const { return rep()->length; }

    int compare(const basic_string &other) const { return compareKnown(rep(), other); }

    // compare() for a caller that has the header of this string already. The name is inferred.
    int compareKnown(void *header, const basic_string &other) const
    {
        const size_t ownSize = static_cast<_Rep *>(header)->length;
        const size_t otherSize = other.size();
        int result = Traits::compare(data, other.data, min(ownSize, otherSize));
        if (!result)
            result = ownSize - otherSize;
        return result;
    }

private:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *text() { return reinterpret_cast<T *>(this + 1); }
        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

}

namespace glf {
namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

protected:
    // What the menu knows about one registered variable.
    struct Variable {
        int unknown_00[2];
        std::string choices;
        std::string unknown_0c;
    };

    struct VariableNode : std::_Rb_tree_node_base {
        std::string name;
        Variable variable;
    };

    class VariableMap {
    public:
        struct iterator {
            explicit iterator(std::_Rb_tree_node_base *node) : node(node) {}
            VariableNode &operator*() const { return *static_cast<VariableNode *>(node); }
            VariableNode *operator->() const { return static_cast<VariableNode *>(node); }
            bool operator==(const iterator &other) const { return node == other.node; }
            bool operator!=(const iterator &other) const { return node != other.node; }

            std::_Rb_tree_node_base *node;
        };
        iterator end() { return iterator(&header); }
        // "used" is a stand-in: it delays the expansion, as other callers in retail's file would.
        __attribute__((used)) iterator find(const std::string &name)
        {
            VariableNode *x = static_cast<VariableNode *>(header.parent);
            VariableNode *y = static_cast<VariableNode *>(&header);
            // Fitted: the void pointer keeps the header behind the loop in a variable of its own.
            void *nameHeader;
            if (!x)
                nameHeader = name.header();
            while (x) {
                nameHeader = name.header();
                if (!(x->name.compare(name) < 0)) {
                    y = x;
                    x = static_cast<VariableNode *>(x->left);
                } else {
                    x = static_cast<VariableNode *>(x->right);
                }
            }
            const iterator found(y);
            return found == end() || name.compareKnown(nameHeader, found->name) < 0 ? end() : found;
        }
    private:
        int compare;
        std::_Rb_tree_node_base header;
        int count;
    };

    // A node of the tree that groups the tweaks.
    struct Group {
        unsigned char unknown_00[28];
        Group *parent;
    };

    VariableMap variables;
    unsigned char unknown_1c[32];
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
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, std::string &value);

    void setRangeDesc(const char *name, const char *range, const char *description)
    {
        VariableMap::iterator node = variables.find(name);
        if (node != variables.end()) {
            node->variable.choices = range;
            node->variable.unknown_0c = description;
        }
    }
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
}
}

class SpawnZone;

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96956];
    glitch::IDevice *device;
};

class SpawnMgr {
public:
    unsigned int getZoneCount() const { return lastZone - firstZone; }

private:
    unsigned char unknown_00000[57504];
    SpawnZone **firstZone;
    SpawnZone **lastZone;
};

extern bool gDebugSelectedSpawnZoneIndex;
extern bool g_debugSpawnPointParkedCars;
extern bool g_debugSpawnPointParkedBoats;
extern bool g_debugSpawnPointParkedPlanes;

class SpawnZoneTweaker;

// Unnamed copies that GCC made for one call each. They are registerVariable("Zone", gSelectedSpawnZoneIndex)
// and pushGroup("SpawnPoints").
void registerZoneIndex(SpawnZoneTweaker *tweaker);
void pushSpawnPointGroup(SpawnZoneTweaker *tweaker);

class SpawnZoneTweaker : public glitch::debugger::CTweakable {
public:
    SpawnZoneTweaker(SpawnMgr *manager);
    virtual ~SpawnZoneTweaker() {}
    virtual void onSetValue(const std::string &name);

private:
    SpawnMgr *manager;
    std::string button;  // name inferred
};

SpawnZoneTweaker::SpawnZoneTweaker(SpawnMgr *manager) : CTweakable(Application::s_application->device), manager(manager)
{
    instanceName = "Spawn zones";
    button = "{button}";
    registerZoneIndex(this);
    char range[256];
    sprintf(range, "[0,%i]", this->manager->getZoneCount() - 1);
    setRangeDesc("Zone", range, "");
    registerVariable("Desactivate this zone", button);
    registerVariable("Activate this zone", button);
    registerVariable("Debug this zone", gDebugSelectedSpawnZoneIndex);
    pushSpawnPointGroup(this);
    registerVariable("Debug ParkedCars", g_debugSpawnPointParkedCars);
    registerVariable("Debug ParkedBoats", g_debugSpawnPointParkedBoats);
    registerVariable("Debug ParkedPlanes", g_debugSpawnPointParkedPlanes);
    popGroup();
    registerVariable("Desactivate all zones", button);
    registerVariable("Activate all zones", button);
}
