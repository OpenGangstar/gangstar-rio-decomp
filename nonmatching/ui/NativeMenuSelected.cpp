// FLAGS: -fno-strict-aliasing
// Does not match: 6 of 25 words differ. Retail places the temporary ASValue at
// sp+4 and the converted double at sp+16; this source gives sp+12 and sp+0.
namespace gameswf {

class ASValue;
class ASObject;

class ASValue {
public:
    
    ASValue(double value) : type(2), flags(0) { __builtin_memcpy(&data, &value, sizeof(value)); }
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *text);
    double toNumber() const;
    void dropRefs();
    ASObject *toObject() const { return type == 5 ? data.object : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        double number;
        ASObject *object;
    } __attribute__((packed, aligned(4))) data;
};

// Only the value stack is known here.
struct ASEnvironment {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->values[firstArgument - index]; }

    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *environment;
    int argumentCount;  // unverified
    int firstArgument;
};

}

extern int s_MenuSelected;

void NativeMenuSelected(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(s_MenuSelected);
}
