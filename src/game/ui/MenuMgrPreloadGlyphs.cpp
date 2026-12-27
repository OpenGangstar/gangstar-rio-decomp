// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Separate from MenuMgr.cpp because retail guards the stack of this function.
// Partial layouts; members named unknown_ are inferred.

class StringManager {
public:
    const char *getCurrentPackString() const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

namespace gameswf {
class Character;
struct PlayerContext;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();

private:
    char unknown_00[36]; // Contains a text buffer in retail, which is the reason for the guard.
};

class RenderFX {
public:
    void preloadGlyphs(CharacterHandle character);
};
}

class MenuFlash : public gameswf::RenderFX {
};

struct RTTI {
    int unknown_00;
    const RTTI *parent;
    int unknown_08;
};

class GameState {
public:
    virtual ~GameState();
    virtual const RTTI *GetRtti() const;
};

template <class T>
inline T *rtti_cast(GameState *state)
{
    if (state) {
        for (const RTTI *type = state->GetRtti(); type; type = type->parent) {
            if (type == &T::sRtti)
                return static_cast<T *>(state);
        }
    }
    return 0;
}

class MenuMgr;

class GSMain : public GameState {
public:
    static RTTI sRtti;

    int unknown_04;
    MenuMgr *menu;
};

class StateMachine {
public:
    static StateMachine *getInstance();

    GameState *getCurrentState() { return getStateCount() ? m_last[-1] : 0; }

private:
    unsigned int getStateCount() const { return m_last - m_first; }

    unsigned char unknown_00[16];
    GameState **m_first;
    GameState **m_last;
    GameState **m_end;
};

class MenuMgr {
public:
    void preloadGlyphs(bool clearCaches);
    MenuFlash *GetFlash(const char *name);

private:
    unsigned char unknown_00[201];
    bool asianFont;
};

void MenuMgr::preloadGlyphs(bool clearCaches)
{
    Application::s_application->stringManager->getCurrentPackString();
    if (clearCaches) {
        gameswf::clearFonts(0);
        gameswf::clearGlyphTextureCaches(0);
    }
    if (!asianFont) {
        // Retail reads the member even when the cast fails.
        rtti_cast<GSMain>(StateMachine::getInstance()->getCurrentState())->menu->GetFlash("MainMenu")->preloadGlyphs(gameswf::CharacterHandle(0));
    }
}
