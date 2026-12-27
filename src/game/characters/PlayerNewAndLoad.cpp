// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reads the record of the player from a level file. Separate from Player.cpp because the
// record needs its complete base here.

#include "../world/LevelObject.h"

class DataStream {
public:
    int ReadInt();
};

namespace Structs {
struct Player : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown_64 = stream.ReadInt();
        animationSet = stream.ReadInt();
        unknown_6c = stream.ReadInt();
        behavior = stream.ReadInt();
        unknown_74 = stream.ReadInt();
        unknown_78 = stream.ReadInt();
        nameStringId = stream.ReadInt();
        unknown_80 = stream.ReadInt();
        unknown_84 = stream.ReadInt();
        unknown_88 = stream.ReadInt();
        unknown_8c = stream.ReadInt();
        unknown_90 = stream.ReadInt();
        unknown_94 = stream.ReadInt();
    }

    int unknown_64;
    int animationSet;
    int unknown_6c;
    int behavior;
    int unknown_74;
    int unknown_78;
    int nameStringId;
    int unknown_80;
    int unknown_84;
    int unknown_88;
    int unknown_8c;
    int unknown_90;
    int unknown_94;
};
}

// Only the two overloads are needed here; Player.h has the class.
class Player {
public:
    static Player *NewAndLoad(DataStream &stream, bool unknown);
    static Player *NewAndLoad(const Structs::Player &data, bool unknown);
};

Player *Player::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Player data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}
