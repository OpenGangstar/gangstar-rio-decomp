// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-reorder-blocks
// -fno-reorder-blocks is fitted and stands for something in retail's source that is not known: without it
// WeaponShopLayout::~WeaponShopLayout() has 204 bytes in place of 200.
//
// The destructors need -fno-reorder-blocks: retail keeps the block for the closed in-game
// menu in line, and GCC otherwise moves it after the return. The other functions of the
// class are in WeaponShopLayout.cpp.

void operator delete(void *memory);

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078();
    virtual void remove();
};
}
}

namespace gameswf {

struct PlayerContext;
class ASValue;

// Shares ownership of a character; layout is not known.
class CharacterHandle {
public:
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    int unknown_00;
    unsigned char unknown_04[32];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

}

class MenuMgr {
public:
    static MenuMgr *getInstance();
    gameswf::RenderFX *GetShopsFlash();
};

class WeaponInfos;

class WeaponManager {
public:
    static WeaponManager *getInstance();
    void releaseWeaponInfos(WeaponInfos *infos);
};

// The copy of the player shown in the shop.
class Player {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078(); virtual void unknown_v07c(); virtual void unknown_v080();
    virtual void unknown_v084(); virtual void unknown_v088(); virtual void unknown_v08c();
    virtual void unknown_v090(); virtual void unknown_v094(); virtual void unknown_v098();
    virtual void unknown_v09c(); virtual void unknown_v0a0(); virtual void unknown_v0a4();
    virtual void unknown_v0a8(); virtual void unknown_v0ac(); virtual void unknown_v0b0();
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual void Update();
    virtual void unknown_v0c4(); virtual void unknown_v0c8(); virtual void unknown_v0cc();
    virtual void unknown_v0d0(); virtual void unknown_v0d4(); virtual void unknown_v0d8();
    virtual void unknown_v0dc(); virtual void unknown_v0e0(); virtual void unknown_v0e4();
    virtual void unknown_v0e8(); virtual void unknown_v0ec(); virtual void unknown_v0f0();
    virtual void unknown_v0f4(); virtual void unknown_v0f8(); virtual void unknown_v0fc();
    virtual void unknown_v100(); virtual void unknown_v104(); virtual void unknown_v108();
    virtual void unknown_v10c(); virtual void unknown_v110(); virtual void unknown_v114();
    virtual void unknown_v118(); virtual void unknown_v11c();
    virtual void UnequipWeapon(bool);

    unsigned char unknown_004[32];
    glitch::scene::ISceneNode *m_sceneNode;
    unsigned char unknown_028[1752];
    WeaponInfos *m_weaponInfos;
};

// Set while the shop is opened from the in-game menu.
extern bool g_openWithIgm;

class SpecialFlashLayout {
public:
    virtual ~SpecialFlashLayout()
    {
        if (m_isLoaded)
            Release();
    }
    virtual void Update(int time);
    virtual void Render();

    void Release();

protected:
    gameswf::RenderFX *m_flash;
    bool m_isLoaded;
};

// Member names are inferred from their use.
class WeaponShopLayout : public SpecialFlashLayout {
public:
    virtual ~WeaponShopLayout();
    virtual void Update(int time);
    virtual void Render();

    void NativeBackKeyInshop();

private:
    Player *m_player;
};

WeaponShopLayout::~WeaponShopLayout()
{
    if (!g_openWithIgm) {
        m_player->UnequipWeapon(true);
        WeaponManager::getInstance()->releaseWeaponInfos(m_player->m_weaponInfos);
        m_player->m_weaponInfos = 0;
        m_player->m_sceneNode->remove();
        gameswf::clearFonts(0);
    }
    gameswf::clearGlyphTextureCaches(0);
}
