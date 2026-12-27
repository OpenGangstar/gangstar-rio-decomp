// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/ai/Behavior.cpp; the layout and the
// special behaviors follow the Rio bytes. Rio's Behavior has no virtual methods.
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);
extern "C" void *memset(void *destination, int value, unsigned int size);

void operator delete(void *) throw();
void operator delete[](void *) throw();
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);

inline void *operator new(unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

inline void *operator new[](unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

extern "C" int memcmp(const void *left, const void *right, unsigned int size);

void CustomFree(void *memory, int pool);

// Unnamed in the retail symbol table: adds to a counter and returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class C> struct char_traits {
    static unsigned int length(const C *text) { return __builtin_strlen(text); }
    static int compare(const C *left, const C *right, unsigned int count) { return memcmp(left, right, count); }
};

template <class T> inline const T &min(const T &a, const T &b) { return b < a ? b : a; }

// The subset of the libstdc++ copy-on-write string that is used here.
template <class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}
    basic_string(const basic_string &other);
    ~basic_string() { rep()->dispose(); }

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const C *text);
    basic_string &assign(const basic_string &other);

    const C *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }

    int compare(const C *text) const;

private:
    // The difference of two sizes, limited to the range of int.
    static int compareSizes(unsigned int left, unsigned int right)
    {
        const int difference = int(left - right);
        if (difference > 0x7fffffff)
            return 0x7fffffff;
        else if (difference < int(0x80000000))
            return int(0x80000000);
        else
            return int(difference);
    }

    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *characters() { return reinterpret_cast<C *>(this + 1); }
        void dispose()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }
    };

    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
int basic_string<C, Traits, Allocator>::compare(const C *text) const
{
    const unsigned int ownSize = size();
    const unsigned int otherSize = Traits::length(text);
    const unsigned int shared = min(ownSize, otherSize);
    int result = Traits::compare(data, text, shared);
    if (!result)
        result = compareSizes(ownSize, otherSize);
    return result;
}

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &left, const C *right)
{
    return left.compare(right) == 0;
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

#define BEHAVIOR_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/AI/Behavior.cpp"

class LevelObject;
class Behavior;

namespace Data {
struct BehaviorChild {
    int unknown_00;
    int behaviorId;             // +0x04
    unsigned int predicateSize; // +0x08
    int *predicate;             // +0x0c
    int scriptId;               // +0x10
    int list;                   // +0x14
};

struct Behavior {
    int unknown_00;
    int parentId;                    // +0x04
    GameString name;                 // +0x08
    unsigned int childCount;         // +0x0c
    BehaviorChild *children;         // +0x10
    int unknown_14;
    unsigned int enterPredicateSize; // +0x18
    int *enterPredicate;             // +0x1c
    unsigned int exitPredicateSize;  // +0x20
    int *exitPredicate;              // +0x24
    int enterScriptId;               // +0x28
    int exitScriptId;                // +0x2c
    int updateScriptId;              // +0x30
};
}

class Script {
public:
    enum eType { TYPE_0 = 0, TYPE_1 = 1 };
    void updateAI();

    unsigned char unknown_00[0x18];
    LevelObject *owner; // +0x18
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
    Script *getScript(int id, Script::eType type) const;
};

class BehaviorManager {
public:
    static BehaviorManager *getInstance();
    Behavior *getBehavior(int index) const;

    static Behavior *PLAYER;
    static Behavior *DIE;
    static Behavior *SHUTDOWN;
    static Behavior *CHARACTER;
};

class Predicate {
public:
    static bool evaluate(int *&program, const LevelObject *object, bool flag);
};

class Behavior {
public:
    class Child {
    public:
        Child();
        ~Child();
        void applyTransition(LevelObject *object) const;

        int behaviorId;
        int scriptId;
        Behavior *behavior;
        int *predicate;
        Script *transition;
    };

    Behavior(const Data::Behavior &data);
    ~Behavior();
    bool canEnter(const LevelObject *object) const;
    bool canExit(const LevelObject *object) const;
    void enter(LevelObject *object) const;
    void update(LevelObject *object) const;
    void exit(LevelObject *object) const;

    const Child *resolveChild(const LevelObject *object, int list) const;
    void resolveScripts();
    void resolveChildren();

private:
    int *enterPredicate;  // +0x00
    int *exitPredicate;   // +0x04
    int childCount[2];    // +0x08
    Child **children[2];  // +0x10
    Script *enterScript;  // +0x18
    Script *updateScript; // +0x1c
    Script *exitScript;   // +0x20
    int parentId;         // +0x24
    Behavior *parent;     // +0x28
    int enterScriptId;    // +0x2c
    int updateScriptId;   // +0x30
    int exitScriptId;     // +0x34
    GameString name;      // +0x38
};

Behavior::~Behavior()
{
    for (int list = 0; list < 2; list++) {
        for (int i = 0; i < childCount[list]; i++) {
            Child *&child = children[list][i];
            delete child;
            child = 0;
        }
        delete[] children[list];
        children[list] = 0;
    }
    delete[] enterPredicate;
    enterPredicate = 0;
    delete[] exitPredicate;
    exitPredicate = 0;
}

Behavior::Child::Child()
{
    behaviorId = -1;
    scriptId = -1;
    behavior = 0;
    predicate = 0;
    transition = 0;
}

Behavior::Child::~Child()
{
    if (predicate)
        delete[] predicate;
    predicate = 0;
}

void Behavior::Child::applyTransition(LevelObject *object) const
{
    if (transition) {
        transition->owner = object;
        transition->updateAI();
    }
}

void Behavior::resolveChildren()
{
    BehaviorManager *manager = BehaviorManager::getInstance();
    for (int list = 0; list < 2; ++list) {
        for (int i = 0; i < childCount[list]; ++i) {
            Child *child = children[list][i];
            child->behavior = manager->getBehavior(child->behaviorId);
        }
    }
    if (parentId != -1)
        parent = manager->getBehavior(parentId);
}

void Behavior::resolveScripts()
{
    ScriptManager *manager = ScriptManager::getInstance();
    if (enterScriptId != -1)
        enterScript = manager->getScript(enterScriptId, Script::TYPE_1);
    if (updateScriptId != -1)
        updateScript = manager->getScript(updateScriptId, Script::TYPE_1);
    if (exitScriptId != -1)
        exitScript = manager->getScript(exitScriptId, Script::TYPE_1);
    for (int list = 0; list < 2; ++list) {
        for (int i = 0; i < childCount[list]; ++i) {
            Child *child = children[list][i];
            if (child->scriptId != -1)
                child->transition = manager->getScript(child->scriptId, Script::TYPE_1);
        }
    }
}

bool Behavior::canEnter(const LevelObject *object) const
{
    int *program = enterPredicate;
    if (program && !Predicate::evaluate(program, object, false))
        return false;
    if (parent)
        return parent->canEnter(object);
    return true;
}

bool Behavior::canExit(const LevelObject *object) const
{
    int *program = exitPredicate;
    if (program && !Predicate::evaluate(program, object, false))
        return false;
    if (parent)
        return parent->canExit(object);
    return true;
}

void Behavior::enter(LevelObject *object) const
{
    if (enterScript) {
        enterScript->owner = object;
        enterScript->updateAI();
    }
    if (parent)
        parent->enter(object);
}

void Behavior::update(LevelObject *object) const
{
    if (updateScript) {
        updateScript->owner = object;
        updateScript->updateAI();
    }
    if (parent)
        parent->update(object);
}

void Behavior::exit(LevelObject *object) const
{
    if (exitScript) {
        exitScript->owner = object;
        exitScript->updateAI();
    }
    if (parent)
        parent->exit(object);
}

const Behavior::Child *Behavior::resolveChild(const LevelObject *object, int list) const
{
    for (int i = 0; i < childCount[list]; ++i) {
        int *program = children[list][i]->predicate;
        if ((!program || Predicate::evaluate(program, object, false)) &&
            children[list][i]->behavior->canEnter(object))
            return children[list][i];
    }
    return parent ? parent->resolveChild(object, list) : 0;
}
