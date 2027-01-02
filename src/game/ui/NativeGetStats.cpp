// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=240
// The inlining limits are fitted and stand for the size of retail's larger source file: without them NativeGetStats()
// has 1144 bytes in place of 1072.
// The two parameters limit the inline expansion as in retail; the expected value in dropRef keeps its block in line. The two
// returns of isOnHeap put the block that frees "title" behind the one of "value".
// Partial layouts; members without a name in the binary are named after their use.
extern "C" __SIZE_TYPE__ strlen(const char *text);

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);
int Strcpy_s(char *destination, unsigned int size, const char *source);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

// Short texts live in the object; a length byte of -1 marks one on the heap.
class String {
public:
    String(const char *text)
    {
        value.local.length = 1;
        value.local.text[0] = 0;
        if (text) {
            const int length = strlen(text);
            resize(length);
            Strcpy_s(data(), length + 1, text);
        }
        hash = -1;
        isHashCaseSensitive = false;
    }
    ~String()
    {
        if (isOnHeap())
            free_internal(value.heap.text, value.heap.capacity);
    }
    void resize(int length);

private:
    bool isOnHeap() const
    {
        if (value.local.length == -1)
            return true;
        return false;
    }
    char *data() { return isOnHeap() ? value.heap.text : value.local.text; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    } value;
    int hash : 24;
    bool isHashCaseSensitive : 1; // uncertain
};

class StringI : public String {
public:
    StringI(const char *text) : String(text) {}
};

class RefCounted {
public:
    void addRef() const;
};

// Keeps track of whether the object that a weak pointer names still exists.
class WeakProxy {
public:
    void dropRef()
    {
        if (isLastReference())
            free_internal(this, 0);
    }
    bool isAlive() const { return alive; }

private:
    // Inferred, as are the two returns.
    bool isLastReference()
    {
        if (--references == 0)
            return true;
        return false;
    }

    int references;
    bool alive;
};

template <class T> class WeakPointer {
public:
    T *get() const
    {
        if (object && !proxy->isAlive()) {
            proxy->dropRef();
            proxy = 0;
            object = 0;
        }
        return object;
    }

private:
    mutable WeakProxy *proxy;
    mutable T *object;
};

class ASObject : public RefCounted {
public:
    ASObject(Player *player);
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[56];
};

class ASArray : public ASObject {
public:
    ASArray(Player *player);
    void push(const ASValue &value);

private:
    unsigned char unknown_3c[36];
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(ASObject *object) : type(OBJECT), flags(0)
    {
        value.object = object;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        ASObject *object;
        int words[2];
    } value;
};

struct Environment {
    ASValue *values;
    unsigned char unknown_04[96];
    WeakPointer<Player> player;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->values[firstArgument - index]; }
    Player *getPlayer() const;

    ASValue *result;
    int unknown_04;
    int unknown_08;
    Environment *environment;
    int argumentCount;
    int firstArgument;
};

}

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

class AchievementManager {
public:
    struct Stat {
        char *formatString(char *buffer);

        bool isVisible() const { return flags & 1; }

        int flags; // Bit 0 marks a value that the menu shows.
        int unknown_04;
        int title;
    };

    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    Stat *getConstStatFromID(int id);

    static int getStatCount() { return s_statCount; }

    static int s_statCount;
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[1660];
    int level; // uncertain; tracking events report it plus one
};

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}

// File-local in retail.
void TrackEvent(glot::TrackingManager *manager, int event, int level);

// Lists the title and the value of every visible statistic for the menu.
void NativeGetStats(const gameswf::FunctionCall &call)
{
    gameswf::ASObject *result = call.arg(0).toObject();
    gameswf::ASArray *stats = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    TrackEvent(glot::TrackingManager::GetInstance(), 9164, Player::s_player->level + 1);
    StringManager *strings = Application::s_application->strings;
    for (int id = 0; id < AchievementManager::getStatCount(); ++id) {
        gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(call.environment->player.get());
        AchievementManager::Stat *stat = AchievementManager::getInstance()->getConstStatFromID(id);
        if (stat->isVisible()) {
            entry->setMember("title", gameswf::ASValue(strings->getString(stat->title)));
            char text[32];
            entry->setMember("value", gameswf::ASValue(stat->formatString(text)));
            stats->push(gameswf::ASValue(entry));
        }
    }
    result->setMember("stats", gameswf::ASValue(stats));
}
