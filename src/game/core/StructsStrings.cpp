// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Functions of the data file records in which retail inlined the release of the strings.

#include "StructsRecords.h"

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

namespace std {

template <class Char, class Traits, class Alloc>
inline void basic_string<Char, Traits, Alloc>::_Rep::_M_dispose(const Alloc &)
{
    if (__builtin_expect(this != &empty(), false))
        if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
            CustomFree(this, 0);
}

}

namespace Structs {

inline GameObjectBasic::GameObjectBasic()
{
}

Vehicle::Vehicle()
{
}

SpecialLevel::~SpecialLevel()
{
}

}
