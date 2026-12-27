// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The constructor is kept apart from RandomEncountersTweaks.cpp because retail expands the
// two manager singletons here and calls them there. Layouts are partial; member names are
// inferred.

typedef unsigned int size_t;

extern "C" {
size_t strlen(const char *text);
int memcmp(const void *left, const void *right, size_t size);
}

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
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &assign(const T *text, size_t size);
    basic_string &operator=(const T *text) { return assign(text, Traits::length(text)); }
    const T *c_str() const { return data; }
    size_t size() const { return rep()->length; }

    // Out of line in retail, except in the loop of lower_bound.
    int compare(const basic_string &other) const;
    int compareInline(const basic_string &other) const
    {
        const size_t ownSize = size();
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

        void _M_dispose(const Allocator &allocator);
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
};

ostream &__ostream_insert(ostream &stream, const char *text, int size);

inline ostream &operator<<(ostream &stream, const char *text)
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

// Offsets follow the retail call sites; the stream has no names in retail.
class stringstream {
public:
    stringstream();
    ~stringstream();
    ostream &output() { return *reinterpret_cast<ostream *>(output_stream); }
    string str() const { return buffer.str(); }

private:
    int unknown_00[2];
    int output_stream[1];
    stringbuf buffer;
    unsigned char unknown_34[136];
};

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
        iterator lowerBound(VariableNode *x, VariableNode *y, const std::string &name)
        {
            while (x) {
                if (!(x->name.compareInline(name) < 0)) {
                    y = x;
                    x = static_cast<VariableNode *>(x->left);
                } else {
                    x = static_cast<VariableNode *>(x->right);
                }
            }
            return iterator(y);
        }
        iterator find(const std::string &name)
        {
            iterator found = lowerBound(static_cast<VariableNode *>(header.parent), static_cast<VariableNode *>(&header), name);
            return found == end() || name.compare(found->name) < 0 ? end() : found;
        }
    private:
        int compare;
        std::_Rb_tree_node_base header;
        int count;
    };

    VariableMap variables;
    unsigned char unknown_1c[36];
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
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, std::string &value);

    void *instance;
};
}
}

class LevelObject;

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[96956];
    glitch::IDevice *device;
};

class ScriptManager {
public:
    ScriptManager();
    ~ScriptManager();

    static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }
    const char *getScriptNameFromID(int id) const;

private:
    int unknown_00;
};

struct RandomEncounter {
    unsigned char unknown_00[28];
    int script;
};

class RandomEncounterManager {
public:
    RandomEncounterManager();
    ~RandomEncounterManager();

    static RandomEncounterManager *getInstance()
    {
        static RandomEncounterManager s_randomEncounterManager;
        return &s_randomEncounterManager;
    }

    unsigned char unknown_00[8];
    int encounterCount;
    unsigned char unknown_0c[8];
    RandomEncounter *encounters;
};

extern bool gDebugRandomEncounter;
extern bool gDebugRESpot;
extern bool gDebugREMarker;

// Debug menu for the random encounters. A name written to one of the strings selects
// the encounter to act on.
class RandomEncountersTweaks : public glitch::debugger::CTweakable {
public:
    RandomEncountersTweaks();
    virtual ~RandomEncountersTweaks() {}
    virtual void onSetValue(const std::string &name);

private:
    int encounter;
    bool debugScript;
    bool teleportToParentMarker;
    std::string run;
    std::string rewind;
    std::string print;
    std::string teleport;
    std::string rewindActive;
    std::string printActive;
    std::string teleportToActive;
    LevelObject *spot;
};

RandomEncountersTweaks::RandomEncountersTweaks()
    : CTweakable(Application::s_application->device), encounter(-1), debugScript(false), teleportToParentMarker(false),
      run("{button}"), rewind("{button}"), print("{button}"), teleport("{button}"), rewindActive("{button}"),
      printActive("{button}"), teleportToActive("{button}"), spot(0)
{
    instanceName = "Random encounter";
    registerVariable("Debug random encounter", gDebugRandomEncounter);
    registerVariable("Debug marker", gDebugRESpot);
    registerVariable("Debug spot", gDebugREMarker);
    registerVariable("Debug script", debugScript);
    registerVariable("Teleport player to parent marker", teleportToParentMarker);

    std::stringstream choices;
    for (int i = 0; i < RandomEncounterManager::getInstance()->encounterCount; ++i) {
        const int script = RandomEncounterManager::getInstance()->encounters[i].script;
        if (script != -1) {
            choices.output() << i << "=" << ScriptManager::getInstance()->getScriptNameFromID(script) << ";";
            if (encounter == -1)
                encounter = i;
        }
    }
    registerVariable("Encounters", encounter);
    {
        const std::string text = choices.str();
        const char *choiceText = text.c_str();
        VariableMap::iterator node = variables.find("Encounters");
        if (node != variables.end()) {
            node->variable.choices = choiceText;
            node->variable.unknown_0c = "";
        }
    }

    registerVariable("Run encouter", run);
    registerVariable("Rewind encouter", rewind);
    registerVariable("Print encouter", print);
    registerVariable("Teleport to encouter", teleport);
    registerVariable("Rewind active encouter", rewindActive);
    registerVariable("Print active encouter", printActive);
    registerVariable("Teleport to active encouter", teleportToActive);
}
