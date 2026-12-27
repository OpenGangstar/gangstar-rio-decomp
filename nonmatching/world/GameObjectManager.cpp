// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Functions of GameObjectManager that do not match yet. The rest is in src/game/world.

#include "../../src/game/world/GameObjectManager.h"

extern "C" int strncasecmp(const char *a, const char *b, size_t count);

// 2 of 38 words differ: for an empty list retail returns -1 with a conditional pop at +0x28,
// this build branches to the common exit.
// Finds the metatype whose name is the longest prefix of the given name, ignoring case.
// Returns its index, or -1 if there is none.
int GameObjectManager::GetMetatypeFromName(const char *name)
{
    int result = -1;
    size_t bestLength = 0;
    const size_t count = metatypes.size();
    for (int i = 0; i < count; ++i) {
        const MetatypeInfo &info = metatypes[i];
        if (info.type != -1) {
            const size_t length = info.nameLength;
            if (length > bestLength && !strncasecmp(name, info.name, length)) {
                bestLength = length;
                result = i;
            }
        }
    }
    return result;
}
