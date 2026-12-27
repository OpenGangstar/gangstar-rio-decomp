// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp src/game/rendering/ASpriteData.cpp.
// Rio declares the records packed and swaps int fields through Endian::SwapFromLittleToSystem<int>.

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

}

namespace Endian {

template<class T> inline void SwapFromLittleToSystem(T *value)
{
    int endian = 1;
    if (*reinterpret_cast<char *>(&endian) == 0) {
        char *first = reinterpret_cast<char *>(value);
        char *last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

// Retail keeps this instance out of line.
template<> void SwapFromLittleToSystem<int>(int *value);

}

class ASpriteData {
public:
    ASpriteData();
    void Scale(float factor);
    void Swap();
    void Debug();

    struct Palette {
        unsigned int colorCount;
        unsigned int colors;
    } __attribute__((packed));

    struct __rect {
        int left;
        int right;
        int top;
        int bottom;
    };

    struct Image {
        unsigned int width;
        unsigned int height;
        unsigned int paletteCount;
        unsigned int palettes;
        unsigned int data;
        void Swap();
    } __attribute__((packed));

    struct Module {
        unsigned char type;
        unsigned char image;
        short x;
        short y;
        short width;
        short height;
        void Swap();
    } __attribute__((packed));

    struct Frame {
        short moduleCount;
        short rectangleCount;
        int left;
        int right;
        int top;
        int bottom;
        short firstModule;
        short firstRectangle;
        unsigned int description;
        void Swap();
    } __attribute__((packed));

    struct FModule {
        unsigned short module;
        short x;
        short y;
        unsigned char palette;
        unsigned char flags;
        void Swap();
    } __attribute__((packed));

    struct Anim {
        short frameCount;
        short firstFrame;
        unsigned int duration;
        unsigned int description;
        void Swap();
    } __attribute__((packed));

    struct AFrame {
        unsigned short frame;
        unsigned short time;
        short x;
        short y;
        unsigned char flags;
        void Swap();
    } __attribute__((packed));

private:
    template<class T> T *section(int offset) { return reinterpret_cast<T *>(reinterpret_cast<char *>(this) + offset); }

    int imageCount;
    int moduleCount;
    int rectangleCount;
    int frameCount;
    int frameModuleCount;
    int animationCount;
    int animationFrameCount;
    int images;
    int modules;
    int rectangles;
    int frames;
    int frameModules;
    int animations;
    int animationFrames;
};

ASpriteData::ASpriteData()
    : images(0), modules(0), rectangles(0), frames(0), frameModules(0), animations(0), animationFrames(0)
{
}

void ASpriteData::Scale(float factor)
{
    for (int i = 0; i < imageCount; ++i) {
        Image *image = &section<Image>(images)[i];
        image->width *= factor;
        image->height *= factor;
    }
    for (int i = 0; i < moduleCount; ++i) {
        Module *module = &section<Module>(modules)[i];
        if (module->type == 0) {
            module->x *= factor;
            module->y *= factor;
        }
        module->width *= factor;
        module->height *= factor;
    }
    for (int i = 0; i < rectangleCount; ++i) {
        __rect *rectangle = &section<__rect>(rectangles)[i];
        rectangle->left *= factor;
        rectangle->right *= factor;
        rectangle->top *= factor;
        rectangle->bottom *= factor;
    }
    for (int i = 0; i < frameCount; ++i) {
        Frame *frame = &section<Frame>(frames)[i];
        frame->left *= factor;
        frame->right *= factor;
        frame->top *= factor;
        frame->bottom *= factor;
    }
    for (int i = 0; i < frameModuleCount; ++i) {
        FModule *module = &section<FModule>(frameModules)[i];
        module->x *= factor;
        module->y *= factor;
    }
    for (int i = 0; i < animationFrameCount; ++i) {
        AFrame *frame = &section<AFrame>(animationFrames)[i];
        frame->x *= factor;
        frame->y *= factor;
    }
}

void ASpriteData::Swap()
{
    if (imageCount <= 65534)
        return;

    Endian::SwapFromLittleToSystem(&imageCount);
    Endian::SwapFromLittleToSystem(&moduleCount);
    Endian::SwapFromLittleToSystem(&rectangleCount);
    Endian::SwapFromLittleToSystem(&frameCount);
    Endian::SwapFromLittleToSystem(&frameModuleCount);
    Endian::SwapFromLittleToSystem(&animationCount);
    Endian::SwapFromLittleToSystem(&animationFrameCount);
    Endian::SwapFromLittleToSystem(&images);
    Endian::SwapFromLittleToSystem(&modules);
    Endian::SwapFromLittleToSystem(&rectangles);
    Endian::SwapFromLittleToSystem(&frames);
    Endian::SwapFromLittleToSystem(&frameModules);
    Endian::SwapFromLittleToSystem(&animations);
    Endian::SwapFromLittleToSystem(&animationFrames);
    for (int i = 0; i < imageCount; ++i)
        section<Image>(images)[i].Swap();
    for (int i = 0; i < moduleCount; ++i)
        section<Module>(modules)[i].Swap();
    for (int i = 0; i < rectangleCount; ++i) {
        __rect *rectangle = &section<__rect>(rectangles)[i];
        Endian::SwapFromLittleToSystem(reinterpret_cast<unsigned int *>(&rectangle->left));
        Endian::SwapFromLittleToSystem(reinterpret_cast<unsigned int *>(&rectangle->right));
        Endian::SwapFromLittleToSystem(reinterpret_cast<unsigned int *>(&rectangle->top));
        Endian::SwapFromLittleToSystem(reinterpret_cast<unsigned int *>(&rectangle->bottom));
    }
    for (int i = 0; i < frameCount; ++i)
        section<Frame>(frames)[i].Swap();
    for (int i = 0; i < frameModuleCount; ++i)
        section<FModule>(frameModules)[i].Swap();
    for (int i = 0; i < animationCount; ++i)
        section<Anim>(animations)[i].Swap();
    for (int i = 0; i < animationFrameCount; ++i)
        section<AFrame>(animationFrames)[i].Swap();
}

void ASpriteData::Debug()
{
    glf::Console::Println("%d images\n", imageCount);
    for (int i = 0; i < imageCount; ++i) {
        Image *image = &section<Image>(images)[i];
        glf::Console::Println(" img.width : %i\n", image->width);
        glf::Console::Println(" img.height : %i\n", image->height);
        glf::Console::Println(" img.palCount : %i\n", image->paletteCount);
        glf::Console::Println(" img.palettes : %i\n", image->palettes);
        glf::Console::Println(" img.data : %i\n", image->data);
        for (unsigned int j = 0; j < image->paletteCount; ++j) {
            Palette *palette = &section<Palette>(image->palettes)[j];
            glf::Console::Println("  Pal.colorCount : %i\n", palette->colorCount);
            glf::Console::Println("  Pal.colors : %i\n", palette->colors);
        }
    }
    glf::Console::Println("%d modules\n", moduleCount);
    for (int i = 0; i < moduleCount; ++i) {
        Module *module = &section<Module>(modules)[i];
        glf::Console::Println(" mod.type : %i\n", module->type);
        glf::Console::Println(" mod.image : %i\n", module->image);
        glf::Console::Println(" mod.x : %i\n", module->x);
        glf::Console::Println(" mod.y : %i\n", module->y);
        glf::Console::Println(" mod.width : %i\n", module->width);
        glf::Console::Println(" mod.height : %i\n", module->height);
    }
    glf::Console::Println("%d frame rects\n", rectangleCount);
    for (int i = 0; i < rectangleCount; ++i) {
        __rect *rectangle = &section<__rect>(rectangles)[i];
        glf::Console::Println(" rc.left : %i\n", rectangle->left);
        glf::Console::Println(" rc.right : %i\n", rectangle->right);
        glf::Console::Println(" rc.top : %i\n", rectangle->top);
        glf::Console::Println(" rc.bottom : %i\n", rectangle->bottom);
    }
    glf::Console::Println("%d frames\n", frameCount);
    for (int i = 0; i < frameCount; ++i) {
        Frame *frame = &section<Frame>(frames)[i];
        glf::Console::Println(" frame.numFModules : %i\n", frame->moduleCount);
        glf::Console::Println(" frame.numRects : %i\n", frame->rectangleCount);
        glf::Console::Println(" frame.rcBound.left : %i\n", frame->left);
        glf::Console::Println(" frame.rcBound.right : %i\n", frame->right);
        glf::Console::Println(" frame.rcBound.top : %i\n", frame->top);
        glf::Console::Println(" frame.rcBound.bottom : %i\n", frame->bottom);
        glf::Console::Println(" frame.startFModule : %i\n", frame->firstModule);
        glf::Console::Println(" frame.startRect : %i\n", frame->firstRectangle);
        glf::Console::Println(" frame desc : %s\n", section<char>(frame->description));
    }
    glf::Console::Println("%d fmodules\n", frameModuleCount);
    for (int i = 0; i < frameModuleCount; ++i) {
        FModule *module = &section<FModule>(frameModules)[i];
        glf::Console::Println(" fmod.moduleIndex : %i\n", module->module);
        glf::Console::Println(" fmod.ox : %i\n", module->x);
        glf::Console::Println(" fmod.oy : %i\n", module->y);
        glf::Console::Println(" fmod.palette : %i\n", module->palette);
        glf::Console::Println(" fmod.flags : %i\n", module->flags);
    }
    glf::Console::Println("%d anims\n", animationCount);
    for (int i = 0; i < animationCount; ++i) {
        Anim *animation = &section<Anim>(animations)[i];
        glf::Console::Println(" anim.numFrames : %i\n", animation->frameCount);
        glf::Console::Println(" anim.startFrame : %i\n", animation->firstFrame);
        glf::Console::Println(" anim.duration : %i\n", animation->duration);
        glf::Console::Println(" anim desc : %s\n", section<char>(animation->description));
    }
    glf::Console::Println("%d aframes\n", animationFrameCount);
    for (int i = 0; i < animationFrameCount; ++i) {
        AFrame *frame = &section<AFrame>(animationFrames)[i];
        glf::Console::Println(" aframe.frame : %i\n", frame->frame);
        glf::Console::Println(" aframe.time : %i\n", frame->time);
        glf::Console::Println(" aframe.ox : %i\n", frame->x);
        glf::Console::Println(" aframe.oy : %i\n", frame->y);
        glf::Console::Println(" aframe.flags : %i\n", frame->flags);
    }
}

void ASpriteData::Image::Swap()
{
    Endian::SwapFromLittleToSystem(&width);
    Endian::SwapFromLittleToSystem(&height);
    Endian::SwapFromLittleToSystem(&paletteCount);
    Endian::SwapFromLittleToSystem(&palettes);
}

void ASpriteData::Module::Swap()
{
    if (type != 0) {
        Endian::SwapFromLittleToSystem(reinterpret_cast<int *>(&image));
    } else {
        Endian::SwapFromLittleToSystem(&x);
        Endian::SwapFromLittleToSystem(&y);
    }
    Endian::SwapFromLittleToSystem(&width);
    Endian::SwapFromLittleToSystem(&height);
}

void ASpriteData::Frame::Swap()
{
    Endian::SwapFromLittleToSystem(&moduleCount);
    Endian::SwapFromLittleToSystem(&rectangleCount);
    Endian::SwapFromLittleToSystem(reinterpret_cast<unsigned int *>(&left));
    Endian::SwapFromLittleToSystem(reinterpret_cast<unsigned int *>(&right));
    Endian::SwapFromLittleToSystem(reinterpret_cast<unsigned int *>(&top));
    Endian::SwapFromLittleToSystem(reinterpret_cast<unsigned int *>(&bottom));
    Endian::SwapFromLittleToSystem(&firstModule);
    Endian::SwapFromLittleToSystem(&firstRectangle);
    Endian::SwapFromLittleToSystem(&description);
}

void ASpriteData::FModule::Swap()
{
    Endian::SwapFromLittleToSystem(&module);
    Endian::SwapFromLittleToSystem(&x);
    Endian::SwapFromLittleToSystem(&y);
}

void ASpriteData::AFrame::Swap()
{
    Endian::SwapFromLittleToSystem(&frame);
    Endian::SwapFromLittleToSystem(&time);
    Endian::SwapFromLittleToSystem(&x);
    Endian::SwapFromLittleToSystem(&y);
}

void ASpriteData::Anim::Swap()
{
    Endian::SwapFromLittleToSystem(&frameCount);
    Endian::SwapFromLittleToSystem(&firstFrame);
    Endian::SwapFromLittleToSystem(&duration);
    Endian::SwapFromLittleToSystem(&description);
}
