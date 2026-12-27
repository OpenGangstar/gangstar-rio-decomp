// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The copy constructor of a light zone, which retail generates in the file
// that keeps the zones in an array. The parts of the standard library that it
// uses follow libstdc++.

void operator delete(void *memory) throw();
void *operator new(unsigned int size);
inline void *operator new(unsigned int, void *place) throw() { return place; }

int exchangeAndAdd(int *value, int change); // both unnamed in retail
void atomicAdd(int *value, int change);
void CustomFree(void *memory, int type);

namespace std {

void __throw_bad_alloc() __attribute__((noreturn));

template<class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}

    unsigned int max_size() const { return static_cast<unsigned int>(-1) / sizeof(T); }
    T *allocate(unsigned int count)
    {
        if (__builtin_expect(count > max_size(), false))
            __throw_bad_alloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
};

template<class T> struct char_traits;

template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[4];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *data() { return reinterpret_cast<C *>(this + 1); }

        C *_M_grab(const Allocator &first, const Allocator &) { return references < 0 ? _M_clone(first) : _M_refcopy(); }
        C *_M_clone(const Allocator &allocator, unsigned int extra = 0);
        C *_M_refcopy()
        {
            if (__builtin_expect(this != &empty(), false))
                atomicAdd(&references, 1);
            return data();
        }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string(const basic_string &other) : text(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(text) - 1; }

    C *text;
};

template<class T> inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template<class T> inline T *__uninitialized_copy_a(const T *first, const T *last, T *result)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        ::new (static_cast<void *>(current)) T(*first);
    return current;
}

template<class T, class Allocator> struct _Vector_base {
    struct _Vector_impl : public Allocator {
        _Vector_impl() : Allocator(), first(0), last(0), limit(0) {}

        T *first;
        T *last;
        T *limit;
    };

    _Vector_base(unsigned int count)
    {
        impl.first = _M_allocate(count);
        impl.last = impl.first;
        impl.limit = impl.first + count;
    }
    ~_Vector_base()
    {
        if (impl.first)
            ::operator delete(impl.first);
    }
    T *_M_allocate(unsigned int count) { return count != 0 ? impl.allocate(count) : 0; }

    _Vector_impl impl;
};

template<class T, class Allocator = allocator<T> > class vector : private _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::impl;

public:
    vector(const vector &other) : Base(other.size())
    {
        impl.last = __uninitialized_copy_a<T>(other.impl.first, other.impl.last, impl.first);
    }
    ~vector() { _Destroy(impl.first, impl.last); }

    unsigned int size() const { return impl.last - impl.first; }
};

}

template<class T> class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// The views below keep only what a copy shows: the type and place of members.
struct Vector3 {
    Vector3(const Vector3 &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    float X;
    float Y;
    float Z;
};

struct LightValues {
    bool enabled; // name inferred
    int first;
    int second;
    int third;
    Vector3 position;
};

struct CubeMapValues {
    int unknown_00[5];
};

struct SkyBoxColors {
    int unknown_00[14];
};

struct ZoneColor {
    int unknown_00[4];
};

struct ZoneEffects {
    int unknown_00[7];
};

struct TimedValues {
    int hour; // both names inferred
    long long time;
    std::vector<LightValues> lights;
    bool unknown_1c;
    int unknown_20;
    ZoneColor unknown_24;
    float unknown_34;
    float unknown_38;
    float unknown_3c;
    float unknown_40;
    float unknown_44;
    float unknown_48;
    float unknown_4c;
    float unknown_50;
    float unknown_54;
    float unknown_58;
    float unknown_5c;
    float unknown_60;
    float unknown_64;
    float unknown_68;
    SkyBoxColors skyBox;
    CubeMapValues cubeMap;
    ZoneEffects unknown_b8;
};

class LightZoneInfo {
public:
    ~LightZoneInfo();
    // Not matching: 1,128 bytes against 1,116: retail loads the zero of each inner array
    // inside the loop and needs two stack words less.
    __attribute__((used)) LightZoneInfo(const LightZoneInfo &other)
        : unknown_00(other.unknown_00), name(other.name), unknown_08(other.unknown_08), lightNames(other.lightNames),
          times(other.times), unknown_24(other.unknown_24) {}

private:
    int unknown_00;
    GameString name;
    bool unknown_08;
    std::vector<GameString> lightNames;
    std::vector<TimedValues> times;
    bool unknown_24;
};
