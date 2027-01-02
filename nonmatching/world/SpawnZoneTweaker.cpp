// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// The SpawnZoneTweaker constructors are 880 bytes here and 872 in retail. "used" on the search of the variable map
// delays its expansion; the header of the range name and its length are then computed before the loop as in retail,
// and all stack slots agree. Before that the draft was 884 bytes.
//
// What is left: retail holds the address of the header in two pseudo registers, one that is spilled over the loop
// ([sp, #20]) and one behind the loop (r4, loaded once). GCC's copyrename4 pass merges the two here ("Coalesced
// pretmp.146 to prephitmp.155"), so the merged value lives in the stack slot and is loaded twice. The exchanged
// registers of the second comparison follow from that. With -fno-tree-copyrename r4 appears, but the rest changes, so
// the flag is not used.
//
// Attempts: eight. Without effect: a faithful copy of the library's tree and of its base class for the string header, a
// const header for size(), the length read through the base class, "extern template", and "used" on size, rep, compare,
// min, the disposal, the destructor and setRangeDesc, alone and in pairs. "used" on operator< as well gives 876
// bytes, but moves the "not found" block in line.
//
// Round 14, four attempts (23 forms), none adopted: the real library headers (884 bytes), the classes of
// PhysicTweaksConstructor.cpp with and without the extern template (880 or 884), late helpers of the base class (880 or 884),
// and -O2, no early inlining, a named key or a named end (860 to 884). Retail holds the address of the tree's header in two
// registers, one before the search loop and one after it. Here one variable on the stack serves both.
//
// Round 15, one attempt (eleven source forms), none adopted. Named header pointers in the destructor, in compare() and in size(),
// the other order of the two lengths, separate returns in find() and an iterator that is set to end() first keep 880
// bytes. A named key string gives 860. As a diagnosis, -fno-tree-copyrename gives 892, -fno-tree-pre 856, -fno-gcse 864 and
// -fno-if-conversion2 896 bytes. The two instructions that retail does not have are the second load of the header address
// from [sp, #20] behind the loop and, on the path for an empty tree, the store of this address to [sp, #20].
//
// Round 17, three attempts, none adopted. The first compared four sets of flags (also -finline-limit=300 with
// -fno-unit-at-a-time), which change nothing with -O3. With the library's own headers, "extern template" on map::find() gives the
// same 880 bytes as "used" gives here; that is a stand-in for other callers in retail's file. The second added instances of eleven
// other members: operator< gives 876 bytes, the search in the tree 688 and its lower bound 828. The third changed
// setRangeDesc() in ten forms (early return, constant iterator, named end, named string), always with the same bytes.
//
// Round 18, three attempts in scratch files with the library's own headers, none adopted. registerVariable() for an unsigned number
// and pushGroup() were defined in the file, as in retail, where they are the two unnamed copies. With a growth limit of 1,850 to 2,375
// instructions the function has the same 884 bytes as without them, otherwise 524 to 8,396. With an instance of map::find() it
// has again 880 bytes; instances of operator<, operator[] and lower_bound() are not better. The function has no smart pointer and no
// new expression, so the conversion to a member pointer and the exception specification of operator new do not apply.
//
// Round 21, two attempts, none adopted. 22 compiler flags, one at a time as a diagnosis, give 880 bytes or other differences. The dump of
// the register allocator shows why one variable cannot do: it lives through the search loop, where no register is free,
// so it is spilled as a whole. 30 forms that read the length and release the string through different pointer types keep the
// 880 bytes, or give another order with a base class read directly (192 or 197 instructions, retail 196, here 198).
//
// Round 22, six attempts (42, 31, 48, 45, 42 and 48 variants), none adopted. Different ways to read the length in the loop and
// behind it, different pointer types for the loop, the last comparison and the destructor, a local for the header behind the search,
// const pointers (also with -fstrict-aliasing), "used" on three members at a time, and separate helpers for the two comparisons. One
// form keeps two variables as retail does: the last comparison and the destructor read the header through a cast of rep() to another type,
// the loop does not. But it copies the address only behind the test for end(), where retail does it at the exit of the
// loop, and has 199 instructions. With a local right behind the search the copy is joined again after the tree passes.
//
// Round 27, six attempts (5, 15, 33, 28, 31 and 26 variants, compared on the C1 constructor), none adopted. The declarations of
// WorldTweakSwitchSelector.cpp with their stand-ins give the same 880 bytes and 216 instructions as this draft, and 884 without "used" on
// RegisterVariableName(). Higher limits for cloning with constant arguments clone setRangeDesc(), but the bytes stay the same.
// "used" on one to three members of the string, the map and the tweaker gives 880 or 884 bytes, and 876 with find() and operator<
// together. A member of its own for the range of the zone is no better. With these declarations copyrename4 joins the two variables too.
//
// Round 28, three attempts, none adopted. -fno-tree-copyrename (three forms, both constructors, 892 or 888 bytes) gives retail's
// load of r4 behind the loop, but it also separates the results of the comparisons and changes the stack slots, so the joining is
// not the only difference with this flag. Both variables are temporaries of the PRE pass (pretmp and prephitmp) with the same
// type; the dump shows no refusal for them, and none of them is a variable that the source names. Void pointers in rep(),
// size() and the destructor (23 forms, both constructors) keep 880 bytes. Different header types for the search loop, the last
// comparison and the destructor (35 forms on C1, the best three also on C2) give 860 to 880 bytes and never retail's order.
//
// Round 29, three attempts, none adopted. The levels of the string operations (18 forms on both constructors: "used" on operator=,
// the default constructor, length() and the empty header, also in pairs) do not change a word, because this function calls the
// assignment and the construction from a literal. The shape of the search loop and of the test behind it (27 forms on C1, nine of them also
// on C2) gives 860 to 924 bytes. Both together with a length that is read through a void pointer (14 forms on both, and
// -fno-cse-follow-jumps as a diagnosis, 884 bytes) give 880. A loop with "if (!x) break;" and that length correct the choice of
// registers in front of the loop and leave only the differences that follow from the joined header pointer.
//
// Round 30. The draft now has that loop and that length: still 880 bytes, and the code in front of the loop agrees. Three attempts
// (22, 22 and 18 forms, both constructors), none adopted, calculate the header through different pointer types, as in NativeGetString.
// With one type in size() and another in the destructor the temporaries are no longer shared, which gives 856 bytes. With a type of
// its own for the last comparison only, 876 bytes: the comparison then reads the length from the text pointer, where retail reads it
// through the header. With one type for the loop and another for the last comparison and the destructor, 860 bytes. A cast
// of the finished header changes nothing (880 bytes).
//
// Round 34, two attempts (3 and 2 forms, C1), none adopted. The inline dump shows setRangeDesc() as a clone made by constant
// propagation, but retail expands it, so no call betrays the clone; -fno-ipa-cp as a diagnosis keeps 880 bytes in both constructors and
// changes one word more. A header type of its own for the loop (a structure, a cast of the text minus 12, an array index): 860 bytes. The
// length read right behind the search: 876 bytes with one header type and 856 with two. In retail r4 cannot be another part of the spilled
// variable, because r4 still holds the tree node where [sp, #20] is written, so these are two variables.
//
// Round 36, two attempts (w08; 44 and 21 forms, both constructors), none adopted, always 880 bytes.
// - The allocator treats the search loop as a region of its own and gives a value a place outside the loop and one
//   inside it. That could explain the store in front of the loop and the load of r4 behind it with one variable, but
//   it does not: the outer value also counts the conflicts inside the loop, among them the tree node, which has r4
//   there. So retail has two names here, and GCC joins ours.
// - No effect: the last comparison turned round with && or ||, nested tests, returns or a bool, each with five forms
//   of setRangeDesc(); helpers that pass the iterator by reference, also expanded late; the place of the declaration
//   of "range". A helper with two returns is farther (174 instead of 182 instructions equal and in order).
//
// Round 36, second order (w08), two attempts (1 and 15 builds, both constructors) and dumps, none adopted, always 880 bytes.
// - In retail the empty tree jumps to +0x164, just behind the load of r4 at +0x160. So that load is the copy for the edge
//   from the loop to a PHI node, and the PHI node has another variable than the value in front of the loop.
// - copyrename4 refuses to join two variables that both have a symbol memory tag ("2 memory tags. No coalesce."), which would
//   give this copy. Only a pointer that is dereferenced itself gets such a tag, and the last pass that gives tags is PRE.
//   With "return rep()->length" in size() the variable in front of the loop has a tag, but the one of the PHI node does
//   not: at the end of PRE its value is still read through a copy, which goes away only afterwards. With the void
//   pointer in size() neither has one. Not found: a source that dereferences the PHI node's variable within PRE.
// - No effect: a written copy constructor of the iterator; as a diagnosis, 15 flags on the form with "rep()->length",
//   among them --param max-jump-thread-duplication-stmts=2. The three unrolling flags and two others are farther.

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
    // The length is the first member of the header. The void pointer is fitted.
    size_t size() const { const void *const header = rep(); return *static_cast<const size_t *>(header); }

    int compare(const basic_string &other) const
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
        iterator lowerBound(VariableNode *x, VariableNode *y, const std::string &name)
        {
            for (;;) {
                if (!x)
                    break;
                if (!(x->name.compare(name) < 0)) {
                    y = x;
                    x = static_cast<VariableNode *>(x->left);
                } else {
                    x = static_cast<VariableNode *>(x->right);
                }
            }
            return iterator(y);
        }
        __attribute__((used)) iterator find(const std::string &name)
        {
            iterator found = lowerBound(static_cast<VariableNode *>(header.parent), static_cast<VariableNode *>(&header), name);
            return found == end() || name.compare(found->name) < 0 ? end() : found;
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
