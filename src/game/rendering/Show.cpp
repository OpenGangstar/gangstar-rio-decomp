// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace scene {

// Partial layout.
struct SCompileInfo {
    unsigned char unknown_00[28];
    mutable unsigned short flags;  // Name inferred.
};

}
}

// Marks a compiled segment as visible; the meaning of the flag is inferred from the function's name.
void Show(const glitch::scene::SCompileInfo &info)
{
    info.flags |= 1;
}
