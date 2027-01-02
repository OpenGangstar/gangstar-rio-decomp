// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=18
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// Structs::ParentMarker::Read() has 316 bytes in place of 280.
// Reader of the parent marker records.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
#include "StructsRecords.h"

// Retail emits this inline function, so it is marked used.
#define USED __attribute__((used))

namespace Structs {

USED inline void ParentMarker::Read(DataStream &stream)
{
    GameObjectBasic::Read(stream);
    unknown_64.resize(stream.ReadInt());
    for (int i = 0; i < unknown_64.size(); ++i)
        stream.ReadString(unknown_64[i]);
}

}

// Not in retail under this name. A second caller of _M_dispose() stands for the other functions of
// the retail unit: with only one caller GCC would inline _M_dispose() into every destructor.
__attribute__((used)) static void setText(String &text, const String &value)
{
    text = value;
}
