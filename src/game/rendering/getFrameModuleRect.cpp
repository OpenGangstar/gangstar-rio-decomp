// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
template <class T>
struct Rect {
    Rect() : left(0), top(0), right(0), bottom(0) {}
    void set(T l, T t, T r, T b)
    {
        left = l;
        top = t;
        right = r;
        bottom = b;
    }

    T left, top, right, bottom;
};

// Sprite tables are unaligned, so their halfwords are read bytewise.
struct SpriteFrame {
    short moduleCount;
    unsigned char unknown_02[18];
    short firstModule;
} __attribute__((packed));

struct SpriteFrameModule {
    unsigned short module;
    short x;
    short y;
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown_00[6];
    short width;
    short height;
} __attribute__((packed));

class ASprite {
public:
    const SpriteFrame *GetFrame(int frame) const;
    const SpriteFrameModule *GetFModule(int frameModule) const;
    const SpriteModule *GetModule(int module) const;
};

// Returns the bounds of one occurrence of a module inside a frame.
Rect<int> getFrameModuleRect(ASprite *sprite, int frameIndex, int module, int occurrence)
{
    Rect<int> rect;
    const SpriteFrame *frame = sprite->GetFrame(frameIndex);
    for (int i = frame->firstModule; i < frame->firstModule + frame->moduleCount; ++i) {
        const SpriteFrameModule *part = sprite->GetFModule(i);
        if (part->module == module && occurrence-- <= 0) {
            const SpriteModule *source = sprite->GetModule(module);
            int x = part->x;
            int y = part->y;
            rect.set(x, y, x + source->width, y + source->height);
            break;
        }
    }
    return rect;
}
