// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The function that creates a projectile from a level file. The other functions are in Projectile.cpp. The strings and
// the list of GameObjectBasic follow from the code that constructs and destroys them; members named unknown have no
// known meaning.
int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.
void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        void dispose()
        {
            if (__builtin_expect(this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }
    const Char *c_str() const { return data; }

private:
    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class DataStream {
public:
    int ReadInt();
    void ReadString(GameString &text);
};

namespace Structs {
// The storage of a vector, whose elements need no destruction.
class ListStorage {
public:
    ListStorage() : first(0), last(0), capacityEnd(0) {}
    ~ListStorage()
    {
        if (first)
            CustomFree(first, 0);
    }

private:
    void *first;
    void *last;
    void *capacityEnd;
};

struct GameObjectBasic {
    void Read(DataStream &stream);

    int unknown0;
    GameString name; // Name inferred.
    int unknown8;
    ListStorage unknown12;
    unsigned char unknown24[16];
    GameString unknown40;
    int unknown44;
    GameString sceneName; // Name inferred.
    GameString unknown52;
    unsigned char unknown56[44];
};

struct Projectile : public GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        unknown100 = stream.ReadInt();
        explosionSize = stream.ReadInt();
        damage = stream.ReadInt();
        explosionRadius = stream.ReadInt();
        stream.ReadString(explosionSound);
        explosionType = stream.ReadInt();
        fuseTime = stream.ReadInt();
        flags = stream.ReadInt();
        unknown132 = stream.ReadInt();
        unknown136 = stream.ReadInt();
        unknown140 = stream.ReadInt();
    }

    int unknown100;
    int explosionSize;          // +104
    int damage;                 // +108
    int explosionRadius;        // +112
    GameString explosionSound;  // +116
    int explosionType;          // +120
    int fuseTime;               // +124
    unsigned int flags;         // +128
    int unknown132;
    int unknown136;
    int unknown140;
};
}

class LevelObject;

class Projectile {
public:
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::Projectile &data, bool unknown);
};

LevelObject *Projectile::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Projectile data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}
