// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

namespace Structs {
struct PerfProfile {
    unsigned char unknown_00[0x24];
    std::vector<String> modelNames;
};
}

bool has_Model_Names(Structs::PerfProfile &profile)
{
    return (int)profile.modelNames.size() != 0 && profile.modelNames[0].size() != 0;
}
