// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void *CustomAlloc(unsigned int size);

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

template <typename T>
class GameAllocator {
};

// The parts of the libstdc++ vector that this file uses.
namespace std {

template <typename T>
inline T *uninitialized_copy(T *first, T *last, T *result)
{
    for (; first != last; ++first, ++result)
        ::new (static_cast<void *>(result)) T(*first);
    return result;
}

template <typename T>
class vector_base {
protected:
    explicit vector_base(unsigned int count) : first(0), last(0), storage_end(0)
    {
        first = allocate(count);
        last = first;
        storage_end = first + count;
    }

    static T *allocate(unsigned int count) { return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0; }

    T *first;
    T *last;
    T *storage_end;
};

template <typename T, typename Alloc>
class vector : private vector_base<T> {
    typedef vector_base<T> Base;
    using Base::first;
    using Base::last;
    using Base::storage_end;

public:
    vector(const vector &other) : Base(other.last - other.first)
    {
        last = uninitialized_copy(other.first, other.last, first);
    }
};

}

class LevelObject;

// One square of the world grid.
class Cell {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) Cell(const Cell &other) : objects(other.objects) {}

private:
    std::vector<LevelObject *, GameAllocator<LevelObject *> > objects;
};
