// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

namespace Structs {
struct PerfProfile {
    unsigned char unknown_00[0x40];
    std::vector<int, GameAllocator<int> > screenWidths; // The lower and upper bound, when present.
};
}

bool has_ScreenWidth_Range(Structs::PerfProfile &profile)
{
    return (int)profile.screenWidths.size() == 2;
}
