// FLAGS: -fno-strict-aliasing -fsigned-char
#include <stddef.h>

void *CustomAlloc(unsigned int size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct Rep {
        size_t length;
        size_t capacity;
        int references;

        void dispose(const Alloc &allocator);
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { rep()->dispose(get_allocator()); }
    const Char *c_str() const { return data; }
    Alloc get_allocator() const { return Alloc(); }

private:
    Rep *rep() const { return reinterpret_cast<Rep *>(data) - 1; }

    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

}

namespace gameswf {

struct PlayerContext;
void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

}

class MenuFlash {
public:
    MenuFlash(const char *name, const char *file);

private:
    unsigned char unknown_00[280];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0x70];
    bool unknown_70;
};

void RescaleForIPhone5(std::string file, MenuFlash *flash);

extern bool gIsIPhone5;

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash, bool ownsFlash) : flash(flash), ownsFlash(ownsFlash) {}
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

class MissionIntroLayout : public SpecialFlashLayout {
public:
    MissionIntroLayout();
    virtual ~MissionIntroLayout();
    virtual void Update(int elapsed);
    virtual void Render();
};

MissionIntroLayout::MissionIntroLayout()
    : SpecialFlashLayout(new ("../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp", 2409, 1)
                             MenuFlash("MissionIntroScreen", "./mission_intro.abc"),
                         true)
{
    MenuMgr::getInstance()->unknown_70 = false;
    if (gIsIPhone5)
        RescaleForIPhone5("./mission_intro.abc", flash);
}

MissionIntroLayout::~MissionIntroLayout()
{
    gameswf::clearFonts(0);
    gameswf::clearGlyphTextureCaches(0);
}

void MissionIntroLayout::Update(int elapsed)
{
    SpecialFlashLayout::Update(elapsed);
}

void MissionIntroLayout::Render()
{
    SpecialFlashLayout::Render();
}
