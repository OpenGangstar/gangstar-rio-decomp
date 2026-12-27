// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reader of the level of detail records.

#define GAME_LIBRARY_CONTAINERS
#include "StructsRecords.h"

// Retail emits these inline functions, so they are marked used.
#define USED __attribute__((used))

// Local copies of vector::resize() with the zero value folded in, unnamed in retail:
// 0x5e2a34 for vector<float> and 0x5e2d18 for vector<bool>.
void resizeZeroed(std::vector<float> &values, size_t count);
void resizeZeroed(Structs::BitVector &values, size_t count);

namespace std {

// Retail calls the shared copy.
template <>
size_t vector<Structs::InfoLod>::size() const;

}

namespace Structs {

inline void InfoLod::Read(DataStream &stream)
{
    unknown_00 = stream.ReadFloat();
    unknown_04 = stream.ReadFloat();
    unknown_08 = stream.ReadBoolean();
    unknown_09 = stream.ReadBoolean();
    unknown_0a = stream.ReadBoolean();
}

// vector::resize(), in which retail inlines size() once and calls it once.
static inline void resizeLods(std::vector<InfoLod> &values, size_t count, InfoLod value = InfoLod())
{
    if (count < values.inlineSize())
        values._M_erase_at_end(values.begin().base() + count);
    else
        values.insert(values.end(), count - values.size(), value);
}

USED inline void LodDesc::Read(DataStream &stream)
{
    unknown_00 = stream.ReadBoolean();
    resizeZeroed(unknown_04, stream.ReadInt());
    for (int i = 0; i < unknown_04.size(); ++i)
        unknown_04[i] = stream.ReadFloat();
    stream.ReadString(name);
    resizeZeroed(unknown_14, stream.ReadInt());
    for (int i = 0; i < unknown_14.size(); ++i)
        unknown_14[i] = stream.ReadFloat();
    resizeZeroed(unknown_20, stream.ReadInt());
    for (int i = 0; i < unknown_20.size(); ++i)
        unknown_20[i] = stream.ReadFloat();
    resizeZeroed(unknown_2c, stream.ReadInt());
    for (int i = 0; i < unknown_2c.size(); ++i)
        unknown_2c[i] = stream.ReadBoolean();
    resizeZeroed(unknown_40, stream.ReadInt());
    for (int i = 0; i < unknown_40.size(); ++i)
        unknown_40[i] = stream.ReadBoolean();
    resizeLods(unknown_54, stream.ReadInt());
    for (int i = 0; i < unknown_54.inlineSize(); ++i)
        unknown_54[i].Read(stream);
}

}
