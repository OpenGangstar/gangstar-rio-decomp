// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining --param inline-unit-growth=0 --param large-unit-insns=1180 -fno-tree-copy-prop -fno-tree-dominator-opts
// The names of the sounds of a character.
//
// Retail releases 86 of the 94 strings by a call of the shared _M_dispose and has it inline for eight
// neighbors, +0x134 to +0x150. A nested record of eight strings reproduces that. The unit limit selects
// how many calls GCC expands. Without the two -fno-tree flags seven comparisons with the shared empty
// string have their operands swapped.

#define GAME_INLINE_STRING_RELEASE
#include "LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace Structs {

// The nesting is inferred from the destructor; the name is not in retail.
struct SoundGroup {
    String unknown_00;
    String unknown_04;
    String unknown_08;
    String unknown_0c;
    String unknown_10;
    String unknown_14;
    String unknown_18;
    String unknown_1c;
};

// Meanings of the strings are unknown.
struct CharacterSoundFX {
    ~CharacterSoundFX();

    String unknown_00;
    String unknown_04;
    String unknown_08;
    String unknown_0c;
    String unknown_10;
    String unknown_14;
    String unknown_18;
    String unknown_1c;
    String unknown_20;
    String unknown_24;
    String unknown_28;
    String unknown_2c;
    String unknown_30;
    String unknown_34;
    String unknown_38;
    String unknown_3c;
    String unknown_40;
    String unknown_44;
    String unknown_48;
    String unknown_4c;
    String unknown_50;
    String unknown_54;
    String unknown_58;
    String unknown_5c;
    String unknown_60;
    String unknown_64;
    String unknown_68;
    String unknown_6c;
    String unknown_70;
    String unknown_74;
    String unknown_78;
    String unknown_7c;
    String unknown_80;
    String unknown_84;
    String unknown_88;
    String unknown_8c;
    String unknown_90;
    String unknown_94;
    String unknown_98;
    String unknown_9c;
    String unknown_a0;
    String unknown_a4;
    String unknown_a8;
    String unknown_ac;
    String unknown_b0;
    String unknown_b4;
    String unknown_b8;
    String unknown_bc;
    String unknown_c0;
    String unknown_c4;
    String unknown_c8;
    String unknown_cc;
    String unknown_d0;
    String unknown_d4;
    String unknown_d8;
    String unknown_dc;
    String unknown_e0;
    String unknown_e4;
    String unknown_e8;
    String unknown_ec;
    String unknown_f0;
    String unknown_f4;
    String unknown_f8;
    String unknown_fc;
    String unknown_100;
    String unknown_104;
    String unknown_108;
    String unknown_10c;
    String unknown_110;
    String unknown_114;
    String unknown_118;
    String unknown_11c;
    String unknown_120;
    String unknown_124;
    String unknown_128;
    String unknown_12c;
    String unknown_130;
    SoundGroup unknown_134;
    String unknown_154;
    String unknown_158;
    String unknown_15c;
    String unknown_160;
    String unknown_164;
    String unknown_168;
    String unknown_16c;
    String unknown_170;
    String unknown_174;
};

CharacterSoundFX::~CharacterSoundFX()
{
}

}
