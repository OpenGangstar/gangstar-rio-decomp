// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=1265
// NativeGetAchiev: 5448 bytes, retail 5452. The instructions and the stack layout are the same; the compiler places
// a few blocks elsewhere. Retail has the loop increment after the page of category 3 and the release of the
// weak pointer in category 0 out of line; this source has the increment after category 0 and the release in line.
// All 120 orders of the cases were tried; this one is the closest.
// The release would move out of line if GCC estimated the entry of the function about 27% higher relative to the loop.
// Also tried: "default" for the last case or as an extra one, further empty cases, an unsigned category, and while, do
// and continue forms of the loop. A returning default moves the release, but then other calls are expanded, with every
// limit from 1240 to 1300.
// The two parameters limit the inline expansion as in retail: only the first three member names of category 0 and
// two calls of getPlayer are expanded, everything else calls StringI::StringI and getPlayer.
// Sections of 100 retail instructions. "equal" ignores branch and literal addresses, "registers" counts instructions
// that differ only in registers or stack offsets.
//   offset  equal  registers  result      content
//   0x0        99          1  same shape  arguments, first five arrays
//   0x190     100          0  exact
//   0x320     100          0  exact
//   0x4b0      95          0  different   retail has the loop increment (5 instructions) here
//   0x640     100          0  exact
//   0x7d0     100          0  exact
//   0x960     100          0  exact
//   0xaf0      99          0  different   retail branches to free_internal, here it is in line
//   0xc80     100          0  exact
//   0xe10     100          0  exact
//   0xfa0      99          0  different   this source has the loop increment here
//   0x1130    100          0  exact
//   0x12c0     88         10  different   out-of-line blocks, free_internal
//   0x1450     63 in all: 41 equal, 18 registers; the end of the out-of-line blocks
// Tried in round 8, attempts used up for the three places that differ: dropRef and get with early returns, nested
// tests, helpers for the dead proxy, do and while loops, the category as a named value; "used" on dropRef, get,
// getPlayer (idea B) with limits from 1200 to 1320, and a returning default case, also with "used" on
// StringI::StringI or getPlayer. "used" on
// getPlayer changes nothing at this limit; the other variants give the same code or more differences.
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
    bool isOnHeap() const { return value.local.length == -1; }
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
        if (--references == 0)
            free_internal(this, 0);
    }
    bool isAlive() const { return alive; }

private:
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
    Player *getPlayer() const { return environment->player.get(); }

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
    struct Achievement {
        int category;
        unsigned char unknown_04[16];
        int description;
        int title;
    };

    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    Achievement *getAchievementFromID(int id) const;
    bool IsAchievementCompleted(int id);

    static int s_achievementCount;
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

// Lists the achievements for the menu, one page for each category.
void NativeGetAchiev(const gameswf::FunctionCall &call)
{
    gameswf::ASArray *pages = static_cast<gameswf::ASArray *>(call.arg(0).toObject());
    const int count = AchievementManager::s_achievementCount;
    new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    StringManager *strings = Application::s_application->strings;
    TrackEvent(glot::TrackingManager::GetInstance(), 9161, Player::s_player->level + 1);
    gameswf::ASArray *first = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    gameswf::ASArray *third = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    gameswf::ASArray *fourth = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    gameswf::ASArray *second = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    gameswf::ASArray *general = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    for (int category = 0; category < 5; ++category) {
        gameswf::ASObject *page = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(call.getPlayer());
        switch (category) {
        case 1:
            for (int id = 0; id < count; ++id) {
                AchievementManager::Achievement *achievement = AchievementManager::getInstance()->getAchievementFromID(id);
                if (achievement->category == 1) {
                    gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(call.getPlayer());
                    entry->setMember("txt_title", gameswf::ASValue(strings->getString(achievement->title)));
                    entry->setMember("txt_condition", gameswf::ASValue(strings->getString(achievement->description)));
                    entry->setMember("boo_completed", gameswf::ASValue(AchievementManager::getInstance()->IsAchievementCompleted(id)));
                    first->push(gameswf::ASValue(entry));
                }
            }
            page->setMember("achiev_page_title", gameswf::ASValue(strings->getString(12640)));
            page->setMember("achiev_pages", gameswf::ASValue(first));
            pages->push(gameswf::ASValue(page));
            break;
        case 3:
            for (int id = 0; id < count; ++id) {
                AchievementManager::Achievement *achievement = AchievementManager::getInstance()->getAchievementFromID(id);
                if (achievement->category == 3) {
                    gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(call.getPlayer());
                    entry->setMember("txt_title", gameswf::ASValue(strings->getString(achievement->title)));
                    entry->setMember("txt_condition", gameswf::ASValue(strings->getString(achievement->description)));
                    entry->setMember("boo_completed", gameswf::ASValue(AchievementManager::getInstance()->IsAchievementCompleted(id)));
                    third->push(gameswf::ASValue(entry));
                }
            }
            page->setMember("achiev_page_title", gameswf::ASValue(strings->getString(12654)));
            page->setMember("achiev_pages", gameswf::ASValue(third));
            pages->push(gameswf::ASValue(page));
            break;
        case 4:
            for (int id = 0; id < count; ++id) {
                AchievementManager::Achievement *achievement = AchievementManager::getInstance()->getAchievementFromID(id);
                if (achievement->category == 4) {
                    gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(call.getPlayer());
                    entry->setMember("txt_title", gameswf::ASValue(strings->getString(achievement->title)));
                    entry->setMember("txt_condition", gameswf::ASValue(strings->getString(achievement->description)));
                    entry->setMember("boo_completed", gameswf::ASValue(AchievementManager::getInstance()->IsAchievementCompleted(id)));
                    fourth->push(gameswf::ASValue(entry));
                }
            }
            page->setMember("achiev_page_title", gameswf::ASValue(strings->getString(12655)));
            page->setMember("achiev_pages", gameswf::ASValue(fourth));
            pages->push(gameswf::ASValue(page));
            break;
        case 2:
            for (int id = 0; id < count; ++id) {
                AchievementManager::Achievement *achievement = AchievementManager::getInstance()->getAchievementFromID(id);
                if (achievement->category == 2) {
                    gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(call.getPlayer());
                    entry->setMember("txt_title", gameswf::ASValue(strings->getString(achievement->title)));
                    entry->setMember("txt_condition", gameswf::ASValue(strings->getString(achievement->description)));
                    entry->setMember("boo_completed", gameswf::ASValue(AchievementManager::getInstance()->IsAchievementCompleted(id)));
                    second->push(gameswf::ASValue(entry));
                }
            }
            page->setMember("achiev_page_title", gameswf::ASValue(strings->getString(12647)));
            page->setMember("achiev_pages", gameswf::ASValue(second));
            pages->push(gameswf::ASValue(page));
            break;
        case 0:
            for (int id = 0; id < count; ++id) {
                AchievementManager::Achievement *achievement = AchievementManager::getInstance()->getAchievementFromID(id);
                if (achievement->category == 0) {
                    gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(call.getPlayer());
                    entry->setMember("txt_title", gameswf::ASValue(strings->getString(achievement->title)));
                    entry->setMember("txt_condition", gameswf::ASValue(strings->getString(achievement->description)));
                    entry->setMember("boo_completed", gameswf::ASValue(AchievementManager::getInstance()->IsAchievementCompleted(id)));
                    general->push(gameswf::ASValue(entry));
                }
            }
            page->setMember("achiev_page_title", gameswf::ASValue(strings->getString(12629)));
            page->setMember("achiev_pages", gameswf::ASValue(general));
            pages->push(gameswf::ASValue(page));
            break;
        }
    }
}
