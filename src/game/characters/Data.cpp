// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The animation records of the script data. Adapted from gangstar-mv-decomp
// src/game/characters/AnimationManager.cpp and src/game/ai/NPC.cpp; Rio's animation
// set holds 236 animations, one per action, and the meaning of each one is unknown.

// Keeps the readers independent of the inliner's budget for this file.
// Stand-in for the inlining budget of the original file: without always_inline Data::AnimationSet::read has 7748 bytes in
// place of 9824.
#define ALWAYS_INLINE inline __attribute__((always_inline))

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
};

namespace Endian {

template <class T> void SwapFromLittleToSystem(T* value);

template <class T> inline void swapInline(T* value)
{
    int one = 1;
    if (*reinterpret_cast<char*>(&one) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(value);
        // Written from the end of the value: for one-byte values the compiler then
        // drops the loop only after inlining, which decides the operand order of
        // the comparison in the other loops of the same reader.
        unsigned char* last = reinterpret_cast<unsigned char*>(value + 1) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

}

template <class T> ALWAYS_INLINE void readRaw(IStreamBase* stream, T& value)
{
    stream->read(reinterpret_cast<unsigned char*>(&value), sizeof(value));
}

inline void readFlag(IStreamBase* stream, bool& value)
{
    readRaw(stream, value);
    Endian::swapInline(&value);
}

// Retail expands SwapFromLittleToSystem in AnimationDescriptor and calls it in
// AnimationSet. The choice looks like the inliner's budget for the original unit,
// which this file cannot reproduce, so the two forms are spelled out here.
template <class T> ALWAYS_INLINE void readValue(IStreamBase* stream, T& value)
{
    readRaw(stream, value);
    Endian::SwapFromLittleToSystem(&value);
}

template <class T> inline void readValueInline(IStreamBase* stream, T& value)
{
    readRaw(stream, value);
    Endian::swapInline(&value);
}

namespace Data {

class AnimationDescriptor {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

private:
    int animation;
    int unknown_08;
    bool unknown_0c;
    int unknown_10;
    int unknown_14;
    int type; // 1 full, 3 sub, 4 blend2, 5 blend9
};

class AnimationSet {
public:
    AnimationSet(const AnimationSet& other);
    AnimationSet& operator=(const AnimationSet& other);
    virtual void finalize();
    virtual void read(IStreamBase* stream);

private:
    int unknown_004;
    int unknown_008;
    int unknown_00c;
    int unknown_010;
    int unknown_014;
    int unknown_018;
    int unknown_01c;
    int unknown_020;
    int unknown_024;
    int unknown_028;
    int unknown_02c;
    int unknown_030;
    int unknown_034;
    int unknown_038;
    int unknown_03c;
    int unknown_040;
    int unknown_044;
    int unknown_048;
    int unknown_04c;
    int unknown_050;
    int unknown_054;
    int unknown_058;
    int unknown_05c;
    int unknown_060;
    int unknown_064;
    int unknown_068;
    int unknown_06c;
    int unknown_070;
    int unknown_074;
    int unknown_078;
    int unknown_07c;
    int unknown_080;
    int unknown_084;
    int unknown_088;
    int unknown_08c;
    int unknown_090;
    int unknown_094;
    int unknown_098;
    int unknown_09c;
    int unknown_0a0;
    int unknown_0a4;
    int unknown_0a8;
    int unknown_0ac;
    int unknown_0b0;
    int unknown_0b4;
    int unknown_0b8;
    int unknown_0bc;
    int unknown_0c0;
    int unknown_0c4;
    int unknown_0c8;
    int unknown_0cc;
    int unknown_0d0;
    int unknown_0d4;
    int unknown_0d8;
    int unknown_0dc;
    int unknown_0e0;
    int unknown_0e4;
    int unknown_0e8;
    int unknown_0ec;
    int unknown_0f0;
    int unknown_0f4;
    int unknown_0f8;
    int unknown_0fc;
    int unknown_100;
    int unknown_104;
    int unknown_108;
    int unknown_10c;
    int unknown_110;
    int unknown_114;
    int unknown_118;
    int unknown_11c;
    int unknown_120;
    int unknown_124;
    int unknown_128;
    int unknown_12c;
    int unknown_130;
    int unknown_134;
    int unknown_138;
    int unknown_13c;
    int unknown_140;
    int unknown_144;
    int unknown_148;
    int unknown_14c;
    int unknown_150;
    int unknown_154;
    int unknown_158;
    int unknown_15c;
    int unknown_160;
    int unknown_164;
    int unknown_168;
    int unknown_16c;
    int unknown_170;
    int unknown_174;
    int unknown_178;
    int unknown_17c;
    int unknown_180;
    int unknown_184;
    int unknown_188;
    int unknown_18c;
    int unknown_190;
    int unknown_194;
    int unknown_198;
    int unknown_19c;
    int unknown_1a0;
    int unknown_1a4;
    int unknown_1a8;
    int unknown_1ac;
    int unknown_1b0;
    int unknown_1b4;
    int unknown_1b8;
    int unknown_1bc;
    int unknown_1c0;
    int unknown_1c4;
    int unknown_1c8;
    int unknown_1cc;
    int unknown_1d0;
    int unknown_1d4;
    int unknown_1d8;
    int unknown_1dc;
    int unknown_1e0;
    int unknown_1e4;
    int unknown_1e8;
    int unknown_1ec;
    int unknown_1f0;
    int unknown_1f4;
    int unknown_1f8;
    int unknown_1fc;
    int unknown_200;
    int unknown_204;
    int unknown_208;
    int unknown_20c;
    int unknown_210;
    int unknown_214;
    int unknown_218;
    int unknown_21c;
    int unknown_220;
    int unknown_224;
    int unknown_228;
    int unknown_22c;
    int unknown_230;
    int unknown_234;
    int unknown_238;
    int unknown_23c;
    int unknown_240;
    int unknown_244;
    int unknown_248;
    int unknown_24c;
    int unknown_250;
    int unknown_254;
    int unknown_258;
    int unknown_25c;
    int unknown_260;
    int unknown_264;
    int unknown_268;
    int unknown_26c;
    int unknown_270;
    int unknown_274;
    int unknown_278;
    int unknown_27c;
    int unknown_280;
    int unknown_284;
    int unknown_288;
    int unknown_28c;
    int unknown_290;
    int unknown_294;
    int unknown_298;
    int unknown_29c;
    int unknown_2a0;
    int unknown_2a4;
    int unknown_2a8;
    int unknown_2ac;
    int unknown_2b0;
    int unknown_2b4;
    int unknown_2b8;
    int unknown_2bc;
    int unknown_2c0;
    int unknown_2c4;
    int unknown_2c8;
    int unknown_2cc;
    int unknown_2d0;
    int unknown_2d4;
    int unknown_2d8;
    int unknown_2dc;
    int unknown_2e0;
    int unknown_2e4;
    int unknown_2e8;
    int unknown_2ec;
    int unknown_2f0;
    int unknown_2f4;
    int unknown_2f8;
    int unknown_2fc;
    int unknown_300;
    int unknown_304;
    int unknown_308;
    int unknown_30c;
    int unknown_310;
    int unknown_314;
    int unknown_318;
    int unknown_31c;
    int unknown_320;
    int unknown_324;
    int unknown_328;
    int unknown_32c;
    int unknown_330;
    int unknown_334;
    int unknown_338;
    int unknown_33c;
    int unknown_340;
    int unknown_344;
    int unknown_348;
    int unknown_34c;
    int unknown_350;
    int unknown_354;
    int unknown_358;
    int unknown_35c;
    int unknown_360;
    int unknown_364;
    int unknown_368;
    int unknown_36c;
    int unknown_370;
    int unknown_374;
    int unknown_378;
    int unknown_37c;
    int unknown_380;
    int unknown_384;
    int unknown_388;
    int unknown_38c;
    int unknown_390;
    int unknown_394;
    int unknown_398;
    int unknown_39c;
    int unknown_3a0;
    int unknown_3a4;
    int unknown_3a8;
    int unknown_3ac;
    int unknown_3b0;
};

void AnimationDescriptor::finalize()
{
}

void AnimationDescriptor::read(IStreamBase* stream)
{
    readValueInline(stream, animation);
    readValueInline(stream, unknown_08);
    readFlag(stream, unknown_0c);
    readValueInline(stream, unknown_10);
    readValueInline(stream, unknown_14);
    readValueInline(stream, type);
}

AnimationSet::AnimationSet(const AnimationSet& other)
    : unknown_004(other.unknown_004),
      unknown_008(other.unknown_008),
      unknown_00c(other.unknown_00c),
      unknown_010(other.unknown_010),
      unknown_014(other.unknown_014),
      unknown_018(other.unknown_018),
      unknown_01c(other.unknown_01c),
      unknown_020(other.unknown_020),
      unknown_024(other.unknown_024),
      unknown_028(other.unknown_028),
      unknown_02c(other.unknown_02c),
      unknown_030(other.unknown_030),
      unknown_034(other.unknown_034),
      unknown_038(other.unknown_038),
      unknown_03c(other.unknown_03c),
      unknown_040(other.unknown_040),
      unknown_044(other.unknown_044),
      unknown_048(other.unknown_048),
      unknown_04c(other.unknown_04c),
      unknown_050(other.unknown_050),
      unknown_054(other.unknown_054),
      unknown_058(other.unknown_058),
      unknown_05c(other.unknown_05c),
      unknown_060(other.unknown_060),
      unknown_064(other.unknown_064),
      unknown_068(other.unknown_068),
      unknown_06c(other.unknown_06c),
      unknown_070(other.unknown_070),
      unknown_074(other.unknown_074),
      unknown_078(other.unknown_078),
      unknown_07c(other.unknown_07c),
      unknown_080(other.unknown_080),
      unknown_084(other.unknown_084),
      unknown_088(other.unknown_088),
      unknown_08c(other.unknown_08c),
      unknown_090(other.unknown_090),
      unknown_094(other.unknown_094),
      unknown_098(other.unknown_098),
      unknown_09c(other.unknown_09c),
      unknown_0a0(other.unknown_0a0),
      unknown_0a4(other.unknown_0a4),
      unknown_0a8(other.unknown_0a8),
      unknown_0ac(other.unknown_0ac),
      unknown_0b0(other.unknown_0b0),
      unknown_0b4(other.unknown_0b4),
      unknown_0b8(other.unknown_0b8),
      unknown_0bc(other.unknown_0bc),
      unknown_0c0(other.unknown_0c0),
      unknown_0c4(other.unknown_0c4),
      unknown_0c8(other.unknown_0c8),
      unknown_0cc(other.unknown_0cc),
      unknown_0d0(other.unknown_0d0),
      unknown_0d4(other.unknown_0d4),
      unknown_0d8(other.unknown_0d8),
      unknown_0dc(other.unknown_0dc),
      unknown_0e0(other.unknown_0e0),
      unknown_0e4(other.unknown_0e4),
      unknown_0e8(other.unknown_0e8),
      unknown_0ec(other.unknown_0ec),
      unknown_0f0(other.unknown_0f0),
      unknown_0f4(other.unknown_0f4),
      unknown_0f8(other.unknown_0f8),
      unknown_0fc(other.unknown_0fc),
      unknown_100(other.unknown_100),
      unknown_104(other.unknown_104),
      unknown_108(other.unknown_108),
      unknown_10c(other.unknown_10c),
      unknown_110(other.unknown_110),
      unknown_114(other.unknown_114),
      unknown_118(other.unknown_118),
      unknown_11c(other.unknown_11c),
      unknown_120(other.unknown_120),
      unknown_124(other.unknown_124),
      unknown_128(other.unknown_128),
      unknown_12c(other.unknown_12c),
      unknown_130(other.unknown_130),
      unknown_134(other.unknown_134),
      unknown_138(other.unknown_138),
      unknown_13c(other.unknown_13c),
      unknown_140(other.unknown_140),
      unknown_144(other.unknown_144),
      unknown_148(other.unknown_148),
      unknown_14c(other.unknown_14c),
      unknown_150(other.unknown_150),
      unknown_154(other.unknown_154),
      unknown_158(other.unknown_158),
      unknown_15c(other.unknown_15c),
      unknown_160(other.unknown_160),
      unknown_164(other.unknown_164),
      unknown_168(other.unknown_168),
      unknown_16c(other.unknown_16c),
      unknown_170(other.unknown_170),
      unknown_174(other.unknown_174),
      unknown_178(other.unknown_178),
      unknown_17c(other.unknown_17c),
      unknown_180(other.unknown_180),
      unknown_184(other.unknown_184),
      unknown_188(other.unknown_188),
      unknown_18c(other.unknown_18c),
      unknown_190(other.unknown_190),
      unknown_194(other.unknown_194),
      unknown_198(other.unknown_198),
      unknown_19c(other.unknown_19c),
      unknown_1a0(other.unknown_1a0),
      unknown_1a4(other.unknown_1a4),
      unknown_1a8(other.unknown_1a8),
      unknown_1ac(other.unknown_1ac),
      unknown_1b0(other.unknown_1b0),
      unknown_1b4(other.unknown_1b4),
      unknown_1b8(other.unknown_1b8),
      unknown_1bc(other.unknown_1bc),
      unknown_1c0(other.unknown_1c0),
      unknown_1c4(other.unknown_1c4),
      unknown_1c8(other.unknown_1c8),
      unknown_1cc(other.unknown_1cc),
      unknown_1d0(other.unknown_1d0),
      unknown_1d4(other.unknown_1d4),
      unknown_1d8(other.unknown_1d8),
      unknown_1dc(other.unknown_1dc),
      unknown_1e0(other.unknown_1e0),
      unknown_1e4(other.unknown_1e4),
      unknown_1e8(other.unknown_1e8),
      unknown_1ec(other.unknown_1ec),
      unknown_1f0(other.unknown_1f0),
      unknown_1f4(other.unknown_1f4),
      unknown_1f8(other.unknown_1f8),
      unknown_1fc(other.unknown_1fc),
      unknown_200(other.unknown_200),
      unknown_204(other.unknown_204),
      unknown_208(other.unknown_208),
      unknown_20c(other.unknown_20c),
      unknown_210(other.unknown_210),
      unknown_214(other.unknown_214),
      unknown_218(other.unknown_218),
      unknown_21c(other.unknown_21c),
      unknown_220(other.unknown_220),
      unknown_224(other.unknown_224),
      unknown_228(other.unknown_228),
      unknown_22c(other.unknown_22c),
      unknown_230(other.unknown_230),
      unknown_234(other.unknown_234),
      unknown_238(other.unknown_238),
      unknown_23c(other.unknown_23c),
      unknown_240(other.unknown_240),
      unknown_244(other.unknown_244),
      unknown_248(other.unknown_248),
      unknown_24c(other.unknown_24c),
      unknown_250(other.unknown_250),
      unknown_254(other.unknown_254),
      unknown_258(other.unknown_258),
      unknown_25c(other.unknown_25c),
      unknown_260(other.unknown_260),
      unknown_264(other.unknown_264),
      unknown_268(other.unknown_268),
      unknown_26c(other.unknown_26c),
      unknown_270(other.unknown_270),
      unknown_274(other.unknown_274),
      unknown_278(other.unknown_278),
      unknown_27c(other.unknown_27c),
      unknown_280(other.unknown_280),
      unknown_284(other.unknown_284),
      unknown_288(other.unknown_288),
      unknown_28c(other.unknown_28c),
      unknown_290(other.unknown_290),
      unknown_294(other.unknown_294),
      unknown_298(other.unknown_298),
      unknown_29c(other.unknown_29c),
      unknown_2a0(other.unknown_2a0),
      unknown_2a4(other.unknown_2a4),
      unknown_2a8(other.unknown_2a8),
      unknown_2ac(other.unknown_2ac),
      unknown_2b0(other.unknown_2b0),
      unknown_2b4(other.unknown_2b4),
      unknown_2b8(other.unknown_2b8),
      unknown_2bc(other.unknown_2bc),
      unknown_2c0(other.unknown_2c0),
      unknown_2c4(other.unknown_2c4),
      unknown_2c8(other.unknown_2c8),
      unknown_2cc(other.unknown_2cc),
      unknown_2d0(other.unknown_2d0),
      unknown_2d4(other.unknown_2d4),
      unknown_2d8(other.unknown_2d8),
      unknown_2dc(other.unknown_2dc),
      unknown_2e0(other.unknown_2e0),
      unknown_2e4(other.unknown_2e4),
      unknown_2e8(other.unknown_2e8),
      unknown_2ec(other.unknown_2ec),
      unknown_2f0(other.unknown_2f0),
      unknown_2f4(other.unknown_2f4),
      unknown_2f8(other.unknown_2f8),
      unknown_2fc(other.unknown_2fc),
      unknown_300(other.unknown_300),
      unknown_304(other.unknown_304),
      unknown_308(other.unknown_308),
      unknown_30c(other.unknown_30c),
      unknown_310(other.unknown_310),
      unknown_314(other.unknown_314),
      unknown_318(other.unknown_318),
      unknown_31c(other.unknown_31c),
      unknown_320(other.unknown_320),
      unknown_324(other.unknown_324),
      unknown_328(other.unknown_328),
      unknown_32c(other.unknown_32c),
      unknown_330(other.unknown_330),
      unknown_334(other.unknown_334),
      unknown_338(other.unknown_338),
      unknown_33c(other.unknown_33c),
      unknown_340(other.unknown_340),
      unknown_344(other.unknown_344),
      unknown_348(other.unknown_348),
      unknown_34c(other.unknown_34c),
      unknown_350(other.unknown_350),
      unknown_354(other.unknown_354),
      unknown_358(other.unknown_358),
      unknown_35c(other.unknown_35c),
      unknown_360(other.unknown_360),
      unknown_364(other.unknown_364),
      unknown_368(other.unknown_368),
      unknown_36c(other.unknown_36c),
      unknown_370(other.unknown_370),
      unknown_374(other.unknown_374),
      unknown_378(other.unknown_378),
      unknown_37c(other.unknown_37c),
      unknown_380(other.unknown_380),
      unknown_384(other.unknown_384),
      unknown_388(other.unknown_388),
      unknown_38c(other.unknown_38c),
      unknown_390(other.unknown_390),
      unknown_394(other.unknown_394),
      unknown_398(other.unknown_398),
      unknown_39c(other.unknown_39c),
      unknown_3a0(other.unknown_3a0),
      unknown_3a4(other.unknown_3a4),
      unknown_3a8(other.unknown_3a8),
      unknown_3ac(other.unknown_3ac),
      unknown_3b0(other.unknown_3b0)
{
}

AnimationSet& AnimationSet::operator=(const AnimationSet& other)
{
    unknown_004 = other.unknown_004;
    unknown_008 = other.unknown_008;
    unknown_00c = other.unknown_00c;
    unknown_010 = other.unknown_010;
    unknown_014 = other.unknown_014;
    unknown_018 = other.unknown_018;
    unknown_01c = other.unknown_01c;
    unknown_020 = other.unknown_020;
    unknown_024 = other.unknown_024;
    unknown_028 = other.unknown_028;
    unknown_02c = other.unknown_02c;
    unknown_030 = other.unknown_030;
    unknown_034 = other.unknown_034;
    unknown_038 = other.unknown_038;
    unknown_03c = other.unknown_03c;
    unknown_040 = other.unknown_040;
    unknown_044 = other.unknown_044;
    unknown_048 = other.unknown_048;
    unknown_04c = other.unknown_04c;
    unknown_050 = other.unknown_050;
    unknown_054 = other.unknown_054;
    unknown_058 = other.unknown_058;
    unknown_05c = other.unknown_05c;
    unknown_060 = other.unknown_060;
    unknown_064 = other.unknown_064;
    unknown_068 = other.unknown_068;
    unknown_06c = other.unknown_06c;
    unknown_070 = other.unknown_070;
    unknown_074 = other.unknown_074;
    unknown_078 = other.unknown_078;
    unknown_07c = other.unknown_07c;
    unknown_080 = other.unknown_080;
    unknown_084 = other.unknown_084;
    unknown_088 = other.unknown_088;
    unknown_08c = other.unknown_08c;
    unknown_090 = other.unknown_090;
    unknown_094 = other.unknown_094;
    unknown_098 = other.unknown_098;
    unknown_09c = other.unknown_09c;
    unknown_0a0 = other.unknown_0a0;
    unknown_0a4 = other.unknown_0a4;
    unknown_0a8 = other.unknown_0a8;
    unknown_0ac = other.unknown_0ac;
    unknown_0b0 = other.unknown_0b0;
    unknown_0b4 = other.unknown_0b4;
    unknown_0b8 = other.unknown_0b8;
    unknown_0bc = other.unknown_0bc;
    unknown_0c0 = other.unknown_0c0;
    unknown_0c4 = other.unknown_0c4;
    unknown_0c8 = other.unknown_0c8;
    unknown_0cc = other.unknown_0cc;
    unknown_0d0 = other.unknown_0d0;
    unknown_0d4 = other.unknown_0d4;
    unknown_0d8 = other.unknown_0d8;
    unknown_0dc = other.unknown_0dc;
    unknown_0e0 = other.unknown_0e0;
    unknown_0e4 = other.unknown_0e4;
    unknown_0e8 = other.unknown_0e8;
    unknown_0ec = other.unknown_0ec;
    unknown_0f0 = other.unknown_0f0;
    unknown_0f4 = other.unknown_0f4;
    unknown_0f8 = other.unknown_0f8;
    unknown_0fc = other.unknown_0fc;
    unknown_100 = other.unknown_100;
    unknown_104 = other.unknown_104;
    unknown_108 = other.unknown_108;
    unknown_10c = other.unknown_10c;
    unknown_110 = other.unknown_110;
    unknown_114 = other.unknown_114;
    unknown_118 = other.unknown_118;
    unknown_11c = other.unknown_11c;
    unknown_120 = other.unknown_120;
    unknown_124 = other.unknown_124;
    unknown_128 = other.unknown_128;
    unknown_12c = other.unknown_12c;
    unknown_130 = other.unknown_130;
    unknown_134 = other.unknown_134;
    unknown_138 = other.unknown_138;
    unknown_13c = other.unknown_13c;
    unknown_140 = other.unknown_140;
    unknown_144 = other.unknown_144;
    unknown_148 = other.unknown_148;
    unknown_14c = other.unknown_14c;
    unknown_150 = other.unknown_150;
    unknown_154 = other.unknown_154;
    unknown_158 = other.unknown_158;
    unknown_15c = other.unknown_15c;
    unknown_160 = other.unknown_160;
    unknown_164 = other.unknown_164;
    unknown_168 = other.unknown_168;
    unknown_16c = other.unknown_16c;
    unknown_170 = other.unknown_170;
    unknown_174 = other.unknown_174;
    unknown_178 = other.unknown_178;
    unknown_17c = other.unknown_17c;
    unknown_180 = other.unknown_180;
    unknown_184 = other.unknown_184;
    unknown_188 = other.unknown_188;
    unknown_18c = other.unknown_18c;
    unknown_190 = other.unknown_190;
    unknown_194 = other.unknown_194;
    unknown_198 = other.unknown_198;
    unknown_19c = other.unknown_19c;
    unknown_1a0 = other.unknown_1a0;
    unknown_1a4 = other.unknown_1a4;
    unknown_1a8 = other.unknown_1a8;
    unknown_1ac = other.unknown_1ac;
    unknown_1b0 = other.unknown_1b0;
    unknown_1b4 = other.unknown_1b4;
    unknown_1b8 = other.unknown_1b8;
    unknown_1bc = other.unknown_1bc;
    unknown_1c0 = other.unknown_1c0;
    unknown_1c4 = other.unknown_1c4;
    unknown_1c8 = other.unknown_1c8;
    unknown_1cc = other.unknown_1cc;
    unknown_1d0 = other.unknown_1d0;
    unknown_1d4 = other.unknown_1d4;
    unknown_1d8 = other.unknown_1d8;
    unknown_1dc = other.unknown_1dc;
    unknown_1e0 = other.unknown_1e0;
    unknown_1e4 = other.unknown_1e4;
    unknown_1e8 = other.unknown_1e8;
    unknown_1ec = other.unknown_1ec;
    unknown_1f0 = other.unknown_1f0;
    unknown_1f4 = other.unknown_1f4;
    unknown_1f8 = other.unknown_1f8;
    unknown_1fc = other.unknown_1fc;
    unknown_200 = other.unknown_200;
    unknown_204 = other.unknown_204;
    unknown_208 = other.unknown_208;
    unknown_20c = other.unknown_20c;
    unknown_210 = other.unknown_210;
    unknown_214 = other.unknown_214;
    unknown_218 = other.unknown_218;
    unknown_21c = other.unknown_21c;
    unknown_220 = other.unknown_220;
    unknown_224 = other.unknown_224;
    unknown_228 = other.unknown_228;
    unknown_22c = other.unknown_22c;
    unknown_230 = other.unknown_230;
    unknown_234 = other.unknown_234;
    unknown_238 = other.unknown_238;
    unknown_23c = other.unknown_23c;
    unknown_240 = other.unknown_240;
    unknown_244 = other.unknown_244;
    unknown_248 = other.unknown_248;
    unknown_24c = other.unknown_24c;
    unknown_250 = other.unknown_250;
    unknown_254 = other.unknown_254;
    unknown_258 = other.unknown_258;
    unknown_25c = other.unknown_25c;
    unknown_260 = other.unknown_260;
    unknown_264 = other.unknown_264;
    unknown_268 = other.unknown_268;
    unknown_26c = other.unknown_26c;
    unknown_270 = other.unknown_270;
    unknown_274 = other.unknown_274;
    unknown_278 = other.unknown_278;
    unknown_27c = other.unknown_27c;
    unknown_280 = other.unknown_280;
    unknown_284 = other.unknown_284;
    unknown_288 = other.unknown_288;
    unknown_28c = other.unknown_28c;
    unknown_290 = other.unknown_290;
    unknown_294 = other.unknown_294;
    unknown_298 = other.unknown_298;
    unknown_29c = other.unknown_29c;
    unknown_2a0 = other.unknown_2a0;
    unknown_2a4 = other.unknown_2a4;
    unknown_2a8 = other.unknown_2a8;
    unknown_2ac = other.unknown_2ac;
    unknown_2b0 = other.unknown_2b0;
    unknown_2b4 = other.unknown_2b4;
    unknown_2b8 = other.unknown_2b8;
    unknown_2bc = other.unknown_2bc;
    unknown_2c0 = other.unknown_2c0;
    unknown_2c4 = other.unknown_2c4;
    unknown_2c8 = other.unknown_2c8;
    unknown_2cc = other.unknown_2cc;
    unknown_2d0 = other.unknown_2d0;
    unknown_2d4 = other.unknown_2d4;
    unknown_2d8 = other.unknown_2d8;
    unknown_2dc = other.unknown_2dc;
    unknown_2e0 = other.unknown_2e0;
    unknown_2e4 = other.unknown_2e4;
    unknown_2e8 = other.unknown_2e8;
    unknown_2ec = other.unknown_2ec;
    unknown_2f0 = other.unknown_2f0;
    unknown_2f4 = other.unknown_2f4;
    unknown_2f8 = other.unknown_2f8;
    unknown_2fc = other.unknown_2fc;
    unknown_300 = other.unknown_300;
    unknown_304 = other.unknown_304;
    unknown_308 = other.unknown_308;
    unknown_30c = other.unknown_30c;
    unknown_310 = other.unknown_310;
    unknown_314 = other.unknown_314;
    unknown_318 = other.unknown_318;
    unknown_31c = other.unknown_31c;
    unknown_320 = other.unknown_320;
    unknown_324 = other.unknown_324;
    unknown_328 = other.unknown_328;
    unknown_32c = other.unknown_32c;
    unknown_330 = other.unknown_330;
    unknown_334 = other.unknown_334;
    unknown_338 = other.unknown_338;
    unknown_33c = other.unknown_33c;
    unknown_340 = other.unknown_340;
    unknown_344 = other.unknown_344;
    unknown_348 = other.unknown_348;
    unknown_34c = other.unknown_34c;
    unknown_350 = other.unknown_350;
    unknown_354 = other.unknown_354;
    unknown_358 = other.unknown_358;
    unknown_35c = other.unknown_35c;
    unknown_360 = other.unknown_360;
    unknown_364 = other.unknown_364;
    unknown_368 = other.unknown_368;
    unknown_36c = other.unknown_36c;
    unknown_370 = other.unknown_370;
    unknown_374 = other.unknown_374;
    unknown_378 = other.unknown_378;
    unknown_37c = other.unknown_37c;
    unknown_380 = other.unknown_380;
    unknown_384 = other.unknown_384;
    unknown_388 = other.unknown_388;
    unknown_38c = other.unknown_38c;
    unknown_390 = other.unknown_390;
    unknown_394 = other.unknown_394;
    unknown_398 = other.unknown_398;
    unknown_39c = other.unknown_39c;
    unknown_3a0 = other.unknown_3a0;
    unknown_3a4 = other.unknown_3a4;
    unknown_3a8 = other.unknown_3a8;
    unknown_3ac = other.unknown_3ac;
    unknown_3b0 = other.unknown_3b0;
    return *this;
}

void AnimationSet::finalize()
{
}

void AnimationSet::read(IStreamBase* stream)
{
    readValue(stream, unknown_004);
    readValue(stream, unknown_008);
    readValue(stream, unknown_00c);
    readValue(stream, unknown_010);
    readValue(stream, unknown_014);
    readValue(stream, unknown_018);
    readValue(stream, unknown_01c);
    readValue(stream, unknown_020);
    readValue(stream, unknown_024);
    readValue(stream, unknown_028);
    readValue(stream, unknown_02c);
    readValue(stream, unknown_030);
    readValue(stream, unknown_034);
    readValue(stream, unknown_038);
    readValue(stream, unknown_03c);
    readValue(stream, unknown_040);
    readValue(stream, unknown_044);
    readValue(stream, unknown_048);
    readValue(stream, unknown_04c);
    readValue(stream, unknown_050);
    readValue(stream, unknown_054);
    readValue(stream, unknown_058);
    readValue(stream, unknown_05c);
    readValue(stream, unknown_060);
    readValue(stream, unknown_064);
    readValue(stream, unknown_068);
    readValue(stream, unknown_06c);
    readValue(stream, unknown_070);
    readValue(stream, unknown_074);
    readValue(stream, unknown_078);
    readValue(stream, unknown_07c);
    readValue(stream, unknown_080);
    readValue(stream, unknown_084);
    readValue(stream, unknown_088);
    readValue(stream, unknown_08c);
    readValue(stream, unknown_090);
    readValue(stream, unknown_094);
    readValue(stream, unknown_098);
    readValue(stream, unknown_09c);
    readValue(stream, unknown_0a0);
    readValue(stream, unknown_0a4);
    readValue(stream, unknown_0a8);
    readValue(stream, unknown_0ac);
    readValue(stream, unknown_0b0);
    readValue(stream, unknown_0b4);
    readValue(stream, unknown_0b8);
    readValue(stream, unknown_0bc);
    readValue(stream, unknown_0c0);
    readValue(stream, unknown_0c4);
    readValue(stream, unknown_0c8);
    readValue(stream, unknown_0cc);
    readValue(stream, unknown_0d0);
    readValue(stream, unknown_0d4);
    readValue(stream, unknown_0d8);
    readValue(stream, unknown_0dc);
    readValue(stream, unknown_0e0);
    readValue(stream, unknown_0e4);
    readValue(stream, unknown_0e8);
    readValue(stream, unknown_0ec);
    readValue(stream, unknown_0f0);
    readValue(stream, unknown_0f4);
    readValue(stream, unknown_0f8);
    readValue(stream, unknown_0fc);
    readValue(stream, unknown_100);
    readValue(stream, unknown_104);
    readValue(stream, unknown_108);
    readValue(stream, unknown_10c);
    readValue(stream, unknown_110);
    readValue(stream, unknown_114);
    readValue(stream, unknown_118);
    readValue(stream, unknown_11c);
    readValue(stream, unknown_120);
    readValue(stream, unknown_124);
    readValue(stream, unknown_128);
    readValue(stream, unknown_12c);
    readValue(stream, unknown_130);
    readValue(stream, unknown_134);
    readValue(stream, unknown_138);
    readValue(stream, unknown_13c);
    readValue(stream, unknown_140);
    readValue(stream, unknown_144);
    readValue(stream, unknown_148);
    readValue(stream, unknown_14c);
    readValue(stream, unknown_150);
    readValue(stream, unknown_154);
    readValue(stream, unknown_158);
    readValue(stream, unknown_15c);
    readValue(stream, unknown_160);
    readValue(stream, unknown_164);
    readValue(stream, unknown_168);
    readValue(stream, unknown_16c);
    readValue(stream, unknown_170);
    readValue(stream, unknown_174);
    readValue(stream, unknown_178);
    readValue(stream, unknown_17c);
    readValue(stream, unknown_180);
    readValue(stream, unknown_184);
    readValue(stream, unknown_188);
    readValue(stream, unknown_18c);
    readValue(stream, unknown_190);
    readValue(stream, unknown_194);
    readValue(stream, unknown_198);
    readValue(stream, unknown_19c);
    readValue(stream, unknown_1a0);
    readValue(stream, unknown_1a4);
    readValue(stream, unknown_1a8);
    readValue(stream, unknown_1ac);
    readValue(stream, unknown_1b0);
    readValue(stream, unknown_1b4);
    readValue(stream, unknown_1b8);
    readValue(stream, unknown_1bc);
    readValue(stream, unknown_1c0);
    readValue(stream, unknown_1c4);
    readValue(stream, unknown_1c8);
    readValue(stream, unknown_1cc);
    readValue(stream, unknown_1d0);
    readValue(stream, unknown_1d4);
    readValue(stream, unknown_1d8);
    readValue(stream, unknown_1dc);
    readValue(stream, unknown_1e0);
    readValue(stream, unknown_1e4);
    readValue(stream, unknown_1e8);
    readValue(stream, unknown_1ec);
    readValue(stream, unknown_1f0);
    readValue(stream, unknown_1f4);
    readValue(stream, unknown_1f8);
    readValue(stream, unknown_1fc);
    readValue(stream, unknown_200);
    readValue(stream, unknown_204);
    readValue(stream, unknown_208);
    readValue(stream, unknown_20c);
    readValue(stream, unknown_210);
    readValue(stream, unknown_214);
    readValue(stream, unknown_218);
    readValue(stream, unknown_21c);
    readValue(stream, unknown_220);
    readValue(stream, unknown_224);
    readValue(stream, unknown_228);
    readValue(stream, unknown_22c);
    readValue(stream, unknown_230);
    readValue(stream, unknown_234);
    readValue(stream, unknown_238);
    readValue(stream, unknown_23c);
    readValue(stream, unknown_240);
    readValue(stream, unknown_244);
    readValue(stream, unknown_248);
    readValue(stream, unknown_24c);
    readValue(stream, unknown_250);
    readValue(stream, unknown_254);
    readValue(stream, unknown_258);
    readValue(stream, unknown_25c);
    readValue(stream, unknown_260);
    readValue(stream, unknown_264);
    readValue(stream, unknown_268);
    readValue(stream, unknown_26c);
    readValue(stream, unknown_270);
    readValue(stream, unknown_274);
    readValue(stream, unknown_278);
    readValue(stream, unknown_27c);
    readValue(stream, unknown_280);
    readValue(stream, unknown_284);
    readValue(stream, unknown_288);
    readValue(stream, unknown_28c);
    readValue(stream, unknown_290);
    readValue(stream, unknown_294);
    readValue(stream, unknown_298);
    readValue(stream, unknown_29c);
    readValue(stream, unknown_2a0);
    readValue(stream, unknown_2a4);
    readValue(stream, unknown_2a8);
    readValue(stream, unknown_2ac);
    readValue(stream, unknown_2b0);
    readValue(stream, unknown_2b4);
    readValue(stream, unknown_2b8);
    readValue(stream, unknown_2bc);
    readValue(stream, unknown_2c0);
    readValue(stream, unknown_2c4);
    readValue(stream, unknown_2c8);
    readValue(stream, unknown_2cc);
    readValue(stream, unknown_2d0);
    readValue(stream, unknown_2d4);
    readValue(stream, unknown_2d8);
    readValue(stream, unknown_2dc);
    readValue(stream, unknown_2e0);
    readValue(stream, unknown_2e4);
    readValue(stream, unknown_2e8);
    readValue(stream, unknown_2ec);
    readValue(stream, unknown_2f0);
    readValue(stream, unknown_2f4);
    readValue(stream, unknown_2f8);
    readValue(stream, unknown_2fc);
    readValue(stream, unknown_300);
    readValue(stream, unknown_304);
    readValue(stream, unknown_308);
    readValue(stream, unknown_30c);
    readValue(stream, unknown_310);
    readValue(stream, unknown_314);
    readValue(stream, unknown_318);
    readValue(stream, unknown_31c);
    readValue(stream, unknown_320);
    readValue(stream, unknown_324);
    readValue(stream, unknown_328);
    readValue(stream, unknown_32c);
    readValue(stream, unknown_330);
    readValue(stream, unknown_334);
    readValue(stream, unknown_338);
    readValue(stream, unknown_33c);
    readValue(stream, unknown_340);
    readValue(stream, unknown_344);
    readValue(stream, unknown_348);
    readValue(stream, unknown_34c);
    readValue(stream, unknown_350);
    readValue(stream, unknown_354);
    readValue(stream, unknown_358);
    readValue(stream, unknown_35c);
    readValue(stream, unknown_360);
    readValue(stream, unknown_364);
    readValue(stream, unknown_368);
    readValue(stream, unknown_36c);
    readValue(stream, unknown_370);
    readValue(stream, unknown_374);
    readValue(stream, unknown_378);
    readValue(stream, unknown_37c);
    readValue(stream, unknown_380);
    readValue(stream, unknown_384);
    readValue(stream, unknown_388);
    readValue(stream, unknown_38c);
    readValue(stream, unknown_390);
    readValue(stream, unknown_394);
    readValue(stream, unknown_398);
    readValue(stream, unknown_39c);
    readValue(stream, unknown_3a0);
    readValue(stream, unknown_3a4);
    readValue(stream, unknown_3a8);
    readValue(stream, unknown_3ac);
    readValue(stream, unknown_3b0);
}

}
