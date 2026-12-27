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

namespace vox {
class EmitterHandle {
public:
    EmitterHandle();
    ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    unsigned char unknown_00[36];
    int unknown_24;
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name); // unnamed in retail; the name is inferred
    bool isSoundPlaying(vox::EmitterHandle &handle);
    void stop(vox::EmitterHandle &handle, float fadeTime);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[96];
    float controlSensitivity;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

void NativeSetControlSensitivity(const gameswf::FunctionCall &call)
{
    float sensitivity = call.arg(0).toNumber();
    MenuMgr *menu = MenuMgr::getInstance();
    if (sensitivity < 0.1f)
        sensitivity = 0.1f;
    menu->controlSensitivity = sensitivity * 2.0f;

    static vox::EmitterHandle sound;
    if (SoundManager::getInstance()->isSoundPlaying(sound))
        SoundManager::getInstance()->stop(sound, 0.0f);
    sound = SoundManager::getInstance()->play("sfx_menu_minus_plus");

    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}
