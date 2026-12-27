// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Readers of the data file records. The simple ones follow gangstar-mv-decomp and
// gangstar-wch-decomp; Rio stores strings and vectors instead of allocated arrays.

#include "StructsRecords.h"

// Retail emits these inline functions, so they are marked used.
#define USED __attribute__((used))

namespace Structs {

USED inline void SVector3::Read(DataStream &stream)
{
    unknown_00 = stream.ReadInt();
    unknown_04 = stream.ReadInt();
    unknown_08 = stream.ReadInt();
}

USED inline void SColor::Read(DataStream &stream)
{
    unknown_00 = stream.ReadInt();
    unknown_04 = stream.ReadInt();
    unknown_08 = stream.ReadInt();
    unknown_0c = stream.ReadInt();
}

__attribute__((used, noinline)) inline void GameObjectBasic::Read(DataStream &stream)
{
    unknown_00 = stream.ReadInt();
    stream.ReadString(unknown_04);
    unknown_08 = stream.ReadInt();
    unknown_0c.resize(stream.ReadInt());
    for (int i = 0; i < unknown_0c.size(); ++i)
        unknown_0c[i] = stream.ReadInt();
    unknown_18 = stream.ReadInt();
    unknown_1c = stream.ReadInt();
    unknown_20 = stream.ReadInt();
    unknown_24 = stream.ReadBoolean();
    stream.ReadString(unknown_28);
    unknown_2c = stream.ReadInt();
    stream.ReadString(unknown_30);
    stream.ReadString(unknown_34);
    unknown_38 = stream.ReadInt();
    unknown_3c = stream.ReadInt();
    unknown_40 = stream.ReadInt();
    unknown_44 = stream.ReadInt();
    unknown_48 = stream.ReadInt();
    unknown_4c = stream.ReadInt();
    unknown_50 = stream.ReadInt();
    unknown_54 = stream.ReadInt();
    unknown_58 = stream.ReadInt();
    unknown_5c = stream.ReadInt();
    unknown_60 = stream.ReadInt();
}

USED inline void Checkpoint::Read(DataStream &stream)
{
    GameObjectBasic::Read(stream);
    unknown_64 = stream.ReadInt();
    unknown_68 = stream.ReadInt();
    unknown_6c = stream.ReadBoolean();
    unknown_6d = stream.ReadBoolean();
    unknown_70 = stream.ReadInt();
    unknown_74 = stream.ReadInt();
    unknown_78 = stream.ReadBoolean();
}

USED inline void GameObject::Read(DataStream &stream)
{
    GameObjectBasic::Read(stream);
    unknown_64 = stream.ReadInt();
    unknown_68 = stream.ReadFloat();
    unknown_6c = stream.ReadInt();
    unknown_70 = stream.ReadInt();
    unknown_74 = stream.ReadInt();
    unknown_78 = stream.ReadInt();
    unknown_7c = stream.ReadBoolean();
    unknown_80 = stream.ReadInt();
    unknown_84 = stream.ReadInt();
    unknown_88 = stream.ReadBoolean();
    unknown_89 = stream.ReadBoolean();
    unknown_8c = stream.ReadFloat();
    unknown_90 = stream.ReadFloat();
    unknown_94 = stream.ReadInt();
    unknown_98 = stream.ReadInt();
    unknown_9c = stream.ReadInt();
    unknown_a0 = stream.ReadInt();
    unknown_a4 = stream.ReadInt();
    unknown_a8 = stream.ReadInt();
    unknown_ac = stream.ReadInt();
    unknown_b0 = stream.ReadInt();
    unknown_b4 = stream.ReadInt();
    unknown_b8 = stream.ReadInt();
    unknown_bc = stream.ReadInt();
    unknown_c0 = stream.ReadInt();
}

USED inline void Weapon::Read(DataStream &stream)
{
    GameObjectBasic::Read(stream);
    unknown_64 = stream.ReadInt();
    unknown_68 = stream.ReadInt();
    unknown_6c = stream.ReadInt();
    unknown_70 = stream.ReadInt();
    unknown_74 = stream.ReadBoolean();
    unknown_78 = stream.ReadInt();
    unknown_7c = stream.ReadInt();
    unknown_80 = stream.ReadInt();
    unknown_84 = stream.ReadInt();
    unknown_88 = stream.ReadInt();
    unknown_8c = stream.ReadInt();
    unknown_90 = stream.ReadInt();
    stream.ReadString(unknown_94);
    unknown_98 = stream.ReadInt();
    unknown_9c = stream.ReadInt();
    unknown_a0 = stream.ReadInt();
    unknown_a4 = stream.ReadInt();
    unknown_a8 = stream.ReadInt();
    unknown_ac = stream.ReadInt();
    unknown_b0 = stream.ReadInt();
    unknown_b4 = stream.ReadInt();
    unknown_b8 = stream.ReadInt();
    stream.ReadString(unknown_bc);
    stream.ReadString(unknown_c0);
    stream.ReadString(unknown_c4);
    unknown_c8 = stream.ReadInt();
    unknown_cc = stream.ReadInt();
    unknown_d0 = stream.ReadInt();
    unknown_d4 = stream.ReadInt();
    unknown_d8 = stream.ReadInt();
    stream.ReadString(unknown_dc);
    unknown_e0 = stream.ReadInt();
    stream.ReadString(unknown_e4);
    unknown_e8 = stream.ReadInt();
    unknown_ec = stream.ReadInt();
    stream.ReadString(unknown_f0);
    unknown_f4 = stream.ReadInt();
    unknown_f8 = stream.ReadInt();
    unknown_fc = stream.ReadInt();
    unknown_100 = stream.ReadInt();
    unknown_104 = stream.ReadInt();
    unknown_108 = stream.ReadInt();
}

USED inline void CharacterSoundFX::Read(DataStream &stream)
{
    stream.ReadString(unknown_00);
    stream.ReadString(unknown_04);
    stream.ReadString(unknown_08);
    stream.ReadString(unknown_0c);
    stream.ReadString(unknown_10);
    stream.ReadString(unknown_14);
    stream.ReadString(unknown_18);
    stream.ReadString(unknown_1c);
    stream.ReadString(unknown_20);
    stream.ReadString(unknown_24);
    stream.ReadString(unknown_28);
    stream.ReadString(unknown_2c);
    stream.ReadString(unknown_30);
    stream.ReadString(unknown_34);
    stream.ReadString(unknown_38);
    stream.ReadString(unknown_3c);
    stream.ReadString(unknown_40);
    stream.ReadString(unknown_44);
    stream.ReadString(unknown_48);
    stream.ReadString(unknown_4c);
    stream.ReadString(unknown_50);
    stream.ReadString(unknown_54);
    stream.ReadString(unknown_58);
    stream.ReadString(unknown_5c);
    stream.ReadString(unknown_60);
    stream.ReadString(unknown_64);
    stream.ReadString(unknown_68);
    stream.ReadString(unknown_6c);
    stream.ReadString(unknown_70);
    stream.ReadString(unknown_74);
    stream.ReadString(unknown_78);
    stream.ReadString(unknown_7c);
    stream.ReadString(unknown_80);
    stream.ReadString(unknown_84);
    stream.ReadString(unknown_88);
    stream.ReadString(unknown_8c);
    stream.ReadString(unknown_90);
    stream.ReadString(unknown_94);
    stream.ReadString(unknown_98);
    stream.ReadString(unknown_9c);
    stream.ReadString(unknown_a0);
    stream.ReadString(unknown_a4);
    stream.ReadString(unknown_a8);
    stream.ReadString(unknown_ac);
    stream.ReadString(unknown_b0);
    stream.ReadString(unknown_b4);
    stream.ReadString(unknown_b8);
    stream.ReadString(unknown_bc);
    stream.ReadString(unknown_c0);
    stream.ReadString(unknown_c4);
    stream.ReadString(unknown_c8);
    stream.ReadString(unknown_cc);
    stream.ReadString(unknown_d0);
    stream.ReadString(unknown_d4);
    stream.ReadString(unknown_d8);
    stream.ReadString(unknown_dc);
    stream.ReadString(unknown_e0);
    stream.ReadString(unknown_e4);
    stream.ReadString(unknown_e8);
    stream.ReadString(unknown_ec);
    stream.ReadString(unknown_f0);
    stream.ReadString(unknown_f4);
    stream.ReadString(unknown_f8);
    stream.ReadString(unknown_fc);
    stream.ReadString(unknown_100);
    stream.ReadString(unknown_104);
    stream.ReadString(unknown_108);
    stream.ReadString(unknown_10c);
    stream.ReadString(unknown_110);
    stream.ReadString(unknown_114);
    stream.ReadString(unknown_118);
    stream.ReadString(unknown_11c);
    stream.ReadString(unknown_120);
    stream.ReadString(unknown_124);
    stream.ReadString(unknown_128);
    stream.ReadString(unknown_12c);
    stream.ReadString(unknown_130);
    stream.ReadString(unknown_134);
    stream.ReadString(unknown_138);
    stream.ReadString(unknown_13c);
    stream.ReadString(unknown_140);
    stream.ReadString(unknown_144);
    stream.ReadString(unknown_148);
    stream.ReadString(unknown_14c);
    stream.ReadString(unknown_150);
    stream.ReadString(unknown_154);
    stream.ReadString(unknown_158);
    stream.ReadString(unknown_15c);
    stream.ReadString(unknown_160);
    stream.ReadString(unknown_164);
    stream.ReadString(unknown_168);
    stream.ReadString(unknown_16c);
    stream.ReadString(unknown_170);
    stream.ReadString(unknown_174);
}

USED inline void SpecialLevel::Read(DataStream &stream)
{
    unknown_00 = stream.ReadInt();
    unknown_04 = stream.ReadInt();
    stream.ReadString(unknown_08);
    stream.ReadString(unknown_0c);
    unknown_10.resize(stream.ReadInt());
    for (int i = 0; i < unknown_10.size(); ++i)
        unknown_10[i] = stream.ReadInt();
}

USED inline void ShopStock::Read(DataStream &stream)
{
    unknown_00 = stream.ReadBoolean();
    unknown_04.resize(stream.ReadInt());
    for (int i = 0; i < unknown_04.size(); ++i)
        unknown_04[i] = stream.ReadInt();
    unknown_10.resize(stream.ReadInt());
    for (int i = 0; i < unknown_10.size(); ++i)
        unknown_10[i] = stream.ReadInt();
    unknown_1c.resize(stream.ReadInt());
    for (int i = 0; i < unknown_1c.size(); ++i)
        unknown_1c[i] = stream.ReadInt();
    stream.ReadString(unknown_28);
    unknown_2c = stream.ReadBoolean();
    unknown_30.resize(stream.ReadInt());
    for (int i = 0; i < unknown_30.size(); ++i)
        unknown_30[i] = stream.ReadInt();
    unknown_3c.resize(stream.ReadInt());
    for (int i = 0; i < unknown_3c.size(); ++i)
        unknown_3c[i] = stream.ReadInt();
}

CharacterSoundFX::CharacterSoundFX()
{
}

GameObjectBasic::GameObjectBasic()
{
}

GameObjectBasic::~GameObjectBasic()
{
}

Location::Location(const Location &other)
    : unknown_00(other.unknown_00), unknown_04(other.unknown_04), unknown_08(other.unknown_08),
      unknown_0c(other.unknown_0c), unknown_10(other.unknown_10), unknown_14(other.unknown_14),
      unknown_18(other.unknown_18), unknown_1c(other.unknown_1c)
{
}

}
