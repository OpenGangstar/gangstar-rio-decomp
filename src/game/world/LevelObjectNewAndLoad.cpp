// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted in part from the reader in src/game/core/Structs.cpp. Members named unknown_ are inferred.
#include "LevelObject.h"

template <typename Char, typename Traits, typename Alloc>
__attribute__((always_inline)) inline void std::basic_string<Char, Traits, Alloc>::_Rep::_M_dispose(const Alloc &)
{
    if (__builtin_expect(this != &empty(), false))
        if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
            CustomFree(this, 0);
}

class DataStream {
public:
    int ReadInt();
    bool ReadBoolean();
    void ReadString(GameString &text);
};

// Retail's compiler split off a local copy of vector<int>::resize() with the zero value folded in (0x419dec). It has
// no symbol, so the name is inferred.
void resizeZeroed(std::vector<int, GameAllocator<int> > &values, size_t count);

namespace Structs {

inline GameObjectBasic::~GameObjectBasic() {}

inline void GameObjectBasic::Read(DataStream &stream)
{
    unknown_00 = stream.ReadInt();
    stream.ReadString(unknown_04);
    unknown_08 = stream.ReadInt();
    resizeZeroed(unknown_0c, stream.ReadInt());
    for (int i = 0; static_cast<size_t>(i) < unknown_0c.size(); ++i)
        unknown_0c[i] = stream.ReadInt();
    unknown_18 = stream.ReadInt();
    unknown_1c = stream.ReadInt();
    unknown_20 = stream.ReadInt();
    unknown_24 = stream.ReadBoolean();
    stream.ReadString(unknown_28);
    unknown_2c = stream.ReadInt();
    stream.ReadString(unknown_30);
    stream.ReadString(unknown_34);
    unknown_38[0] = stream.ReadInt();
    unknown_38[1] = stream.ReadInt();
    unknown_38[2] = stream.ReadInt();
    unknown_38[3] = stream.ReadInt();
    unknown_38[4] = stream.ReadInt();
    unknown_38[5] = stream.ReadInt();
    unknown_38[6] = stream.ReadInt();
    unknown_38[7] = stream.ReadInt();
    unknown_38[8] = stream.ReadInt();
    unknown_38[9] = stream.ReadInt();
    unknown_38[10] = stream.ReadInt();
}

}

LevelObject *LevelObject::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::GameObjectBasic data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}
