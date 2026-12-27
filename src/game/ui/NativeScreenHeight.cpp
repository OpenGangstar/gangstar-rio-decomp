// FLAGS: -fno-strict-aliasing
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);


namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(TYPE_BOOL), flags(0) { data.boolean = value; }
    explicit ASValue(double value) : type(TYPE_NUMBER), flags(0) { memcpy(data.number, &value, sizeof(value)); }
    explicit ASValue(int value) : type(TYPE_NUMBER), flags(0)
    {
        double number = value;
        memcpy(data.number, &number, sizeof(number));
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    bool toBool() const;
    double toNumber() const;
    int toInt() const { return static_cast<int>(toNumber()); }

private:
    enum { TYPE_BOOL = 1, TYPE_NUMBER = 2 };

    unsigned char type;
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

extern int iWidth;
extern int iHeight;

void NativeScreenHeight(const gameswf::FunctionCall &call)
{
    // The interface is laid out for a width of 1024 units.
    float height = 0.0f + iHeight * (1024.0f / iWidth) + 1.0f;
    *call.result = gameswf::ASValue(static_cast<double>(height));
}
