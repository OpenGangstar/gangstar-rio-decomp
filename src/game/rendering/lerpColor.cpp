// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace video {
struct SColor {
    unsigned char red, green, blue, alpha;
};

struct SColorf {
    float red, green, blue, alpha;
};
}
}

namespace glf {
// The channel names are not known: only their order in memory is.
struct color_argb {
    unsigned char channel0, channel1, channel2, channel3;
};
}

template <class T>
static inline T interpolate(T from, T to, float amount)
{
    return from + (to - from) * amount;
}

void lerpColor(glitch::video::SColor &out, const glitch::video::SColor &from, const glitch::video::SColor &to, float amount)
{
    out.alpha = interpolate(from.alpha, to.alpha, amount);
    out.red = interpolate(from.red, to.red, amount);
    out.green = interpolate(from.green, to.green, amount);
    out.blue = interpolate(from.blue, to.blue, amount);
}

void lerpColor(glitch::video::SColorf &out, const glitch::video::SColorf &from, const glitch::video::SColorf &to, float amount)
{
    out.alpha = interpolate(from.alpha, to.alpha, amount);
    out.red = interpolate(from.red, to.red, amount);
    out.green = interpolate(from.green, to.green, amount);
    out.blue = interpolate(from.blue, to.blue, amount);
}

void lerpColor(glf::color_argb &out, const glf::color_argb &from, const glf::color_argb &to, float amount)
{
    out.channel0 = interpolate(from.channel0, to.channel0, amount);
    out.channel1 = interpolate(from.channel1, to.channel1, amount);
    out.channel2 = interpolate(from.channel2, to.channel2, amount);
    out.channel3 = interpolate(from.channel3, to.channel3, amount);
}
