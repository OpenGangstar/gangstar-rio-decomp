// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Differs from retail: the first and third words of each element are copied through separate pointers there
// (size 388, retail 396). MaterialMesh::operator= (1044 bytes) is not written.
// Partial layouts; member names are inferred.
#include <stddef.h>

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int unknown);
inline void *operator new(size_t, void *place) throw() { return place; }

namespace std {

template <typename T>
class allocator {
};

template <typename T, typename Alloc>
class _Vector_base : private Alloc {
protected:
    explicit _Vector_base(size_t count) : start(0), finish(0), endOfStorage(0)
    {
        start = count ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
        finish = start;
        endOfStorage = start + count;
    }
    ~_Vector_base()
    {
        if (start)
            CustomFree(start, 0);
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

template <typename T, typename Alloc>
class vector : private _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> Base;

public:
    vector(const vector &other) : Base(other.finish - other.start)
    {
        T *place = this->start;
        for (const T *item = other.start, *last = other.finish; item != last; ++item, ++place)
            new (place) T(*item);
        this->finish = place;
    }
};

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

// A neighbouring triangle or edge; only the member sizes are known.
struct Neighbor {
    struct Position {
        Position(const Position &other) : x(other.x), y(other.y), z(other.z) {}

        int x;
        int y;
        int z;
    };
    struct Indices {
        unsigned short values[3];
    };

    Neighbor(const Neighbor &other)
        : unknown_00(other.unknown_00), unknown_0c(other.unknown_0c), unknown_12(other.unknown_12),
          unknown_13(other.unknown_13), unknown_14(other.unknown_14), unknown_18(other.unknown_18),
          unknown_1c(other.unknown_1c)
    {
    }

    Position unknown_00;
    Indices unknown_0c;
    unsigned char unknown_12;
    unsigned char unknown_13;
    int unknown_14;
    int unknown_18;
    unsigned short unknown_1c;
};

class MaterialMesh {
public:
    MaterialMesh(const MaterialMesh &other);

private:
    std::vector<Neighbor, GameAllocator<Neighbor> > neighbors;
    std::vector<unsigned short, GameAllocator<unsigned short> > indices;
    bool unknown_18;
};

MaterialMesh::MaterialMesh(const MaterialMesh &other)
    : neighbors(other.neighbors), indices(other.indices), unknown_18(other.unknown_18)
{
}
