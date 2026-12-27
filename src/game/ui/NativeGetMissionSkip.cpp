// FLAGS: -fno-strict-aliasing
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

namespace gameswf {
// Partial value: a type tag, a flag byte and an eight-byte payload.
class ASValue {
public:
    explicit ASValue(bool value) : type(1), flags(0) { payload.boolean = value; }
    explicit ASValue(double value) : type(2), flags(0) { memcpy(payload.number, &value, sizeof(value)); }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    double toNumber() const;

private:
    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // an unaligned double
        void *object;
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

// Partial layout.
class Mission {
public:
    int getSkip()
    {
        decode();
        return skip;
    }

private:
    void decode();

    unsigned char unknown_00[56];
    int skip;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int unknown_00;
    Mission *mission;
};

void NativeGetMissionSkip(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue((double)StoryManager::getInstance()->mission->getSkip());
}
