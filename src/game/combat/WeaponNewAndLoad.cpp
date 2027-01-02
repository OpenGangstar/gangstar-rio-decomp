// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The function that creates a weapon from a level file. The other functions are in Weapon.cpp. The strings and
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

        Char *clone();
        Char *grab()
        {
            if (references < 0)
                return clone();
            if (__builtin_expect(this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage), false))
                exchangeAndAdd(&references, 1);
            return reinterpret_cast<Char *>(this + 1);
        }

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { rep()->dispose(); }
    basic_string &operator=(const basic_string &other)
    {
        if (rep() != other.rep()) {
            Char *const copy = other.rep()->grab();
            rep()->dispose();
            data = copy;
        }
        return *this;
    }
    const Char *c_str() const { return data; }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
// The assignment is expanded elsewhere in the retail unit. Its use of dispose decides the operand order of the comparison
// with the empty string in the destructor.
template GameString &GameString::operator=(const GameString &other);

class DataStream;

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

struct Weapon : public GameObjectBasic {
    void Read(DataStream &stream);

    // The out-of-line copy keeps the operand order of the comparisons in the base destructor apart from those here.
    // Stand-in for callers elsewhere in the retail file: without used Weapon::NewAndLoad does not match.
    __attribute__((used)) ~Weapon() {}
    unsigned char unknown100[48];
    GameString unknown148;
    unsigned char unknown152[36];
    GameString npcReloadSound; // Name inferred.
    GameString npcShootSound; // Name inferred.
    GameString npcStopSound; // Name inferred.
    unsigned char unknown200[20];
    GameString reloadSound; // Name inferred.
    unsigned char unknown224[4];
    GameString shootSound; // Name inferred.
    unsigned char unknown232[8];
    GameString stopSound; // Name inferred.
    unsigned char unknown244[24];
};
}

class Weapon {
public:
    static Weapon *NewAndLoad(DataStream &stream, bool unknown);
    static Weapon *NewAndLoad(const Structs::Weapon &data, bool unknown);
};

Weapon *Weapon::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Weapon data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}
