// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// The constructors have a file of their own because retail releases their temporary string with a call of
// std::string::_Rep::_M_dispose.
#include <stddef.h>

// Partial declarations; the layouts hold only what is used here. The members called unknown_ have no known meaning.

void *CustomAlloc(size_t size, const char *file, int line, int category);
void CustomFree(void *memory, int unknown);
void operator delete(void *memory) throw();

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int change);

inline int __gthread_active_p()
{
    return 1;
}

inline int __exchange_and_add_single(int *value, int change)
{
    int result = *value;
    *value += change;
    return result;
}

inline int __exchange_and_add_dispatch(int *value, int change)
{
    if (__gthread_active_p())
        return __exchange_and_add(value, change);
    else
        return __exchange_and_add_single(value, change);
}
}

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

// Partial copy-on-write string: only the parts that are used here.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        void _M_destroy(const Alloc &allocator) throw();
        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Alloc()); }
    basic_string &operator=(const basic_string &other);
    size_t size() const { return (reinterpret_cast<_Rep *>(data) - 1)->length; }
    const Char *c_str() const { return data; }

private:
    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

extern template class std::basic_string<char, std::char_traits<char>, std::allocator<char> >;

namespace gameswf {

struct PlayerContext;
class ASValue;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

class Character;
struct RenderState;

// The size and the character buffer follow from the retail stack frame.
class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    void registerDisplayCallback(void (*callback)(RenderState &state, void *data), void *data);
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
    CharacterHandle find(const char *name, CharacterHandle parent);
};

}

class MenuFlash : public gameswf::RenderFX {
public:
    MenuFlash(const char *name, const char *file);

private:
    unsigned char unknown_00[280];
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    MenuFlash *GetShopsFlash();
};

class CustomItem;

class PlayerCustoms {
public:
    void Equip(CustomItem *item);

    unsigned char unknown_00[4];
    char bonus[12];  // BonusList
    CustomItem *items[3];
};

class Player {
public:
    PlayerCustoms *getCustoms() const;

    static Player *s_player;
};

class GameObjectManager {
public:
    Player *GetGameObjectByName(const char *name, bool unknown) const;

    static GameObjectManager sGom;
};

// Owns a Flash movie that is drawn over the game.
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

extern const char *str_IGM_;
extern bool gIsIPhone5;
void RescaleForIPhone5(std::string file, MenuFlash *flash);
void DrawGPSCallback(gameswf::RenderState &state, void *data);
void DrawCopyPlayer(gameswf::RenderState &state, void *data);

class InGameMenuLayout : public SpecialFlashLayout {
public:
    InGameMenuLayout();
    virtual ~InGameMenuLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void setCamera();

private:
    Player *preview;
};

InGameMenuLayout::InGameMenuLayout()
    : SpecialFlashLayout(new ("../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp", 2085, 1)
                             MenuFlash("InGameMenu", str_IGM_))
{
    preview = GameObjectManager::sGom.GetGameObjectByName("Angel_copy", false);
    flash->find("mc_render_gps", 0).registerDisplayCallback(DrawGPSCallback, this);
    flash->find("mc_render_character_acheiv", 0).registerDisplayCallback(DrawCopyPlayer, this);
    flash->find("mc_render_character_stats", 0).registerDisplayCallback(DrawCopyPlayer, this);
    flash->find("mc_render_character_outfit", 0).registerDisplayCallback(DrawCopyPlayer, this);
    flash->find("mc_render_character_skills", 0).registerDisplayCallback(DrawCopyPlayer, this);
    flash->find("mc_render_character_progress", 0).registerDisplayCallback(DrawCopyPlayer, this);
    preview->getCustoms()->Equip(Player::s_player->getCustoms()->items[0]);
    preview->getCustoms()->Equip(Player::s_player->getCustoms()->items[1]);
    preview->getCustoms()->Equip(Player::s_player->getCustoms()->items[2]);
    setCamera();
    if (gIsIPhone5)
        RescaleForIPhone5(str_IGM_, flash);
}
