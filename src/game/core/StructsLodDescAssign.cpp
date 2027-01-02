// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=4
// The two limits are fitted, a stand-in for the inlining budget of the original file: without them Structs::LodDesc::operator= does not match.
// Assignment of the level of detail records.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_ASSIGN
#define GAME_VECTOR_COPY
#include "StructsRecords.h"

namespace std {

template <bool IsMove, bool IsSimple, class Category>
struct __copy_move {
    template <class T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

template <>
inline Structs::InfoLod *__copy_m(const Structs::InfoLod *first, const Structs::InfoLod *last,
                                  Structs::InfoLod *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}

template <>
inline Structs::InfoLod *__copy_m(Structs::InfoLod *first, Structs::InfoLod *last, Structs::InfoLod *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}

// Retail calls the shared copies.
template <>
vector<float> &vector<float>::operator=(const vector &other);

}

namespace Structs {

LodDesc &LodDesc::operator=(const LodDesc &other)
{
    unknown_00 = other.unknown_00;
    unknown_04 = other.unknown_04;
    name = other.name;
    unknown_14 = other.unknown_14;
    unknown_20 = other.unknown_20;
    unknown_2c = other.unknown_2c;
    unknown_40 = other.unknown_40;
    unknown_54 = other.unknown_54;
    return *this;
}

}
