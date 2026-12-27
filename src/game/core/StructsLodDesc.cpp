// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Copy constructor of the level of detail records.

#define GAME_LIBRARY_CONTAINERS
#define GAME_VECTOR_COPY
#include "StructsRecords.h"

namespace std {

// Retail calls the shared copy.
template <>
vector<float>::vector(const vector &other);

}

namespace Structs {

LodDesc::LodDesc(const LodDesc &other)
    : unknown_00(other.unknown_00), unknown_04(other.unknown_04), name(other.name), unknown_14(other.unknown_14),
      unknown_20(other.unknown_20), unknown_2c(other.unknown_2c), unknown_40(other.unknown_40),
      unknown_54(other.unknown_54)
{
}

}
