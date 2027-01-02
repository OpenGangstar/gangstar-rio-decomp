// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it LightsManager::getFirstValidIds() has 340 bytes in place of 336.
//
// LightsManager::getFirstValidIds needs -fno-early-inlining for the retail block order.

extern "C" int memcmp(const void *left, const void *right, unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

void CustomFree(void *pointer, int pool);

template <class T> class GameAllocator {
public:
    static void deallocate(void *pointer) { CustomFree(pointer, 0); }
};

namespace std {
template <class T> struct char_traits;

template <class T> class allocator {
public:
    static void deallocate(void *pointer) { operator delete(pointer); }
};

template <class T> inline const T &min(const T &left, const T &right)
{
    if (right < left)
        return right;
    return left;
}

// The reference-counted string of libstdc++, reduced to what this file needs.
template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int referenceCount;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        void _M_destroy(const Allocator &) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&referenceCount, -1) <= 0)
                    _M_destroy(allocator);
        }
        T *data() { return reinterpret_cast<T *>(this + 1); }
    };

    basic_string() : pointer(_Rep::_S_empty_rep().data()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const T *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &assign(const basic_string &other);
    basic_string &assign(const T *text, unsigned int length);
    const T *data() const { return pointer; }
    const T *c_str() const { return pointer; }
    unsigned int size() const { return rep()->length; }
    bool empty() const { return size() == 0; }
    int compare(const T *text) const
    {
        const unsigned int size = this->size();
        const unsigned int otherSize = __builtin_strlen(text);
        const unsigned int length = min(size, otherSize);
        int result = __builtin_memcmp(pointer, text, length);
        if (!result)
            result = size - otherSize;
        return result;
    }
    int compare(const basic_string &other) const
    {
        const unsigned int size = this->size();
        const unsigned int otherSize = other.size();
        const unsigned int length = min(size, otherSize);
        int result = __builtin_memcmp(pointer, other.pointer, length);
        if (!result)
            result = size - otherSize;
        return result;
    }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(pointer) - 1; }

    T *pointer;
};

template <class T, class Traits, class Allocator>
inline void basic_string<T, Traits, Allocator>::_Rep::_M_destroy(const Allocator &) throw()
{
    Allocator::deallocate(this);
}

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const basic_string<T, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) == 0;
}

template <class T, class Traits, class Allocator>
inline bool operator!=(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) != 0;
}

typedef basic_string<char, char_traits<char>, allocator<char> > string;
template <> int string::compare(const char *text) const;
template <> void string::_Rep::_M_destroy(const allocator<char> &) throw();

template <class T> inline void destroy(T *element, T *end)
{
    for (; element != end; ++element)
        element->~T();
}

template <class T, class Allocator> class vector_base {
public:
    vector_base() : first(0), last(0), capacityEnd(0) {}
    ~vector_base() { release(first, capacityEnd - first); }

protected:
    void release(T *storage, unsigned int)
    {
        if (storage)
            Allocator::deallocate(storage);
    }

    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator = allocator<T> > class vector : protected vector_base<T, Allocator> {
public:
    ~vector() { destroy(this->first, this->last); }
    unsigned int size() const { return this->last - this->first; }
    bool empty() const { return this->first == this->last; }
    T &operator[](unsigned int index) { return this->first[index]; }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

// Partial: only the size and the vector are known.
struct Light {
    unsigned char unknown_00[16];
    std::vector<int> unknown_10;
    unsigned char unknown_1c[188];
};

struct LightZone {
    int unknown_00;
    GameString name;
    int unknown_08;
    std::vector<GameString> groups;  // name inferred
    std::vector<Light> lights;
    bool deleted;
};

class LightsManager {
public:
    static LightsManager *GetInstance();
    LightsManager();
    ~LightsManager();

    void deserialize();
    void deleteLightZone(int index);
    void renameLightZone(int index, std::string name);
    LightZone *getLightZone(GameString name);
    void getFirstValidIds(int &zone, int &light, int &group);

    static LightsManager *s_manager;

private:
    std::vector<LightZone> zones;
    bool unknown_0c;
    float unknown_10;
};

// Finds the first zone that is not deleted when zone is -1, then the first
// light and the first remaining group of that zone. Parameter names inferred.
void LightsManager::getFirstValidIds(int &zone, int &light, int &group)
{
    group = -1;
    light = -1;
    if (zone == -1) {
        for (int i = 0; static_cast<unsigned int>(i) < zones.size(); ++i) {
            if (!zones[i].deleted) {
                zone = i;
                break;
            }
        }
    }
    if (zone == -1)
        return;
    LightZone &found = zones[zone];
    if (found.lights.size() != 0)
        light = 0;
    for (int i = 0; static_cast<unsigned int>(i) < found.groups.size(); ++i) {
        if (found.groups[i] != "DELETED") {
            group = i;
            break;
        }
    }
}
