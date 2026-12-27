// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=456 --param inline-unit-growth=0
// The inlining limits are fitted: they decide which calls of the string and vector helpers stay out of line.
#define GAME_VECTOR_COPY
#define GAME_SHEET_COPY
#include "StringManagerLibrary.h"

template size_t std::vector<StringManager::String, GameAllocator<StringManager::String> >::size() const;
template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);
template char *GameString::_Rep::_M_clone(const GameAllocator<char> &, size_t);
template void CaseInsensitiveString::_M_copy(char *, const char *, size_t);

StringManager::Sheet &StringManager::Sheet::operator=(const Sheet &other)
{
    isLoaded = other.isLoaded;
    name = other.name;
    strings = other.strings;
    return *this;
}
