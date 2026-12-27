// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

namespace Structs {
struct PerfProfile {
    unsigned char unknown_00[0x0c];
    std::vector<String> gpuNames;
};
}

bool has_GPU_Names(Structs::PerfProfile &profile)
{
    return (int)profile.gpuNames.size() != 0 && profile.gpuNames[0].size() != 0;
}
