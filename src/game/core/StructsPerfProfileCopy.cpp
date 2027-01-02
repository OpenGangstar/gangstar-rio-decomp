// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=37
// The implicit copy constructor of the performance profiles. The two limits stand for the inlining
// budget of the retail unit. The explicit instances give the inlined library members the same order
// as in retail; the last one is the function that copies the profiles.

#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
#define GAME_VECTOR_COPY
#define GAME_VECTOR_FILL
#define GAME_INLINE_STRING_GRAB
#define GAME_PERF_PROFILE_ONLY_ASSIGN_CALLED
#include "StructsPerfProfile.h"

namespace std {

// Retail calls the shared copies.
template <>
vector<String>::vector(const vector &other);
template <>
vector<String> &vector<String>::operator=(const vector &other);
template <>
vector<int>::vector(const vector &other);
template <>
vector<int> &vector<int>::operator=(const vector &other);
template <>
vector<float> &vector<float>::operator=(const vector &other);

}

// Stand-ins for uses elsewhere in the retail file, here and below: without the first Structs::PerfProfile::PerfProfile has
// 1388 bytes in place of 1332.
template size_t std::vector<Structs::ALodOverride>::size() const;
template void GameAllocator<Structs::ALodOverride>::construct(Structs::ALodOverride *, const Structs::ALodOverride &);
template String::basic_string(const String &);

// Retail has this instance as a separate function.
template void std::vector<Structs::PerfProfile>::_M_fill_insert(iterator position, size_t count,
                                                                const Structs::PerfProfile &value);
