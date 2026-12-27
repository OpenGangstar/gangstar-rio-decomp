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

class ScriptManager {
public:
    static ScriptManager *getInstance();

    unsigned char unknown_000[1664];
    int gameFinished;
};

void NativeGetGameIsFinished(const gameswf::FunctionCall &call)
{
    bool finished = ScriptManager::getInstance()->gameFinished == 1;
    *call.result = gameswf::ASValue(finished);
}
