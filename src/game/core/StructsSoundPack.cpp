// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reader of the vehicle sound records.

#include "StructsRecords.h"

// Retail emits this inline function, so it is marked used.
#define USED __attribute__((used))

// The local copy of vector<int>::resize() at 0x54e700 has the zero value folded in. It has no
// symbol; the name is the one other files use for that address.
template <class T>
struct Vector {
    void resize(unsigned int count);
};

static inline void resizeSounds(std::vector<int> &values, unsigned int count)
{
    reinterpret_cast<Vector<int> &>(values).resize(count);
}

namespace std {

// Retail calls the shared copy.
template <>
void vector<String>::resize(size_t count, String value);

}

namespace Structs {

struct VehicleSoundPack {
    void Read(DataStream &stream);

    float unknown_00;
    String unknown_04;
    int unknown_08;
    bool unknown_0c;
    float unknown_10;
    bool unknown_14;
    bool unknown_15;
    bool unknown_16;
    bool unknown_17;
    bool unknown_18;
    bool unknown_19;
    bool unknown_1a;
    bool unknown_1b;
    bool unknown_1c;
    int unknown_20;
    int unknown_24;
    int unknown_28;
    int unknown_2c;
    int unknown_30;
    int unknown_34;
    std::vector<String> unknown_38;
    std::vector<int> unknown_44;
    std::vector<int> unknown_50;
    std::vector<int> unknown_5c;
    float unknown_68;
    std::vector<String> unknown_6c;
    std::vector<int> unknown_78;
    std::vector<int> unknown_84;
    std::vector<int> unknown_90;
    float unknown_9c;
    int unknown_a0;
    int unknown_a4;
    int unknown_a8;
    int unknown_ac;
    int unknown_b0;
    float unknown_b4;
    int unknown_b8;
    String unknown_bc;
    float unknown_c0;
    String unknown_c4;
    int unknown_c8;
    int unknown_cc;
    std::vector<int> unknown_d0;
    std::vector<String> unknown_dc;
    float unknown_e8;
    String unknown_ec;
    float unknown_f0;
    int unknown_f4;
    int unknown_f8;
    int unknown_fc;
    String unknown_100;
    float unknown_104;
    float unknown_108;
    int unknown_10c;
    int unknown_110;
    int unknown_114;
};

USED inline void VehicleSoundPack::Read(DataStream &stream)
{
    unknown_00 = stream.ReadFloat();
    stream.ReadString(unknown_04);
    unknown_08 = stream.ReadInt();
    unknown_0c = stream.ReadBoolean();
    unknown_10 = stream.ReadFloat();
    unknown_14 = stream.ReadBoolean();
    unknown_15 = stream.ReadBoolean();
    unknown_16 = stream.ReadBoolean();
    unknown_17 = stream.ReadBoolean();
    unknown_18 = stream.ReadBoolean();
    unknown_19 = stream.ReadBoolean();
    unknown_1a = stream.ReadBoolean();
    unknown_1b = stream.ReadBoolean();
    unknown_1c = stream.ReadBoolean();
    unknown_20 = stream.ReadInt();
    unknown_24 = stream.ReadInt();
    unknown_28 = stream.ReadInt();
    unknown_2c = stream.ReadInt();
    unknown_30 = stream.ReadInt();
    unknown_34 = stream.ReadInt();
    unknown_38.resize(stream.ReadInt());
    for (int i = 0; i < unknown_38.size(); ++i)
        stream.ReadString(unknown_38[i]);
    resizeSounds(unknown_44, stream.ReadInt());
    for (int i = 0; i < unknown_44.size(); ++i)
        unknown_44[i] = stream.ReadInt();
    resizeSounds(unknown_50, stream.ReadInt());
    for (int i = 0; i < unknown_50.size(); ++i)
        unknown_50[i] = stream.ReadInt();
    resizeSounds(unknown_5c, stream.ReadInt());
    for (int i = 0; i < unknown_5c.size(); ++i)
        unknown_5c[i] = stream.ReadInt();
    unknown_68 = stream.ReadFloat();
    unknown_6c.resize(stream.ReadInt());
    for (int i = 0; i < unknown_6c.size(); ++i)
        stream.ReadString(unknown_6c[i]);
    resizeSounds(unknown_78, stream.ReadInt());
    for (int i = 0; i < unknown_78.size(); ++i)
        unknown_78[i] = stream.ReadInt();
    resizeSounds(unknown_84, stream.ReadInt());
    for (int i = 0; i < unknown_84.size(); ++i)
        unknown_84[i] = stream.ReadInt();
    resizeSounds(unknown_90, stream.ReadInt());
    for (int i = 0; i < unknown_90.size(); ++i)
        unknown_90[i] = stream.ReadInt();
    unknown_9c = stream.ReadFloat();
    unknown_a0 = stream.ReadInt();
    unknown_a4 = stream.ReadInt();
    unknown_a8 = stream.ReadInt();
    unknown_ac = stream.ReadInt();
    unknown_b0 = stream.ReadInt();
    unknown_b4 = stream.ReadFloat();
    unknown_b8 = stream.ReadInt();
    stream.ReadString(unknown_bc);
    unknown_c0 = stream.ReadFloat();
    stream.ReadString(unknown_c4);
    unknown_c8 = stream.ReadInt();
    unknown_cc = stream.ReadInt();
    resizeSounds(unknown_d0, stream.ReadInt());
    for (int i = 0; i < unknown_d0.size(); ++i)
        unknown_d0[i] = stream.ReadInt();
    unknown_dc.resize(stream.ReadInt());
    for (int i = 0; i < unknown_dc.size(); ++i)
        stream.ReadString(unknown_dc[i]);
    unknown_e8 = stream.ReadFloat();
    stream.ReadString(unknown_ec);
    unknown_f0 = stream.ReadFloat();
    unknown_f4 = stream.ReadInt();
    unknown_f8 = stream.ReadInt();
    unknown_fc = stream.ReadInt();
    stream.ReadString(unknown_100);
    unknown_104 = stream.ReadFloat();
    unknown_108 = stream.ReadFloat();
    unknown_10c = stream.ReadInt();
    unknown_110 = stream.ReadInt();
    unknown_114 = stream.ReadInt();
}

}
