// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Car::NewAndLoad from a stream, apart from Car.cpp because it needs the layout of the description.
// The string follows libstdc++ 4.4.3, as in src/game/combat/WeaponNewAndLoad.cpp; members named unknown have no
// known meaning.
void CustomFree(void *memory, int pool);

// Unnamed in the retail symbol table: returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class C> struct char_traits;

// The parts of the libstdc++ copy-on-write string that are used here. The names
// with a leading underscore are fixed by retail symbols.
template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        C *characters() { return reinterpret_cast<C *>(this + 1); }

        C *clone();
        C *grab()
        {
            if (references < 0)
                return clone();
            if (__builtin_expect(this != &_S_empty_rep(), false))
                exchangeAndAdd(&references, 1);
            return characters();
        }

        void dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    Allocator().deallocate(reinterpret_cast<C *>(this), 0);
            }
        }
    };

public:
    basic_string() : data(_Rep::_S_empty_rep().characters()) {}
    basic_string &operator=(const basic_string &other)
    {
        if (rep() != other.rep()) {
            C *const copy = other.rep()->grab();
            rep()->dispose(Allocator());
            data = copy;
        }
        return *this;
    }
    ~basic_string() { rep()->dispose(Allocator()); }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class T, class Allocator>
class vector {
public:
    vector() : first(0), last(0), capacityEnd(0) {}
    ~vector()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

private:
    T *first;
    T *last;
    T *capacityEnd;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// The assignment is expanded elsewhere in the retail unit. Its use of dispose decides the operand order of the comparison
// with the empty string in the destructor.
template GameString &GameString::operator=(const GameString &other);

class DataStream;

namespace Structs {
// Partial views: only the members with constructors are known.
struct GameObjectBasic {
    GameObjectBasic() {}
    ~GameObjectBasic();

    int unknown_00;
    GameString unknown_04;
    int unknown_08;
    std::vector<int, GameAllocator<int> > unknown_0c;
    int unknown_18[4];
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
};

struct Vehicle : public GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_38[25];
    std::vector<int, GameAllocator<int> > unknown_9c;
    int unknown_a8[11];
    GameString unknown_d4;
    int unknown_d8[11];
    GameString unknown_104;
    int unknown_108[7];
    GameString unknown_124;
    int unknown_128[16];
};
}

class Car {
public:
    static Car *NewAndLoad(DataStream &stream, bool unknown);
    static Car *NewAndLoad(const Structs::Vehicle &data, bool unknown);
};

Car *Car::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::Vehicle data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}
