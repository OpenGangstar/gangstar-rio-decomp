// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

namespace Structs {
struct PerfProfile {
    unsigned char unknown_00[0x34];
    std::vector<int, GameAllocator<int> > screenHeights; // The lower and upper bound, when present.
};
}

bool has_ScreenHeight_Range(Structs::PerfProfile &profile)
{
    return (int)profile.screenHeights.size() == 2;
}
