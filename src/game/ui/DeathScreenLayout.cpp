// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include <stddef.h>

void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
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

class PlayerContext;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

}

class MenuFlash {
public:
    MenuFlash(const char *name, const char *file);

private:
    unsigned char unknown_000[280];
};

extern bool gIsIPhone5;

void RescaleForIPhone5(std::string file, MenuFlash *flash);

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash_) : flash(flash_), owns_flash(true) {}
    virtual ~SpecialFlashLayout()
    {
        if (owns_flash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool owns_flash;
};

class DeathScreenLayout : public SpecialFlashLayout {
public:
    DeathScreenLayout();
    virtual ~DeathScreenLayout();
    virtual void Update(int elapsed);
    virtual void Render();
};

DeathScreenLayout::DeathScreenLayout()
    : SpecialFlashLayout(new ("../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp", 2382, 1)
                             MenuFlash("DeathScreen", "./end_screen.abc"))
{
    if (gIsIPhone5)
        RescaleForIPhone5("./end_screen.abc", flash);
}

DeathScreenLayout::~DeathScreenLayout()
{
    gameswf::clearFonts(0);
    gameswf::clearGlyphTextureCaches(0);
}

void DeathScreenLayout::Update(int elapsed)
{
    SpecialFlashLayout::Update(elapsed);
}

void DeathScreenLayout::Render()
{
    SpecialFlashLayout::Render();
}
