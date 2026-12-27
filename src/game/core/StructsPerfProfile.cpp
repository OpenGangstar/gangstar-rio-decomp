// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Destructor of the performance profiles.

#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
#include "StructsPerfProfile.h"

namespace std {

// Retail calls the shared copy.
template <>
vector<String>::~vector();

}

namespace Structs {

PerfProfile::~PerfProfile()
{
}

}

// Not in retail under this name. A second caller of _M_dispose() stands for the other functions of
// the retail unit: with only one caller GCC would inline _M_dispose() into every destructor.
__attribute__((used)) static void setText(String &text, const String &value)
{
    text = value;
}
