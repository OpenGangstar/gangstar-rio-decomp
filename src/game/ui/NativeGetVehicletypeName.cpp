// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf {

class ASArray;

class ASValue {
public:
    enum Type { UNDEFINED = 0, NUMBER = 2, OBJECT = 5 };

    ASValue(const char *value) : type(UNDEFINED), flags(0) { setString(value); }
    ASValue(double value) : type(NUMBER), flags(0) { __builtin_memcpy(number, &value, sizeof(number)); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    ASArray *toArray() const { return type == OBJECT ? array : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        ASArray *array;
        int number[2];
    };
};

class ASArray {
public:
    void push(const ASValue &value);
};

struct ArgumentList {
    ASValue *data;
};

struct FunctionCall {
    ASValue *result;
    unsigned char unknown_04[8];
    ArgumentList *values;
    unsigned char unknown_10[4];
    int firstArgument;

    ASValue &argument(int index) const { return values->data[firstArgument + index]; }
};

}

void EraseArray(gameswf::ASArray *array);

struct VehicleInfo {
unsigned char unknown_00[72];
const char *modelName;;
const char *typeName;;
const char *brandName;;
};

// Only the member used here is named; the three string names are inferred.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17aec];
    VehicleInfo *vehicleInfo;
};

void NativeGetVehicletypeName(const gameswf::FunctionCall &call)
{
    gameswf::ASArray *names = call.argument(0).toArray();
    EraseArray(names);
    VehicleInfo *vehicle = Application::s_application->vehicleInfo;
    names->push(vehicle->brandName);
    names->push(vehicle->modelName);
    names->push(vehicle->typeName);
}
