// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(TYPE_BOOL), flags(0) { data.boolean = value; }
    explicit ASValue(double value) : type(TYPE_NUMBER), flags(0) { memcpy(data.number, &value, sizeof value); }
    explicit ASValue(int value) : type(TYPE_NUMBER), flags(0)
    {
        double number = value;
        memcpy(data.number, &number, sizeof number);
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    double toNumber() const;
    int toInt() const { return static_cast<int>(toNumber()); }

private:
    enum { TYPE_BOOL = 1, TYPE_NUMBER = 2 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // an unaligned double
        void *object;
    } data;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return (*stack)[firstArgument + index]; }

    ASValue *result;
    void *thisPointer;
    void *environment;
    ASValue **stack;
    int argumentCount;
    int firstArgument;
};

}

namespace glf {
class App {
public:
    static App *GetInstance();
};
}

extern bool isGLSbuild;

void NaviteGetGLSBuild(const gameswf::FunctionCall &call)
{
    gameswf::ASValue &result = *call.result;
    glf::App::GetInstance();
    result = gameswf::ASValue(isGLSbuild);
}
