// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace video {

enum E_PIXEL_FORMAT { EPF_UNKNOWN };

namespace pixel_format {

unsigned int computeMipmapSizeInBytes(E_PIXEL_FORMAT format, unsigned int width, unsigned int height,
                                      unsigned char level, bool unknown);

namespace detail {

struct SPixelFormatDescription {
    unsigned char unknown_00[21];
    unsigned char bytes_per_pixel;
    unsigned char unknown_16[18];
};

extern const SPixelFormatDescription PFDTable[];

}
}

// Partial layout.
class ITexture {
public:
    unsigned char unknown_00[0x18];
    unsigned int width;
    unsigned int height;
    unsigned char unknown_20[0x10];
    E_PIXEL_FORMAT getFormat() const { return static_cast<E_PIXEL_FORMAT>((state >> 5) & 0x3f); }

    unsigned int state;
    unsigned char unknown_34[7];
    unsigned char mipmap_count;
    unsigned char unknown_3c[0x10];
    ITexture *replacement;
};

}
}

int CheckTexVram(glitch::video::ITexture *texture)
{
    using namespace glitch::video;

    if (texture->replacement)
        texture = texture->replacement;

    int mipmap_count = texture->mipmap_count;
    unsigned int width = texture->width;
    unsigned int height = texture->height;
    E_PIXEL_FORMAT format = texture->getFormat();
    int size = 0;
    if (mipmap_count > 0) {
        for (int level = 0; level < mipmap_count; ++level)
            size += pixel_format::computeMipmapSizeInBytes(format, width, height, level, false);
    } else {
        size = width * height * pixel_format::detail::PFDTable[format].bytes_per_pixel;
    }
    return size;
}
