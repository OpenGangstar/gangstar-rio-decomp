// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
#include "GameObjectManager.h"

extern "C" int strncasecmp(const char *a, const char *b, size_t count);

// Finds the metatype whose name is the longest prefix of the given name, ignoring case.
// Returns its index, or -1 if there is none.
int GameObjectManager::GetMetatypeFromName(const char *name)
{
    const size_t count = metatypes.size();
    if (count == 0)
        return -1;
    int bestMatch = -1;
    size_t bestLength = 0;
    for (int i = 0; i < count; ++i) {
        const MetatypeInfo &info = metatypes[i];
        if (info.type != -1) {
            const size_t length = info.nameLength;
            if (length > bestLength && !strncasecmp(name, info.name, length)) {
                bestLength = length;
                bestMatch = i;
            }
        }
    }
    // The separate result lets GCC return -1 for an empty list without a jump to the common exit.
    const int result = bestMatch;
    return result;
}
