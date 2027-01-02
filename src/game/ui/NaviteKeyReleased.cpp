// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining -fno-tree-vrp
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 50 of the 66 words of NaviteKeyReleased() differ.
// -fno-tree-vrp is fitted and stands for something in retail's source that is not known: without it 4 of the 66 words
// of NaviteKeyReleased() differ.
// The two extra flags and the assignment without a result are inferred from the register use in retail.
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
    void operator=(const ASValue &other);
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

extern bool XPERIAisSTU;
extern bool isKeyEnabled;
extern int keyReleased_CtoF;

// Hands the last released key to the menus, once.
void NaviteKeyReleased(const gameswf::FunctionCall &call)
{
    glf::App::GetInstance();
    const bool disabled = !XPERIAisSTU || !isKeyEnabled;
    if (disabled)
        *call.result = gameswf::ASValue(0);
    else
        *call.result = gameswf::ASValue(keyReleased_CtoF);
    keyReleased_CtoF = 0;
}
