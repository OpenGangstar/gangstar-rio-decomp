// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=1280
// The inlining limits are fitted and stand for the size of retail's larger source file: without them NativeGetAchiev()
// has 7668 bytes in place of 5452.
// The two parameters limit the inline expansion as in retail: only the first three member names of category 0 and
// two calls of getPlayer are expanded, everything else calls StringI::StringI and getPlayer.
// The layers of SmartPointer and WeakPointer and the null test in operator delete decide which blocks GCC moves out
// of line.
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

class WeakProxy {
public:
    void addRef() { ++references; }
    void dropRef()
    {
        if (--references == 0)
            delete this;
    }
    bool isAlive() const { return alive; }
    static void operator delete(void *memory)
    {
        if (memory)
            free_internal(memory, 0);
    }

private:
    int references;
    bool alive;
};

template <class T> class SmartPointer {
public:
    void operator=(T *other) { set(other); }
    T *operator->() const { return pointer; }

private:
    void set(T *other)
    {
        if (other != pointer) {
            if (pointer)
                pointer->dropRef();
            pointer = other;
            if (pointer)
                pointer->addRef();
        }
    }

    T *pointer;
};

template <class T> class WeakPointer {
public:
    void checkProxy() const
    {
        if (object) {
            if (!proxy->isAlive()) {
                proxy = 0;
                object = 0;
            }
        }
    }
    T *get() const
    {
        checkProxy();
        return object;
    }

private:
    mutable SmartPointer<WeakProxy> proxy;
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
