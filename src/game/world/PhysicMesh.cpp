// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int pool);

inline void *operator new(unsigned int, void *place) throw() { return place; }

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace __gnu_cxx {
template <class Pointer>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &position) : position(position) {}

    const __typeof__(*Pointer()) &operator*() const { return *position; }
    __normal_iterator &operator++()
    {
        ++position;
        return *this;
    }
    const Pointer &base() const { return position; }

private:
    Pointer position;
};
template <class Pointer>
inline bool operator!=(const __normal_iterator<Pointer> &left, const __normal_iterator<Pointer> &right)
{
    return left.base() != right.base();
}
}

// The parts of the C++ library that are used here. Names of types are fixed by
// retail symbols.
namespace std {
template <class T, class Allocator>
struct _Vector_base {
    explicit _Vector_base(unsigned int count) : first(0), last(0), capacityEnd(0)
    {
        first = count ? Allocator().allocate(count) : 0;
        last = first;
        capacityEnd = first + count;
    }
    ~_Vector_base()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator>
class vector : private _Vector_base<T, Allocator> {
    using _Vector_base<T, Allocator>::first;
    using _Vector_base<T, Allocator>::last;

public:
    typedef __gnu_cxx::__normal_iterator<const T *> iterator;
    vector(const vector &other) : _Vector_base<T, Allocator>(other.size())
    {
        last = copy(iterator(other.first), iterator(other.last), first);
    }
    ~vector()
    {
        if (!__has_trivial_destructor(T)) {
            for (T *item = first; item != last; ++item)
                item->~T();
        }
    }

    unsigned int size() const { return last - first; }

private:
    static void construct(T *place, const T &value) { new (place) T(value); }

    static T *copy(iterator item, iterator end, T *result)
    {
        for (; item != end; ++item, ++result)
            construct(result, *item);
        return result;
    }
};
}

// Partial views. The fields follow their use in the retail loader.
struct TriangleUID {
    TriangleUID(const TriangleUID &other) : value(other.value) {}

    int value; // the indices of the triangle
};

struct PackedPosition {
    short X, Y, Z;
};

struct Neighbor {
    TriangleUID unknown_00[3];
    PackedPosition unknown_0c;
    unsigned char lanes; // the number of lanes is in the upper two bits
    unsigned char unknown_13;
    int unknown_14;
    int unknown_18;
    unsigned short unknown_1c;
};

class MaterialMesh {
    std::vector<Neighbor, GameAllocator<Neighbor> > neighbors;
    std::vector<unsigned short, GameAllocator<unsigned short> > unknown_0c;
    bool unknown_18;
};

class PhysicMesh {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) PhysicMesh(const PhysicMesh &other)
        : header(other.header), materials(other.materials), positions(other.positions), unknown_20(other.unknown_20)
    {
    }

private:
    struct Header {
        int unknown_00;
        int unknown_04;
    } header;
    std::vector<MaterialMesh, GameAllocator<MaterialMesh> > materials;
    std::vector<PackedPosition, GameAllocator<PackedPosition> > positions;
    int unknown_20;
};
