// FLAGS: -O2 -fno-strict-aliasing -fsigned-char
// Reader of the door and seat records, in which retail inlined the release of the strings.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#include "StructsRecords.h"

// Retail emits this inline function, so it is marked used.
#define USED __attribute__((used))

// The local copy of vector<int>::resize() at 0x62f3a4 has the zero value folded in. It has no
// symbol; the name is inferred.
void resizeSeats(std::vector<int> &values, size_t count);

namespace Structs {

struct DoorsAndSeats {
    void Read(DataStream &stream);

    std::vector<String> unknown_00;
    String unknown_0c;
    std::vector<String> unknown_10;
    String unknown_1c;
    std::vector<std::vector<int> > unknown_20;
    String unknown_2c;
    std::vector<std::vector<int> > unknown_30;
    std::vector<String> unknown_3c;
};

USED inline void DoorsAndSeats::Read(DataStream &stream)
{
    unknown_00.resize(stream.ReadInt());
    for (int i = 0; i < unknown_00.size(); ++i)
        stream.ReadString(unknown_00[i]);
    stream.ReadString(unknown_0c);
    unknown_10.resize(stream.ReadInt());
    for (int i = 0; i < unknown_10.size(); ++i)
        stream.ReadString(unknown_10[i]);
    stream.ReadString(unknown_1c);
    unknown_20.resize(stream.ReadInt());
    for (int i = 0; i < unknown_20.size(); ++i) {
        resizeSeats(unknown_20[i], stream.ReadInt());
        for (int j = 0; j < unknown_20[i].size(); ++j)
            unknown_20[i][j] = stream.ReadInt();
    }
    stream.ReadString(unknown_2c);
    unknown_30.resize(stream.ReadInt());
    for (int i = 0; i < unknown_30.size(); ++i) {
        resizeSeats(unknown_30[i], stream.ReadInt());
        for (int j = 0; j < unknown_30[i].size(); ++j)
            unknown_30[i][j] = stream.ReadInt();
    }
    unknown_3c.resize(stream.ReadInt());
    for (int i = 0; i < unknown_3c.size(); ++i)
        stream.ReadString(unknown_3c[i]);
}

}
