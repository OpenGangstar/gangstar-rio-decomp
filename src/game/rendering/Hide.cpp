// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {
namespace scene {

// Partial layout; the flag name follows its use in Hide.
struct SCompileInfo {
    enum { VISIBLE = 1 };

    unsigned char unknown_00[0x1c];
    mutable unsigned short flags;
};

}
}

void Hide(const glitch::scene::SCompileInfo &info)
{
    info.flags &= ~glitch::scene::SCompileInfo::VISIBLE;
}
