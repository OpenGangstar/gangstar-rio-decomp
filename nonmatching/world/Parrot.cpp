// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Load: 524 bytes, retail 516. Retail starts the second element move at the insert position, while this source
// derives it from the end of the first move; the other registers follow from that.
// -fno-tree-vrp -fno-tree-copyrename comes closest to the first move, but the function is then 528 bytes.
// Retail calls vector::size without an argument, so its compiler specialised that function for this vector.
// Parrot::Load stands alone because it needs the whole vector type, which GameObject.h only declares.
#include <stddef.h>

extern "C" void *memmove(void *destination, const void *source, size_t size);

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int, void *place) throw() { return place; }

template<class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer) { CustomFree(pointer, 0); }
    void construct(T *pointer, const T &value) { new (pointer) T(value); }
};

// The parts of the GCC 4.4 vector used here.
namespace std {

void throwLengthError(const char *message) __attribute__((noreturn)); // unnamed in retail

template<class T> class Iterator {
public:
    explicit Iterator(T *const &current) : current(current) {}
    T *const &base() const { return current; }
    T &operator*() const { return *current; }
    Iterator &operator++()
    {
        ++current;
        return *this;
    }
    bool operator!=(const Iterator &other) const { return current != other.current; }

private:
    T *current;
};

template <class T>
inline int operator-(const Iterator<T> &left, const Iterator<T> &right) { return left.base() - right.base(); }

inline const unsigned int &maximum(const unsigned int &a, const unsigned int &b) { return a < b ? b : a; }

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}
        void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
        void destroy(T *place) { place->~T(); }

        T *start;
        T *finish;
        T *endOfStorage;
    } impl;

    ~_Vector_base() { release(impl.start, impl.endOfStorage - impl.start); }
    void release(T *memory, size_t count)
    {
        if (memory)
            impl.deallocate(memory, count);
    }
    void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            impl.destroy(&*first);
    }
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    static T *copy(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            construct(result, *first);
        return result;
    }
    static T *allocate(size_t count)
    {
        return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
    }
    // The end of _M_insert_aux: moves the elements to new storage.
    void insertGrown(T *const &position, const T &value, size_t length, size_t before)
    {
        T *newStart = allocate(length);
        construct(newStart + before, value);
        T *newFinish = copy(impl.start, position, newStart);
        ++newFinish;
        newFinish = copy(position, impl.finish, newFinish);
        destroy(impl.start, impl.finish);
        release(impl.start, impl.endOfStorage - impl.start);
        impl.start = newStart;
        impl.finish = newFinish;
        impl.endOfStorage = newStart + length;
    }
};

template <class T, class Allocator>
class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::destroy;
    using Base::impl;

public:
    ~vector() { destroy(impl.start, impl.finish); }
    void push_back(const T &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(Iterator<T>(impl.finish), value);
        }
    }

private:
    // Not named in retail, where the compiler folded the only vector of this type into the function.
    static unsigned int size() __attribute__((pure));
    unsigned int max_size() const { return 0x3fffffff; }
    unsigned int _M_check_len(unsigned int count, const char *message) const
    {
        if (max_size() - size() < count)
            throwLengthError(message);
        const unsigned int length = size() + maximum(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }
    void _M_insert_aux(Iterator<T> position, const T &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            const T copied = value;
            memmove(position.base() + 1, position.base(), (impl.finish - 2 - position.base()) * sizeof(T));
            *position = copied;
            return;
        }
        const unsigned int length = _M_check_len(1, "vector::_M_insert_aux");
        const unsigned int before = position - Iterator<T>(impl.start);
        this->insertGrown(position.base(), value, length, before);
    }
};

struct _Bit_iterator {
    int operator-(const _Bit_iterator &other) const { return (word - other.word) * 32 + offset - other.offset; }

    unsigned long *word;
    unsigned int offset;
};

struct _Bit_reference {
    _Bit_reference(unsigned long *word, unsigned long mask) : word(word), mask(mask) {}
    operator bool() const { return (*word & mask) != 0; }

    unsigned long *word;
    unsigned long mask;
};

template <class Allocator> class vector<bool, Allocator> {
public:
    unsigned int size() const { return finish - start; }
    _Bit_reference operator[](unsigned int index) const
    {
        return _Bit_reference(start.word + index / 32, 1ul << index % 32);
    }

private:
    _Bit_iterator start;
    _Bit_iterator finish;
    unsigned long *end_of_storage;
};

}

class Parrot;

class SaveGame {
public:
    static std::vector<bool, GameAllocator<bool> > s_parrotCollectibleSwitch;
};

namespace glitch {
namespace collada {
class CColladaFactory;
}
}

namespace Structs {
struct GameObject {
    unsigned char unknown_00[32];
    int unknown_20; // Radius of a parrot.
};
}

class GameObject {
public:
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);

    static int s_numParrotCollectible;
    static std::vector<Parrot *, GameAllocator<Parrot *> > s_parrotCollectibles;

protected:
    unsigned char unknown_04[244];
    int collectibleIndex; // The name is a guess, as is collected.
    bool collected;
    int unknown_100[2];
};

class Parrot : public GameObject {
public:
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);

private:
    int radius;
};

void Parrot::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    GameObject::Load(data, factory);
    radius = data.unknown_20;
    collectibleIndex = s_numParrotCollectible;
    if (static_cast<unsigned int>(collectibleIndex) < SaveGame::s_parrotCollectibleSwitch.size()
        && SaveGame::s_parrotCollectibleSwitch[collectibleIndex])
        collected = true;
    ++s_numParrotCollectible;
    s_parrotCollectibles.push_back(this);
}
