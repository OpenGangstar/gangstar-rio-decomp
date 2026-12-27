// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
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

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(double number) : type(NUMBER), flags(0) { __builtin_memcpy(value.number, &number, sizeof number); }
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ~ASValue() { dropRefs(); }
    void dropRefs();

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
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
public:
    MenuFlash(const char *name, const char *file);

private:
    unsigned char unknown_000[280];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xb6];
    bool unknown_b6;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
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

class UnderlayLayout : public SpecialFlashLayout {
public:
    UnderlayLayout();
    virtual ~UnderlayLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void enterBloodlust(int level, bool unknown);
    void exitBloodlust(bool unknown);
};

#define NATIVE_MENU_MGR_FILE "../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp"

UnderlayLayout::UnderlayLayout()
    : SpecialFlashLayout(new (NATIVE_MENU_MGR_FILE, 1659, 1) MenuFlash("UnderlayLayout", "./underlay.abc"))
{
    if (gIsIPhone5)
        RescaleForIPhone5("./underlay.abc", flash);
}

UnderlayLayout::~UnderlayLayout()
{
}

void UnderlayLayout::Update(int elapsed)
{
    if (MenuMgr::getInstance()->unknown_b6 || ScriptManager::getInstance()->isInCinematic())
        return;
    SpecialFlashLayout::Update(elapsed);
}

void UnderlayLayout::Render()
{
    if (MenuMgr::getInstance()->unknown_b6 || ScriptManager::getInstance()->isInCinematic())
        return;
    SpecialFlashLayout::Render();
}

void UnderlayLayout::enterBloodlust(int level, bool unknown)
{
    gameswf::ASValue arguments[2] = { gameswf::ASValue(static_cast<double>(level)), gameswf::ASValue(unknown) };
    flash->getRootHandle().invokeMethod("enterBloodlust", arguments, 2);
}

void UnderlayLayout::exitBloodlust(bool unknown)
{
    gameswf::ASValue arguments[1] = { gameswf::ASValue(unknown) };
    flash->getRootHandle().invokeMethod("exitBloodlust", arguments, 1);
}
