// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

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
template <> void string::_Rep::_M_dispose(const allocator<char> &);
template <> void string::_Rep::_M_destroy(const allocator<char> &) throw();
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

struct DeviceInfo {
    std::string model;
    std::string unknown_04;
    std::string unknown_08;
    std::string languages;
    std::string firmware;
};

const char *AndroidGetDeviceModel();
const char *AndroidGetDeviceFW();
GameString GetPreferredLanguages();

DeviceInfo RetrieveDeviceInfo()
{
    DeviceInfo info;
    std::string model(AndroidGetDeviceModel());
    GameString languages = GetPreferredLanguages();
    std::string firmware(AndroidGetDeviceFW());
    info.model = model;
    info.unknown_04 = "";
    info.unknown_08 = "";
    info.languages = languages.c_str();
    info.firmware = firmware;
    return info;
}
