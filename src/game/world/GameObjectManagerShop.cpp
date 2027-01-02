// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Creates a shop from its record in a level file.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#include "GameObjectManager.h"

namespace Structs {

inline GameObjectBasic::GameObjectBasic() {}
inline GameObjectBasic::~GameObjectBasic() {}

inline void GameObjectBasic::Read(DataStream &stream)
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

inline void Checkpoint::Read(DataStream &stream)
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

// Layout proven by NewAndLoad<Shop>: a checkpoint without further members.
struct CheckpointShop : Checkpoint {};

}

class Shop {
public:
    static LevelObject *NewAndLoad(const Structs::CheckpointShop &data, bool unknown);
};

template <class T>
LevelObject *GameObjectManager::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::CheckpointShop data;
    data.Read(stream);
    return T::NewAndLoad(data, unknown);
}

// Retail has this instance as a separate function.
template LevelObject *GameObjectManager::NewAndLoad<Shop>(DataStream &stream, bool unknown);

// This library function is part of the retail unit. With it GCC takes the shrinking path of the
// resize() above as the likely one, as in retail.
template void std::vector<int>::resize(size_t count, int value);
