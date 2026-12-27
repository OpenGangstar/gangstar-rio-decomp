// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

namespace Structs {
struct PerfProfile {
    unsigned char unknown_00[24];
    std::vector<int> memoryRange;
};
}

// The range is a lower and an upper limit.
bool has_Memory_Range(Structs::PerfProfile &profile)
{
    return (int)profile.memoryRange.size() == 2;
}
