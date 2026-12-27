// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {
struct FunctionCall;
}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[40];
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    // Unnamed in retail; plays a sound by name unless sounds are suspended.
    vox::EmitterHandle play(const char *name);
};

void NativeClosingTutorial(const gameswf::FunctionCall &)
{
    SoundManager::getInstance()->play("tutorial_close");
}
