// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define GAME_INLINE_STRING_COMPARE
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class MenuFlash {
public:
    unsigned char unknown_000[0x114];
    const char *name; // name inferred from the comparison below
};

// Predicate that finds a flash movie by name.
struct isFlash {
    bool operator()(MenuFlash *flash);

    const GameString &name;
};

// Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
__attribute__((used)) inline bool isFlash::operator()(MenuFlash *flash)
{
    return name == flash->name;
}
