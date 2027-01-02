// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=349
// The inlining limit is fitted: it decides which calls of the string and vector helpers stay out of line.
#define GAME_VECTOR_COPY
#define GAME_SHEET_COPY
#include "StringManagerLibrary.h"

// Stand-ins for uses elsewhere in the retail file: without them StringManager::Sheet::operator= and 1 more do not match.
template char *GameString::_Rep::_M_clone(const GameAllocator<char> &, size_t);
template void CaseInsensitiveString::_M_copy(char *, const char *, size_t);

StringManager::Sheet &StringManager::Sheet::operator=(const Sheet &other)
{
    isLoaded = other.isLoaded;
    name = other.name;
    strings = other.strings;
    return *this;
}
