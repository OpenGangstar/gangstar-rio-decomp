// A colour that can be read as four channels or as one word.
struct SColor {
    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int packed;
    };
};

// Convert 0xAARRGGBB.
SColor FromHexa(unsigned int value)
{
    SColor color;
    color.r = value >> 16;
    color.g = value >> 8;
    color.b = value;
    color.a = value >> 24;
    return color;
}
