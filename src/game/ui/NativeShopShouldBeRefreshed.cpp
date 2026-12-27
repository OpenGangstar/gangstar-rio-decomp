// FLAGS: -fno-strict-aliasing
namespace gameswf {

class ASValue;
class ASObject;

class ASValue {
public:
    ASValue(bool value) : type(1), flags(0) { data.boolean = value; }
    ASValue(double value) : type(2), flags(0) { data.number = value; }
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

class ShopLayout {
public:
    bool shouldBeRefreshed() const 
    {
        if (state < -1)
            return false;
        return state <= 2;
    }

    int unknown_00[3];
    int state;  // name inferred
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97020];
    ShopLayout *shopLayout;  // name inferred
};

void NativeShopShouldBeRefreshed(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(Application::s_application->shopLayout->shouldBeRefreshed());
}
