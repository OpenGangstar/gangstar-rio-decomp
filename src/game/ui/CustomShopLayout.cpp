// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

namespace gameswf {
struct PlayerContext;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ASValue(double number) : type(NUMBER), flags(0) { __builtin_memcpy(value.number, &number, sizeof number); }
    ~ASValue() { dropRefs(); }
    void dropRefs();

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8];  // An unaligned double.
        void *object;
    } value;
};

// The size and the character buffer follow from the retail stack frame.
class CharacterHandle {
public:
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};
}

class MenuFlash : public gameswf::RenderFX {
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    MenuFlash *GetShopsFlash();

    unsigned char unknown_00[182];
    bool unknown_b6;
    unsigned char unknown_b7[65];
    bool unknown_f8;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    void update(float seconds);
};

// Scene that the layout shows behind the menu. Names inferred.
class PreviewNode {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
    virtual void remove();
};

class PreviewScene {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual void unknown_090();
    virtual void unknown_094();
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void update(int elapsed);

    unsigned char unknown_04[32];
    PreviewNode *node;
};

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash) : flash(flash), ownsFlash(true) {}
    virtual ~SpecialFlashLayout()
    {
        if (ownsFlash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool ownsFlash;
};

extern bool g_openWithIgm;

// The shop for clothes and vehicle customisation.
class CustomShopLayout : public SpecialFlashLayout {
public:
    virtual ~CustomShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void NativeBackKeyInClothshop();

private:
    PreviewScene *scene;
};

CustomShopLayout::~CustomShopLayout()
{
    // Fitted branch hint: without it CustomShopLayout::~CustomShopLayout and 1 more do not match.
    if (__builtin_expect(!g_openWithIgm, true)) {
        scene->node->remove();
        gameswf::clearFonts(0);
    }
    gameswf::clearGlyphTextureCaches(0);
}

void CustomShopLayout::NativeBackKeyInClothshop()
{
    flash->getRootHandle().invokeMethod("NativebackKeyinweaponshop", 0, 0);
}

void CustomShopLayout::Update(int elapsed)
{
    CameraManager::getInstance()->update(elapsed * 0.001f);
    scene->update(elapsed);
    flash = MenuMgr::getInstance()->GetShopsFlash();
    SpecialFlashLayout::Update(elapsed);
}

void CustomShopLayout::Render() { SpecialFlashLayout::Render(); }
