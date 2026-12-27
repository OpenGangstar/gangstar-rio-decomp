// FLAGS: -fno-strict-aliasing
namespace gameswf {
class ASArray;

class ASValue {
public:
    enum Type { UNDEFINED = 0, OBJECT = 5 };

    ASValue(const char *value) : type(UNDEFINED), flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }
    void setString(const char *value);
    void dropRefs();
    ASArray *toArray() const { return type == OBJECT ? payload.array : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        ASArray *array;
        int unknown_04[2];
    } payload;
};

class ASArray {
public:
    void push(const ASValue &value);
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

void EraseArray(gameswf::ASArray *array);

// Partial layout; the class name is not known.
struct BodyPartNames {
    unsigned char unknown_00[84];
    const char *name_54;
    const char *name_58;
    const char *name_5c;
};

class Application {
public:
    unsigned char unknown_00[97004];
    BodyPartNames *bodyPartNames;

    static Application *s_application;
};

void NativeGetBodyPartsName(const gameswf::FunctionCall &call)
{
    gameswf::ASArray *names = call.arg(0).toArray();
    EraseArray(names);
    BodyPartNames *parts = Application::s_application->bodyPartNames;
    names->push(parts->name_54);
    names->push(parts->name_5c);
    names->push(parts->name_58);
}
