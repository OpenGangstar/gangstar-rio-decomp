// FLAGS: -O3 -fno-strict-aliasing
void CustomFree(void *memory, int type);
void operator delete[](void *memory);

// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template<class T> class GameAllocator {
};

namespace std {

template<class T> struct char_traits;

template<class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        volatile int references;

        static unsigned int _S_empty_rep_storage[4];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(_S_empty_rep_storage); }
        void dispose()
        {
            if (__builtin_expect(this != &empty(), false) && exchangeAndAdd(&references, -1) <= 0)
                CustomFree(this, 0);
        }
    };

    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }

private:
    T *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Structs {

struct FileEntry {
    GameString unknown_00;
    GameString unknown_04;
};

}

template<class T> void SafeDeleteArray(T *&array)
{
    if (array)
        delete[] array;
    array = 0;
}

// Retail has this instance as a separate function.
template void SafeDeleteArray<Structs::FileEntry>(Structs::FileEntry *&array);
