// FLAGS: -O3 -fno-strict-aliasing
struct Vector3 {
    Vector3(const Vector3 &other) : x(other.x), y(other.y), z(other.z) {}
    float x, y, z;
};

struct SpawnPointInfo {
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) SpawnPointInfo(const SpawnPointInfo &other)
        : unknown_00(other.unknown_00), position(other.position), unknown_10(other.unknown_10),
          unknown_20(other.unknown_20), unknown_24(other.unknown_24), unknown_28(other.unknown_28)
    {
    }

    struct Block {
        int words[4];
    };

    bool unknown_00;
    Vector3 position; // +0x04, inferred from three consecutive floats
    Block unknown_10;
    int unknown_20;
    int unknown_24;
    float unknown_28;
};
