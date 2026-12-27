// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

namespace gameswf {
class ASObject;

void free_internal(void *memory, unsigned int size);

// A string of 20 bytes: short text in place, or a size and a pointer.
class StringI {
public:
    StringI(const char *text);
    ~StringI()
    {
        if (length == -1)
            free_internal(heap.text, heap.capacity);
    }

private:
    union {
        signed char length; // -1 for text on the heap.
        char inPlace[20];
        struct {
            int unknown_00;
            int unknown_04;
            int capacity;
            void *text;
        } heap;
    };
};
}

namespace gameswf {
// Partial value: a type tag, a flag byte and an eight-byte payload.
class ASValue {
public:
    ASValue(double value) : type(2), flags(0) { memcpy(payload.number, &value, sizeof value); }
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == 5 ? payload.object : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        int number[2]; // An unaligned double.
        ASObject *object;
    } payload;
};

struct ASEnvironment {
    ASValue *stack;
};

class FunctionCall {
public:
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ASEnvironment *environment;
    int argumentCount;
    int firstArgument;
};
}

namespace gameswf {
class ASObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);
};
}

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

// Writes the cash of the player into the script object.
void NativeGetCurrentCash(const gameswf::FunctionCall &call)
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
