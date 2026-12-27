// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Readers that fill vectors, and the destructor of the level of detail records.

#include "StructsRecords.h"

// Retail emits these inline functions, so they are marked used.
#define USED __attribute__((used))

// Retail's compiler split two local copies of vector<int>::resize() off with the zero value
// folded in: 0x51d354, and 0x5e29e4 for SpawnPoint. They have no symbols, so the names are inferred.
void resizeZeroed(std::vector<int> &values, size_t count);
void resizeZeroedSpawn(std::vector<int> &values, size_t count);

namespace Structs {

USED inline void Vehicle::Read(DataStream &stream)
{
    GameObjectBasic::Read(stream);
    unknown_64 = stream.ReadBoolean();
    unknown_68 = stream.ReadInt();
    unknown_6c = stream.ReadInt();
    unknown_70 = stream.ReadFloat();
    unknown_74 = stream.ReadBoolean();
    unknown_75 = stream.ReadBoolean();
    unknown_76 = stream.ReadBoolean();
    unknown_78 = stream.ReadInt();
    unknown_7c = stream.ReadInt();
    unknown_80 = stream.ReadInt();
    unknown_84 = stream.ReadInt();
    unknown_88 = stream.ReadInt();
    unknown_8c = stream.ReadFloat();
    unknown_90 = stream.ReadInt();
    unknown_94 = stream.ReadFloat();
    unknown_98 = stream.ReadBoolean();
    resizeZeroed(unknown_9c, stream.ReadInt());
    for (int i = 0; i < unknown_9c.size(); ++i)
        unknown_9c[i] = stream.ReadInt();
    unknown_a8 = stream.ReadInt();
    unknown_ac = stream.ReadInt();
    unknown_b0 = stream.ReadFloat();
    unknown_b4 = stream.ReadInt();
    unknown_b8 = stream.ReadFloat();
    unknown_bc = stream.ReadInt();
    unknown_c0 = stream.ReadInt();
    unknown_c4 = stream.ReadFloat();
    unknown_c8 = stream.ReadFloat();
    unknown_cc = stream.ReadFloat();
    unknown_d0 = stream.ReadInt();
    stream.ReadString(unknown_d4);
    unknown_d8 = stream.ReadBoolean();
    unknown_dc = stream.ReadInt();
    unknown_e0 = stream.ReadInt();
    unknown_e4 = stream.ReadBoolean();
    unknown_e5 = stream.ReadBoolean();
    unknown_e8 = stream.ReadInt();
    unknown_ec = stream.ReadInt();
    unknown_f0 = stream.ReadBoolean();
    unknown_f4 = stream.ReadInt();
    unknown_f8 = stream.ReadInt();
    unknown_fc = stream.ReadInt();
    unknown_100 = stream.ReadInt();
    stream.ReadString(unknown_104);
    unknown_108 = stream.ReadInt();
    unknown_10c = stream.ReadInt();
    unknown_110 = stream.ReadInt();
    unknown_114 = stream.ReadBoolean();
    unknown_115 = stream.ReadBoolean();
    unknown_116 = stream.ReadBoolean();
    unknown_118 = stream.ReadInt();
    unknown_11c = stream.ReadInt();
    unknown_120 = stream.ReadInt();
    stream.ReadString(unknown_124);
    unknown_128 = stream.ReadInt();
    unknown_12c = stream.ReadFloat();
    unknown_130 = stream.ReadFloat();
    unknown_134 = stream.ReadFloat();
    unknown_138 = stream.ReadFloat();
    unknown_13c = stream.ReadFloat();
    unknown_140 = stream.ReadFloat();
    unknown_144 = stream.ReadFloat();
    unknown_148 = stream.ReadFloat();
    unknown_14c = stream.ReadFloat();
    unknown_150 = stream.ReadFloat();
    unknown_154 = stream.ReadInt();
    unknown_158 = stream.ReadInt();
    unknown_15c = stream.ReadFloat();
    unknown_160 = stream.ReadInt();
    unknown_164 = stream.ReadFloat();
}

USED inline void NPC::Read(DataStream &stream)
{
    GameObjectBasic::Read(stream);
    unknown_64 = stream.ReadBoolean();
    unknown_68 = stream.ReadInt();
    unknown_6c = stream.ReadBoolean();
    unknown_70 = stream.ReadInt();
    resizeZeroed(unknown_74, stream.ReadInt());
    for (int i = 0; i < unknown_74.size(); ++i)
        unknown_74[i] = stream.ReadInt();
    resizeZeroed(unknown_80, stream.ReadInt());
    for (int i = 0; i < unknown_80.size(); ++i)
        unknown_80[i] = stream.ReadInt();
    unknown_8c = stream.ReadBoolean();
    unknown_90 = stream.ReadInt();
    stream.ReadString(unknown_94);
    unknown_98 = stream.ReadInt();
    unknown_9c = stream.ReadInt();
    unknown_a0 = stream.ReadFloat();
    unknown_a4 = stream.ReadInt();
    unknown_a8 = stream.ReadFloat();
    unknown_ac = stream.ReadInt();
    unknown_b0 = stream.ReadFloat();
    unknown_b4 = stream.ReadFloat();
    unknown_b8 = stream.ReadFloat();
    unknown_bc = stream.ReadFloat();
    unknown_c0 = stream.ReadBoolean();
    unknown_c4 = stream.ReadFloat();
    unknown_c8 = stream.ReadInt();
    unknown_cc = stream.ReadInt();
    unknown_d0 = stream.ReadInt();
    unknown_d4 = stream.ReadInt();
    unknown_d8 = stream.ReadFloat();
    unknown_dc = stream.ReadInt();
    unknown_e0 = stream.ReadFloat();
    unknown_e4 = stream.ReadInt();
    unknown_e8 = stream.ReadInt();
    unknown_ec = stream.ReadFloat();
    unknown_f0 = stream.ReadInt();
    unknown_f4 = stream.ReadInt();
    unknown_f8 = stream.ReadInt();
}

USED inline void SpawnPoint::Read(DataStream &stream)
{
    GameObjectBasic::Read(stream);
    unknown_64 = stream.ReadInt();
    resizeZeroedSpawn(unknown_68, stream.ReadInt());
    for (int i = 0; i < unknown_68.size(); ++i)
        unknown_68[i] = stream.ReadInt();
    unknown_74 = stream.ReadInt();
    unknown_78 = stream.ReadInt();
}

LodDesc::~LodDesc()
{
}

}
