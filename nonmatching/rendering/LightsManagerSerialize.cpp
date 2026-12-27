// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Does not match yet: 572 of 572 bytes, 7 of 143 words without relocations differ, first at +0x20. Two stack slots are
// swapped: retail keeps the offset of the stack guard at sp+16 and the address of the empty string at sp+20.
// The string helpers assignText, _M_replace_safe and _M_mutate are marked as used because GCC must expand them only
// after it has estimated the branch probabilities, as it does for the library's own functions.
//
// The slots follow the reference frequency of the two values (-fdump-rtl-ira): 270 for the guard, 273 for the empty
// string. 94 of the 273 come from the comparison in _M_dispose, whose block has frequency 942; retail's must be below
// 910. A check of the length and get_allocator() change nothing, and _S_create marked as used stays a call.
// clear() in place of the empty text gives 552 bytes.
// Round 9, by dump. The guard has three uses in the entry and exit blocks (3 * 90). The empty string has two there and
// one in _M_dispose, 0.1035 times the frequency of the loop. That factor is the chance of _M_replace_safe (0.207, the
// call and early return predictions of assignText) times one half, the chance that _M_mutate makes a new text.
// The half would be 0.29 if _S_create were still a call when GCC estimates the probabilities, but GCC expands it before.
// A second caller of _S_create (_M_clone) and the four helpers defined outside the class, as in the library, with
// every choice of "used" (15 variants) do not change that. Six attempts; the limit is reached.
//
// LightsManager::serialize writes every light zone as a line of text.

extern "C" int memcmp(const void *left, const void *right, unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void *CustomAlloc(unsigned int size);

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
    static void *allocate(unsigned int size) { return CustomAlloc(size); }
    static void deallocate(void *pointer) { CustomFree(pointer, 0); }
};

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));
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
        T *_M_grab(const Allocator &first, const Allocator &second);
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&referenceCount, -1) <= 0)
                    _M_destroy(allocator);
        }
        T *data() { return reinterpret_cast<T *>(this + 1); }
        bool _M_is_shared() const { return referenceCount > 0; }
        static _Rep *_S_create(unsigned int capacity, unsigned int oldCapacity)
        {
            if (capacity > 0x3ffffffcu)
                __throw_length_error("basic_string::_S_create");
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            unsigned int size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            const unsigned int adjusted = size + 16;
            if (adjusted > 4096 && capacity > oldCapacity) {
                capacity += (4096 - adjusted % 4096) / sizeof(T);
                if (capacity > 0x3ffffffcu)
                    capacity = 0x3ffffffcu;
                size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            }
            _Rep *const rep = static_cast<_Rep *>(Allocator::allocate(size));
            rep->capacity = capacity;
            rep->referenceCount = 0;
            return rep;
        }
        void _M_set_length_and_sharable(unsigned int size)
        {
            referenceCount = 0;
            length = size;
            data()[size] = T();
        }
    };

    basic_string() : pointer(_Rep::_S_empty_rep().data()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const T *text) { return assignText(text, __builtin_strlen(text)); }
    basic_string &assign(const basic_string &other);
    

    static void _M_copy(T *d, const T *s, unsigned int n) { if (n == 1) *d = *s; else __builtin_memcpy(d, s, n); }
    static void _M_move(T *d, const T *s, unsigned int n) { if (n == 1) *d = *s; else __builtin_memmove(d, s, n); }
    __attribute__((used)) void _M_mutate(unsigned int position, unsigned int removed, unsigned int added)
    {
        const unsigned int oldSize = this->size();
        const unsigned int newSize = oldSize + added - removed;
        const unsigned int moved = oldSize - position - removed;
        if (newSize > rep()->capacity || rep()->_M_is_shared()) {
            const Allocator allocator = Allocator();
            _Rep *const copy = _Rep::_S_create(newSize, rep()->capacity);
            if (position)
                _M_copy(copy->data(), pointer, position);
            if (moved)
                _M_copy(copy->data() + position + added, pointer + position + removed, moved);
            rep()->_M_dispose(allocator);
            pointer = copy->data();
        } else if (moved && removed != added)
            _M_move(pointer + position + added, pointer + position + removed, moved);
        rep()->_M_set_length_and_sharable(newSize);
    }
    __attribute__((used)) basic_string &_M_replace_safe(unsigned int position, unsigned int n1, const T *s, unsigned int n)
    {
        _M_mutate(position, n1, n);
        if (n)
            _M_copy(pointer + position, s, n);
        return *this;
    }
    bool _M_disjunct(const T *s) const { return s < data() || data() + this->size() < s; }
    __attribute__((used)) basic_string &assignText(const T *s, unsigned int n)
    {
        if (_M_disjunct(s) || rep()->_M_is_shared())
            return _M_replace_safe(0, this->size(), s, n);
        const unsigned int position = s - pointer;
        if (position >= n)
            __builtin_memcpy(pointer, s, n);
        else if (position)
            _M_move(pointer, s, n);
        rep()->_M_set_length_and_sharable(n);
        return *this;
    }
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
basic_string<T, Traits, Allocator> &basic_string<T, Traits, Allocator>::assign(const basic_string &other)
{
    if (rep() != other.rep()) {
        const Allocator allocator = Allocator();
        T *copy = other.rep()->_M_grab(allocator, Allocator());
        rep()->_M_dispose(allocator);
        pointer = copy;
    }
    return *this;
}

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
    __attribute__((used)) unsigned int size() const { return this->last - this->first; }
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

class FileStream {
public:
    FileStream(const char *path, int mode);
    virtual ~FileStream();
    int Write(const void *data, int size);

private:
    char unknown_004[1400];
};

// Partial: only the size and the vector are known.
struct Light {
    unsigned char unknown_00[16];
    std::vector<int> unknown_10;
    unsigned char unknown_1c[188];
};

class LightZoneInfo {
public:
    bool serialize(GameString &text);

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

    void serialize();
    void deserialize();
    void deleteLightZone(int index);
    void renameLightZone(int index, std::string name);
    LightZoneInfo *getLightZone(GameString name);

    static LightsManager *s_manager;

private:
    std::vector<LightZoneInfo> zones;
    bool unknown_0c;
    float unknown_10;
};

void LightsManager::serialize()
{
    FileStream file("LightZones.lzl", 50);
    GameString text;
    for (int i = 0; static_cast<unsigned int>(i) < zones.size(); ++i) {
        text = "";
        if (zones[i].serialize(text)) {
            file.Write(text.data(), text.size());
            file.Write("\n", 1);
        }
    }
}
