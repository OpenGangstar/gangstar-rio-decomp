// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ASprite::GetPixelInfoInFrame, adapted from gangstar-mv-decomp src/game/rendering/ASprite.cpp. It stands apart from
// ASprite.cpp because it needs its own form of rect::isPointInside, see there.
namespace glitch {
namespace core {
template <class T> struct position2d {
    position2d(T x, T y) : X(x), Y(y) {}

    T X;
    T Y;
};

template <class T> struct rect {
    rect(T x, T y, T x2, T y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    // Other code of retail's compiled file uses this function too, so GCC keeps a copy and expands it only after its
    // branch prediction. The early return then gives the estimate that puts the end of GetPixelInfoInFrame
    // behind the branch that finds the module.
    // Stand-in for callers elsewhere in the retail file: without used ASprite::GetPixelInfoInFrame does not match.
    __attribute__((used)) bool isPointInside(T x, T y) const
    {
        if (x < UpperLeftCorner.X || y < UpperLeftCorner.Y || x > LowerRightCorner.X || y > LowerRightCorner.Y)
            return false;
        return true;
    }

    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};
}
}

// The serialized sprite. The sections follow the header; their offsets count from its start.
class ASpriteData {
public:
    struct __attribute__((packed)) Frame {
        short moduleCount;
        short unknown_02;
        int bounds[4];
        short firstModule;
        short firstRectangle;
        unsigned int nameOffset;
    };
    struct __attribute__((packed)) Module {
        unsigned char kind; // 0 is a part of an image
        unsigned char image;
        short x;
        short y;
        short width;
        short height;
    };
    struct __attribute__((packed)) FModule {
        unsigned short module;
        short x;
        short y;
        unsigned char unknown_06;
        unsigned char flags;
    };
    struct __attribute__((packed)) Image {
        unsigned int stride;
        unsigned int colors; // in the record of a palette
        unsigned int unknown_08;
        unsigned int palette;
        unsigned int pixels;
    };

    const FModule &frameModule(int index) const { return section<FModule>(frameModules)[index]; }
    const Module &module(int index) const { return section<Module>(modules)[index]; }
    const Image &image(int index) const { return section<Image>(images)[index]; }
    const Frame &frame(int index) const { return section<Frame>(frames)[index]; }

    template <class T> const T *section(unsigned int offset) const
    {
        return reinterpret_cast<const T *>(reinterpret_cast<const char *>(this) + offset);
    }

private:
    int counts[7];
    unsigned int images;
    unsigned int modules;
    unsigned int rectangles;
    unsigned int frames;
    unsigned int frameModules;
    unsigned int animations;
    unsigned int animationFrames;
};

class ASprite {
public:
    virtual ~ASprite();
    bool GetPixelInfoInFrame(int frame, int x, int y, int &moduleIndex, int &color);

private:
    ASpriteData *data;
};

// Finds the module of a frame at a point, and the colour of its image there.
bool ASprite::GetPixelInfoInFrame(int frame, int x, int y, int &moduleIndex, int &color)
{
    const ASpriteData *const sprite = data;
    const ASpriteData::Frame &entry = sprite->frame(frame);
    for (int i = 0; i < entry.moduleCount; ++i) {
        const ASpriteData::FModule &record = sprite->frameModule(entry.firstModule + i);
        const ASpriteData::Module &module = sprite->module(record.module);
        if (module.kind == 0) {
            const glitch::core::rect<int> box(record.x, record.y, record.x + module.width, record.y + module.height);
            if (box.isPointInside(x, y)) {
                const ASpriteData::Image &image = sprite->image(module.image);
                const unsigned char *const pixels = sprite->section<unsigned char>(image.pixels);
                const unsigned char pixel = pixels[image.stride * (y + module.y - box.UpperLeftCorner.Y)
                                                   + (x + module.x - box.UpperLeftCorner.X)];
                moduleIndex = entry.firstModule + i;
                const ASpriteData *const current = data;
                const ASpriteData::Image *const palette = current->section<ASpriteData::Image>(image.palette);
                color = current->section<unsigned int>(palette->colors)[pixel] & 0x00ffffff;
                return true;
            }
        }
    }
    return false;
}
