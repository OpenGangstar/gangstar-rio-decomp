// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=13 --param max-fields-for-field-sensitive=0
// Tooltip of a kind of clothes for the menu.
// The three parameters in FLAGS are fitted and stand in for source that is still unknown:
// - The two growth limits stand in for the size of the original file; 11 to 15 give the same code.
// - max-fields-for-field-sensitive=0 makes the points-to analysis treat the vector as one variable. Without it
//   the analysis marks only the end of the vector, where push_back() constructs with placement new, and then no pass
//   may use the iterator as the end of the destruction, as retail does (1156 bytes). Only the bytes support it; no
//   other file here uses it.
// The loop's test is written as a negated "==": with "!=" one register copy is left (1156 bytes).
// The explicit instance of _M_dispose() exists in retail too, where it is shared.
#define GAME_INLINE_STRING_EDITING
#define GAME_INLINE_STRING_RELEASE
#include "../core/LibraryContainers.h"

extern "C" int sprintf(char *buffer, const char *format, ...);

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);
// A stand-in: this explicit instance delays the expansion of construct(), which puts the allocators into retail's
// stack slots.
template void GameAllocator<GameString>::construct(GameString *, const GameString &);

namespace gameswf {

class ASArray;

class ASValue {
public:
    enum Type { UNDEFINED = 0, OBJECT = 5 };

    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    double toNumber() const;
    void setString(const char *text);
    void dropRefs();
    ASArray *toArray() const { return type == OBJECT ? payload.array : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        ASArray *array;
        int words[2];
    } payload;
};

class ASArray {
public:
    void push(const ASValue &value);
};

struct ASEnvironment {
    ASValue *stack;
};

class FunctionCall {
public:
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ASEnvironment *environment;
    int argumentCount;
    int firstArgument;
};

}

void EraseArray(gameswf::ASArray *array);

namespace glot {
class TrackingManager {
public:
    static TrackingManager *GetInstance();
};
}
void TrackEvent(glot::TrackingManager *manager, int event, int value); // Name inferred, at 0x5b4dbc.

class StringManager {
public:
    const char *getString(int id) const;
};

// The bonus of one kind of clothes: percent for each level and the text that names it. Names inferred.
struct OutfitBonus {
    int percent;
    int text;
};

// Partial layout.
class ShopItemManager {
public:
    unsigned char unknown_00[96];
    OutfitBonus bonuses[4];
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
    ShopItemManager *shopItemManager;
};

// Partial layout.
class PlayerCustoms {
public:
    void *unknown_00;
    int *levels; // name inferred
};

// Partial layout.
class Player {
public:
    static Player *s_player;
    const PlayerCustoms *getCustoms() const;

    unsigned char unknown_000[1660];
    int level;
};

static inline const PlayerCustoms *getPlayerCustoms()
{
    return Player::s_player ? Player::s_player->getCustoms() : 0;
}

// Gives the menu the tooltip of a kind of clothes: its name and the bonus that the player has from it.
void NativeGetOutfitTooltips(const gameswf::FunctionCall &call)
{
    const int kind = static_cast<int>(call.arg(0).toNumber());
    gameswf::ASArray *tooltips = call.arg(1).toArray();
    std::vector<GameString> texts;
    const StringManager *strings = Application::s_application->stringManager;
    const ShopItemManager *items = Application::s_application->shopItemManager;
    char bonus[256];
    TrackEvent(glot::TrackingManager::GetInstance(), 9163, Player::s_player->level + 1);
    switch (kind) {
    case 0: {
        const int level = getPlayerCustoms()->levels[0];
        sprintf(bonus, "%s + %i%%", strings->getString(4387), items->bonuses[1].percent * level);
        texts.push_back(strings->getString(items->bonuses[1].text));
        break;
    }
    case 1: {
        const int level = getPlayerCustoms()->levels[1];
        sprintf(bonus, "%s + %i%%", strings->getString(4389), items->bonuses[3].percent * level);
        texts.push_back(strings->getString(items->bonuses[3].text));
        break;
    }
    case 2: {
        const int level = getPlayerCustoms()->levels[2];
        sprintf(bonus, "%s + %i%%", strings->getString(4391), items->bonuses[0].percent * level);
        texts.push_back(strings->getString(items->bonuses[0].text));
        break;
    }
    case 3: {
        const int level = getPlayerCustoms()->levels[3];
        sprintf(bonus, "%s + %i%%", strings->getString(4393), items->bonuses[2].percent * level);
        texts.push_back(strings->getString(items->bonuses[2].text));
        break;
    }
    }
    texts.push_back(bonus);
    EraseArray(tooltips);
    for (std::vector<GameString>::iterator text = texts.begin(); !(text == texts.end()); ++text)
        tooltips->push((*text).c_str());
}
