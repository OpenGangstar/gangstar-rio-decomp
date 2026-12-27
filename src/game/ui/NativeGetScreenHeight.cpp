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

class Application {
public:
    void GetScreenDimensions(int &width, int &height) const;
    static Application *s_application;
};

// Height of the screen in a layout that is 1024 units wide.
void NativeGetScreenHeight(const gameswf::FunctionCall &call)
{
    int width, height;
    Application::s_application->GetScreenDimensions(width, height);
    float scale = 1024.0f / width;
    height = (int)(0.0f + height * scale + 1.0f);
    *call.result = gameswf::ASValue((double)height);
}
