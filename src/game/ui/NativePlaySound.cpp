// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

// Partial layout of a 12-byte script value.
class ASValue {
public:
    const char *toCStr() const;
    bool isString() const { return type == 3 || type == 4; }

private:
    unsigned char type;
    unsigned char unknown_01[11];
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

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    int unknown_00[10];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(const char *name, float fade_time);
    // Retail keeps this function without a name.
    vox::EmitterHandle play(const char *name);
};

void NativePlaySound(const gameswf::FunctionCall &call)
{
    const char *name = call.arg(0).isString() ? call.arg(0).toCStr() : 0;
    if (call.arg(0).isString())
        call.arg(0).toCStr();
    SoundManager::getInstance()->stop(name, 0.0f);
    SoundManager::getInstance()->play(name);
}
