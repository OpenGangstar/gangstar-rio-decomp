// FLAGS: -O3 -fsigned-char -fno-strict-aliasing
namespace gameswf {

class ASArray;

// Partial layout of a 12-byte script value.
class ASValue {
public:
    enum { OBJECT = 5 };

    ASValue() : type(0), flags(0) {}
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    bool isObject() const { return type == OBJECT; }
    ASArray *toArray() const { return type == OBJECT ? object : 0; }

private:
    signed char type;
    unsigned char flags;
    ASArray *object;
    int unknown_08;
};

class ASArray {
public:
    void push(const ASValue &value);
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

namespace std {

// Partial declaration of the GNU library: only the parts that are used here.
template <typename T>
class vector {
public:
    __SIZE_TYPE__ size() const { return last - first; }
    T &operator[](__SIZE_TYPE__ index) { return first[index]; }

private:
    T *first;
    T *last;
    T *endOfStorage;
};

}

// The names of the members are inferred.
struct PerfProfile {
    unsigned char unknown_000[172];
    std::vector<const char *> devices;
    unsigned char unknown_0b8[108];
};

extern std::vector<PerfProfile> gPerfProfiles;

void NativeGetProfileNumber(const gameswf::FunctionCall &call)
{
    gameswf::ASArray *names = 0;
    if (call.arg(0).isObject())
        names = call.arg(0).toArray();
    for (int i = 0; i < gPerfProfiles.size(); ++i)
        names->push(gameswf::ASValue(gPerfProfiles[i].devices[0]));
}
