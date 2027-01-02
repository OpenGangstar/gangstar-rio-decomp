// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=13
// Tooltip of a kind of clothes for the menu.
// Does not match yet: 1156 bytes instead of 1152, with retail's calls, stack frame and order of the blocks.
// Two differences were left before round 28, which removed the first:
//   5a8bec-5a8bf0  the two temporary allocators for _M_grab() are at sp+44 and sp+48 in retail, exchanged in ours;
//   5a8c20-5a8c94  after the loop, retail uses the iterator as the end of the destruction, ours keeps the loaded end in
//                  a register of its own. The dump of the SSA passes gives the load of end() a lower number than the
//                  iterator, so GCC replaces the iterator; in retail it must be the other way round.
// The inlining limit is fitted: 11 to 15 give the same code. The instance of _M_dispose() is shared in retail too.
// Round 10, six attempts: the first version; 48 settings of the growth limit and the instances; 36 finer ones; 24 forms of
// the loop, all with the same code; 42 combinations of instances that retail shares (copy constructor, destructors); 50
// settings without early inlining, of which the best has the same size and a third slot exchanged.
// Round 11, five attempts: 3 loops over plain pointers; 14 forms with a helper, a reference or a turned test; 24 growth
// limits without early inlining; 15 more forms of the loop (postfix increment, a named line, a copy of end());
// 20 with the loop in a helper that is expanded late. All forms of
// the loop give the same two differences. The dumps show more: FRE merges the two loads of end() before the loop header is
// copied, and the PHI that closes the loop then hides from DOM that the iterator equals the end. Retail's code needs the
// two loads to be separate until DOM, so the iterators probably became registers only in the late scalar replacement.
// Round 15, four attempts: explicit instances of begin(), end(), ~vector() and the iterator's operators with four growth
// limits (the same two differences, or other sizes); a pointer loop, which gives the comparison retail's operand order, but
// the PHI that closes the loop still hides the equality from DOM; ten loops with the original headers, and ten with a
// statement after the loop. clear() or erase() after the loop makes GCC use the iterator as the end, as in retail, but
// leaves about 70 bytes of extra code. The merged file of the Native functions has the exchanged allocators right and
// keeps the loop difference.
// Round 16, one attempt: the vector filled by a helper, by reference or as its result, the loop in a helper, a reference to
// the vector and a block around it, with three growth limits (10 forms): none is better.
// Round 17, two attempts: an allocator without some or all of its special members (no change), and the strings in variables
// of their own. With the last one named the size is 1152, because it lives to the end, but more lines differ.
// Round 28, 6 attempts, about 190 forms, 1156 bytes. The explicit instance of construct() below puts the two allocators at
// retail's places, so only the loop is left; the instance is fitted and not checked against a copy in retail.
// The extra instruction is "mov r4, r0": the end of the destruction has a register of its own, so the start is loaded into r0.
// Cause, from the dumps: in retail VRP1 replaces the loaded end by the iterator, because both are equal after the loop. Here
// VRP1 finds the same equal ranges but does not substitute them. It does when the last push_back() has no placement new: with a
// plain store, a call, or a test and a store in construct(), or with push_back() or ~basic_string() left as a call. With the
// placement new, a copy of the end of the vector (made through void *) is still there when VRP1 runs; copyprop2 leaves it.
// Why that copy stops the substitution is not known.
// 1: "used" on 36 small functions, alone or in pairs. 2: const iterators, exchanged tests, an index, a second read of the
// argument, a helper for the array, explicit instances of the vector's base. 3: 35 forms of push_back(), construct() and the
// copy constructor; with the ends compared the other way round, or the end in a variable, the size is 1152, but 38 or 40 words
// differ and the loop is unchanged. 4: 30 diagnostic bodies of construct() and forms of operator new. 5: up to four functions
// between construct() and the placement new, and one or two below push_back(). 6: 36 settings of optimization flags.
// Round 33, 3 attempts, 76 builds, 1156 bytes. There is no ".clone." copy, and ~vector() equals retail's copy at 0x3f5d58. Retail's copy
// of push_back() (0x3f6220) has _M_insert_aux() expanded, so its source saw that body; here it is only declared.
// 1: with the body (GAME_VECTOR_GROWTH) and no instance of construct(), growth limits 2 to 50: 1132 to 1740 bytes.
// 2: the same with an instance of _M_insert_aux(), which retail shares at 0x5b2f24: 1156 bytes at 7 to 9, the same extra
// instruction, and the two allocators are exchanged again. 3: instances of push_back(), ~vector(), the copy constructor and
// construct() on top, 16 sets with three limits: 1156 bytes at best. The forms without the extra instruction call push_back()
// for the last text as well, or are 44 bytes or more too short.
#define GAME_INLINE_STRING_EDITING
#define GAME_INLINE_STRING_RELEASE
#include "../../src/game/core/LibraryContainers.h"

extern "C" int sprintf(char *buffer, const char *format, ...);

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);
// A stand-in: this explicit instance delays the expansion of construct(), which puts the allocators into retail's stack slots.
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
    for (std::vector<GameString>::iterator text = texts.begin(); text != texts.end(); ++text)
        tooltips->push((*text).c_str());
}
