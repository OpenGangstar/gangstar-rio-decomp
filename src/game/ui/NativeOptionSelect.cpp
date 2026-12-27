// FLAGS: -fno-strict-aliasing
namespace gameswf { struct FunctionCall; }

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();

private:
    unsigned char unknown_00[36];
    int unknown_24;
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name); // unnamed in retail; the name is inferred
};

void NativeOptionSelect(const gameswf::FunctionCall &)
{
    SoundManager::getInstance()->play("sfx_menu_select");
}
