// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace gameswf {
struct FunctionCall;
}

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    long long unknown_00[5];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    vox::EmitterHandle play(const char *name); // Unnamed in retail.
};

void NativeCloseMapTab(const gameswf::FunctionCall &)
{
    SoundManager::getInstance()->play("sfx_menu_map_lists_close");
}
