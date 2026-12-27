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
    enum OrientationSetting { Orientation_0, Orientation_1, Orientation_2 };
    void SetOrientationSetting(OrientationSetting setting);
    static Application *s_application;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    unsigned char unknown_00[8];
};

void NativeSetOrientation(const gameswf::FunctionCall &call)
{
    int setting = (int)call.arg(0).toNumber();
    if (setting == 0)
        Application::s_application->SetOrientationSetting(Application::Orientation_0);
    else if (setting == 2)
        Application::s_application->SetOrientationSetting(Application::Orientation_2);
    else
        Application::s_application->SetOrientationSetting(Application::Orientation_1);
    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}
