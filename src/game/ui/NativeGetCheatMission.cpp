// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

extern "C" unsigned int strlen(const char *text);
extern "C" int sprintf(char *buffer, const char *format, ...);
extern "C" char *strcpy(char *destination, const char *source);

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
        local.length = 1;
        local.text[0] = 0;
        const int length = strlen(text);
        resize(length);
        Strcpy_s(data(), length + 1, text);
        hash = -1;
        unknown_13 = false;
    }
    ~String()
    {
        if (isOnHeap())
            free_internal(heap.text, heap.capacity);
    }
    void resize(int length);

private:
    bool isOnHeap() const { return local.length == -1; }
    char *data() { return isOnHeap() ? heap.text : local.text; }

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
    };
    int hash : 24;
    unsigned int unknown_13 : 1;
};

class StringI : public String {
public:
    StringI(const char *text) : String(text) {}
};

class RefCounted {
public:
    void addRef() const;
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
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(int from) : type(NUMBER), flags(0)
    {
        const double number = from;
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    ASValue(double number) : type(NUMBER), flags(0) { __builtin_memcpy(value.number, &number, sizeof(number)); }
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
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
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

// Tells holders of a weak pointer whether the object still exists.
struct WeakProxy {
    void release()
    {
        switch (--references) {
        case 0:
            free_internal(this, 0);
        }
    }

    int references;
    bool isAlive;
};

template <class T> class weak_ptr {
public:
    T *get() const
    {
        if (object && __builtin_expect(!proxy->isAlive, true)) {
            proxy->release();
            proxy = 0;
            object = 0;
        }
        return object;
    }

private:
    mutable WeakProxy *proxy;
    mutable T *object;
};

struct ASEnvironment {
    Player *getPlayer() const { return player.get(); }

    ASValue *values;
    unsigned char unknown_04[96];
    weak_ptr<Player> player;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    Player *getPlayer() const { return stack->getPlayer(); }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ASEnvironment *stack;
    int argument_count;
    int first_argument;
};

}

// Partial layout; the names of the members are inferred.
struct MissionEntry {
    enum Type { STORY = 0, SIDE = 1, RANDOM = 2, TUTORIAL = 3, NAMED = 4 };

    int unknown_00;
    int chapter;
    unsigned char unknown_08[16];
    int number;
    int type;
    const char *name;
};

class Mission {
public:
    const MissionEntry &mission(int index) const;

    unsigned char unknown_00[20];
    int current;
    unsigned char unknown_18[92];
    int chapterCount;
    int missionCount;
    int getMissionCount() const { return missionCount; }
    bool isCurrent(int i) const { return i == current; }
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *missions;
};

class StringManager {
public:
    const char *formatAmount(int amount, bool unknown, bool unknown2) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *stringManager;
};

class Player {
public:
    static Player *s_player;
    int getCash();

    unsigned char unknown_000[3084];
    bool hasUnlimitedCash; // Name inferred.
};

// The body of a function that matches in NativeGetCurrentCash.cpp. It emits no code here. As a second user of the
// strings and values of the script engine it keeps the compiler from expanding these before it estimates how often
// each block runs, which decides the order of the rarely used blocks of NativeGetCheatMission().
extern inline __attribute__((gnu_inline, used)) void NativeGetCurrentCash(const gameswf::FunctionCall &call)
{
    const int UNLIMITED_CASH = 99999999;

    Player *player = Player::s_player;
    StringManager *strings = Application::s_application->stringManager;
    gameswf::ASObject *output = call.arg(0).toObject();
    if (!player->hasUnlimitedCash) {
        output->setMember("CashNumber", (double)player->getCash());
        output->setMember("CashString", strings->formatAmount(player->getCash(), false, true));
    } else {
        output->setMember("CashNumber", (double)UNLIMITED_CASH);
        output->setMember("CashString", strings->formatAmount(UNLIMITED_CASH, false, true));
    }
}

// Lists every mission by chapter for the cheat menu.
void NativeGetCheatMission(const gameswf::FunctionCall &call)
{
    gameswf::ASObject *result = call.arg(0).toObject();
    const Mission *missions = StoryManager::getInstance()->missions;
    char chapterName[32] = { 0 };
    for (int chapter = 0; chapter < missions->chapterCount; ++chapter) {
        sprintf(chapterName, "mission_chapter_%i", chapter + 1);
        gameswf::ASArray *list = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
        for (int i = 0; !(i >= missions->getMissionCount()); ++i) {
            const MissionEntry &mission = missions->mission(i);
            const int number = missions->mission(i).chapter;
            if (chapter + 1 == number) {
                gameswf::ASObject *item = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(call.getPlayer());
                item->setMember("mission_id", i);
                char title[8] = { 0 };
                if (mission.type == MissionEntry::TUTORIAL)
                    sprintf(title, "C%iT%i", number, missions->mission(i).number);
                if (mission.type == MissionEntry::STORY)
                    sprintf(title, "C%iM%i", number, missions->mission(i).number);
                if (mission.type == MissionEntry::SIDE)
                    sprintf(title, "C%iS%i", number, missions->mission(i).number);
                if (mission.type == MissionEntry::RANDOM)
                    sprintf(title, "CRM%i", missions->mission(i).number);
                if (mission.type == MissionEntry::NAMED)
                    strcpy(title, missions->mission(i).name);
                item->setMember("title", title);
                item->setMember("status", missions->isCurrent(i));
                list->push(item);
            }
        }
        result->setMember(chapterName, list);
    }
}
