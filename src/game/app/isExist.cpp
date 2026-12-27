// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

bool isExist(GameString &value, std::vector<GameString, GameAllocator<GameString> > &values)
{
    const int count = values.size();
    for (int i = 0; i < count; ++i) {
        if (values[i] == value)
            return true;
    }
    return false;
}
