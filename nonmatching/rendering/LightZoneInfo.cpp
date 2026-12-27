// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=60

extern "C" int memcmp(const void *first, const void *second, unsigned int size);

void CustomFree(void *memory, int type);
void operator delete(void *memory) throw();

int exchangeAndAdd(int *value, int change); // both unnamed in retail
void atomicAdd(int *value, int change);

namespace std {

template<class T> class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template<class T> struct char_traits;

template<class T> inline const T &min(const T &first, const T &second)
{
    return second < first ? second : first;
}

// The parts of the reference-counted libstdc++ string that this file uses.
template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[4];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *data() { return reinterpret_cast<C *>(this + 1); }

        C *_M_grab(const Allocator &first, const Allocator &);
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
    basic_string() : text(_Rep::empty().data()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    basic_string(const basic_string &other) : text(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const C *text);
    basic_string &operator=(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator;
            C *copy = other.rep()->_M_grab(allocator, Allocator());
            rep()->_M_dispose(allocator);
            text = copy;
        }
        return *this;
    }

    unsigned int size() const { return rep()->length; }
    bool empty() const { return size() == 0; }
    const C *c_str() const { return text; }

    int compare(const basic_string &other) const
    {
        const unsigned int length = size();
        const unsigned int otherLength = other.size();
        int result = memcmp(text, other.text, min(length, otherLength));
        if (!result)
            result = length - otherLength;
        return result;
    }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(text) - 1; }

    C *text;
};

template<class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &first,
                       const basic_string<C, Traits, Allocator> &second)
{
    return first.compare(second) == 0;
}

typedef basic_string<char, char_traits<char>, allocator<char> > string;

}

namespace __gnu_cxx {

template<class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : pointer(pointer) {}
    __normal_iterator operator+(int offset) const { return __normal_iterator(pointer + offset); }
    const Pointer &base() const { return pointer; }

private:
    Pointer pointer;
};

}

namespace std {

template<class T> inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template<class T, class Allocator> struct _Vector_base {
    _Vector_base() : first(0), last(0), limit(0) {}
    ~_Vector_base()
    {
        if (first)
            ::operator delete(first);
    }

    T *first;
    T *last;
    T *limit;
};

template<class T, class Allocator = allocator<T> > class vector : private _Vector_base<T, Allocator> {
    using _Vector_base<T, Allocator>::first;
    using _Vector_base<T, Allocator>::last;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() {}
    ~vector() { _Destroy(first, last); }

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }
    void insert(iterator position, unsigned int count, const T &value);

    void resize(unsigned int count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(first + count);
        else
            insert(end(), count - size(), value);
    }

private:
    void _M_erase_at_end(T *position)
    {
        _Destroy(position, last);
        last = position;
    }
};

}

template<class T> class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

}

namespace glitch {

namespace core {

template<class T> class vector3d;

template<class T> void heapsort(T *elements, int count);

}

namespace video {

class SColor;

}

}

struct LightValues {
    unsigned char unknown_00[8];
};

// Settings of the zone for one time of the day; most members are not known.
class TimedValues {
public:
    TimedValues();

    int time;
    unsigned char unknown_04[12];
    std::vector<LightValues> lights;
    unsigned char unknown_1c[188];
};

class LightZoneInfo {
public:
    LightZoneInfo();
    // Not matching: same size; 7 of 62 words differ: the end of the name list and the
    // address of the empty string swap r6 and r7.
    __attribute__((used)) ~LightZoneInfo() {}

    void renameLight(int index, std::string name);
    void deleteLight(int index);
    int removeTime(int index);
    int getIdFromName(GameString name);
    void getLightValues(GameString name, long long time, glitch::video::SColor &first, glitch::video::SColor &second,
                        glitch::video::SColor &third, glitch::core::vector3d<float> &position, int flags);
    void getLightValues(int id, long long time, glitch::video::SColor &first, glitch::video::SColor &second,
                        glitch::video::SColor &third, glitch::core::vector3d<float> &position, int flags);

private:
    int unknown_00;
    GameString name;
    bool unknown_08;
    std::vector<GameString> lightNames;
    std::vector<TimedValues> times;
};

// Not matching: same size; 3 of 84 words differ: the stack places of three empty allocator objects.
void LightZoneInfo::renameLight(int index, std::string name)
{
    GameString newName(name.c_str());
    if (newName.empty()) {
        glf::Console::Println("Light Name is empty, make sure to press \"enter\" on the name field before pressing the "
                              "rename button\n");
        return;
    }
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == newName) {
            glf::Console::Println("Light Name is a duplicate, Light not renamed!\n");
            return;
        }
    }
    lightNames[index] = newName;
}
