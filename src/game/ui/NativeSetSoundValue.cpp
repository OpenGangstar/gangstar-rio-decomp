// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NativeSetSoundValue: the Flash menu reports a changed volume ("SFX", "voice" or "music").
namespace gameswf {
class ASValue {
public:
    bool isString() const { return type == STRING || type == UNICODE_STRING; }
    double toNumber() const;
    const char *toCStr() const;

private:
    enum { STRING = 3, UNICODE_STRING = 4 };
    unsigned char type;
    unsigned char unknown_01[11];
};

// Reads an argument as text, or gives null when it is not a string. The explicit instance puts
// the block of the string conversion where retail has it. The helper's name is inferred.
template <class Value> struct ArgumentReader {
    static const char *text(const Value &value) { return value.isString() ? value.toCStr() : 0; }
};
template struct ArgumentReader<ASValue>;

struct Environment {
    ASValue *stack;
};

class FunctionCall {
public:
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;            // +0x00
    unsigned char unknown_04[8];
    Environment *environment;   // +0x0c
    int argumentCount;          // +0x10
    int firstArgument;          // +0x14
};
}

extern "C" int strcmp(const char *left, const char *right);

class StateBase;

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *getState();
};

class GSInGameMenu {
public:
    void HandleSetSoundValue();
};

class GSMain {
public:
    void HandleSetSoundValue();
};

namespace glf {
template <class To, class From> To *DynamicCast(From *object);
}

class SoundManager {
public:
    static SoundManager *getInstance();
    void setSfxVolume(float volume);
    void setSfxOptionVolume(float volume);
    void setVfxVolume(float volume);
    void setVfxOptionVolume(float volume);
    void setMusicVolume(float volume);
    void setMusicOptionVolume(float volume);
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    unsigned char unknown_00[8]; // size inferred from the caller's frame
};

void NativeSetSoundValue(const gameswf::FunctionCall &call)
{
    const char *name = gameswf::ArgumentReader<gameswf::ASValue>::text(call.arg(0));
    double value = call.arg(1).toNumber();

    if (strcmp(name, "SFX") == 0) {
        SoundManager::getInstance()->setSfxVolume(value);
        SoundManager::getInstance()->setSfxOptionVolume(value);
    } else if (strcmp(name, "voice") == 0) {
        SoundManager::getInstance()->setVfxVolume(value);
        SoundManager::getInstance()->setVfxOptionVolume(value);
    } else if (strcmp(name, "music") == 0) {
        SoundManager::getInstance()->setMusicVolume(value);
        SoundManager::getInstance()->setMusicOptionVolume(value);
        if (glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState()))
            glf::DynamicCast<GSInGameMenu>(StateMachine::getInstance()->getState())->HandleSetSoundValue();
        else if (glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState()))
            glf::DynamicCast<GSMain>(StateMachine::getInstance()->getState())->HandleSetSoundValue();
    }

    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}
