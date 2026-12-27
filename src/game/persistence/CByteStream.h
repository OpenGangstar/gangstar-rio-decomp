#ifndef GANGSTAR_RIO_CBYTESTREAM_H
#define GANGSTAR_RIO_CBYTESTREAM_H

// The reference-counted string and the vector follow src/game/core/LibraryContainers.h, reduced to
// the members that CByteStream uses and extended with the glitch and standard allocators.

typedef __SIZE_TYPE__ size_t;

extern "C" {
void *memcpy(void *destination, const void *source, size_t size);
wchar_t *wmemcpy(wchar_t *destination, const wchar_t *source, size_t count);
}

void GlitchFree(void *memory);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
void __atomic_add(volatile int *value, int amount);
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    SAllocator() {}
    SAllocator(const SAllocator &) {}
    ~SAllocator() {}
    void release(void *memory, size_t) const { GlitchFree(memory); }
};

template <class T, memory::E_MEMORY_HINT Hint>
inline bool operator==(const SAllocator<T, Hint> &, const SAllocator<T, Hint> &)
{
    return true;
}

template <class T>
struct vector2d {
    T X, Y;
};

template <class T>
struct vector3d {
    T X, Y, Z;
};

template <class T>
struct vector4d {
    T X, Y, Z, W;
};
}
}

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};

template <class C>
struct char_traits;

template <>
struct char_traits<char> {
    static void copy(char *destination, const char *source, size_t count) { memcpy(destination, source, count); }
};

template <>
struct char_traits<wchar_t> {
    static void copy(wchar_t *destination, const wchar_t *source, size_t count)
    {
        wmemcpy(destination, source, count);
    }
};

template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep_base {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;
    };

    struct _Rep : _Rep_base {
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }

        C *_M_refdata() throw() { return reinterpret_cast<C *>(this + 1); }
        bool _M_is_leaked() const { return this->_M_refcount < 0; }
        bool _M_is_shared() const { return this->_M_refcount > 0; }

        void _M_set_length_and_sharable(size_t length)
        {
            this->_M_refcount = 0;
            this->_M_length = length;
            _M_refdata()[length] = C();
        }

        C *_M_refcopy() throw()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                __gnu_cxx::__atomic_add(&this->_M_refcount, 1);
            return _M_refdata();
        }

        C *_M_clone(const Allocator &allocator, size_t extra = 0);

#ifdef BYTE_STREAM_STRING_CALLS
        C *_M_grab(const Allocator &first, const Allocator &second);
        void _M_dispose(const Allocator &allocator);
#else
        __attribute__((used)) C *_M_grab(const Allocator &first, const Allocator &second)
        {
            return (!_M_is_leaked() && first == second) ? _M_refcopy() : _M_clone(first);
        }

        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }

        void _M_destroy(const Allocator &allocator) throw()
        {
            const size_t bytes = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(C);
            Allocator(allocator).release(reinterpret_cast<char *>(this), bytes);
        }
#endif
    };

    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *text, const Allocator &allocator) : Allocator(allocator), _M_p(text) {}
        C *_M_p;
    };

public:
    typedef Allocator allocator_type;
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Allocator()) {}
    explicit basic_string(const Allocator &allocator);
    basic_string(const basic_string &other);
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }

    basic_string &operator=(const basic_string &other) { return this->assign(other); }

    // used: as in retail, GCC expands assign and _M_grab only after branch prediction.
    __attribute__((used)) basic_string &assign(const basic_string &other)
    {
        if (_M_rep() != other._M_rep()) {
            const Allocator allocator = this->get_allocator();
            C *text = other._M_rep()->_M_grab(allocator, other.get_allocator());
            _M_rep()->_M_dispose(allocator);
            _M_data(text);
        }
        return *this;
    }

    basic_string &append(const C *text, size_t count)
    {
        if (count) {
            _M_check_length(size_t(0), count, "basic_string::append");
            const size_t length = count + this->size();
            if (length > this->capacity() || _M_rep()->_M_is_shared()) {
                if (_M_disjunct(text)) {
                    this->reserve(length);
                } else {
                    const size_t offset = text - _M_data();
                    this->reserve(length);
                    text = _M_data() + offset;
                }
            }
            _M_copy(_M_data() + this->size(), text, count);
            _M_rep()->_M_set_length_and_sharable(length);
        }
        return *this;
    }

    void reserve(size_t count);

    const C *c_str() const { return _M_data(); }
    const C &operator[](size_t index) const { return _M_data()[index]; }
    size_t size() const { return _M_rep()->_M_length; }
    size_t length() const { return _M_rep()->_M_length; }
    size_t capacity() const { return _M_rep()->_M_capacity; }
    size_t max_size() const { return ((size_t(-1) - sizeof(_Rep_base)) / sizeof(C) - 1) / 4; }
    bool empty() const { return this->size() == 0; }
    Allocator get_allocator() const { return _M_dataplus; }

private:
    static void _M_copy(C *destination, const C *source, size_t count)
    {
        if (count == 1)
            *destination = *source;
        else
            Traits::copy(destination, source, count);
    }

    void _M_check_length(size_t removed, size_t added, const char *message) const
    {
        if (this->max_size() - (this->size() - removed) < added)
            __throw_length_error(message);
    }

    bool _M_disjunct(const C *text) const { return text < _M_data() || _M_data() + this->size() < text; }

    C *_M_data() const { return _M_dataplus._M_p; }
    C *_M_data(C *text) { return (_M_dataplus._M_p = text); }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    mutable _Alloc_hider _M_dataplus;
};

template <class T>
inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

inline void _Destroy(int *, int *)
{
}

template <class T, class Allocator>
struct _Vector_base {
    struct _Vector_impl : Allocator {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
        _Vector_impl() : Allocator(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    _Vector_base() : _M_impl() {}
    ~_Vector_base()
    {
        if (_M_impl._M_start)
            _M_impl.deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
    }

    _Vector_impl _M_impl;
};

template <class T, class Allocator = allocator<T> >
class vector : protected _Vector_base<T, Allocator> {
public:
    vector() {}
    ~vector() { std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish); }

    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    bool empty() const { return this->_M_impl._M_start == this->_M_impl._M_finish; }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    const T &operator[](size_t index) const { return *(this->_M_impl._M_start + index); }
    T &back() { return *(this->_M_impl._M_finish - 1); }
    void pop_back() { --this->_M_impl._M_finish; }
    void clear() { _M_erase_at_end(this->_M_impl._M_start); }
    void resize(size_t count, T value = T());
    void push_back(const T &value);

private:
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, this->_M_impl._M_finish);
        this->_M_impl._M_finish = position;
    }
};
}

namespace glitch {
namespace core {
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > stringc;
typedef std::basic_string<wchar_t, std::char_traits<wchar_t>, SAllocator<wchar_t, memory::EMH_DEFAULT> > stringw;
stringw stringc2stringw(const stringc &text);
stringc stringw2stringc(const stringw &text);
}
}

// A big-endian byte buffer. Between BeginWrite and EndWrite, or BeginRead and EndRead, strings are
// replaced by indices into a dictionary that is stored at the end of the data.
class CByteStream {
public:
    CByteStream(int capacity);
    CByteStream(const void *data, unsigned int size, bool ownsData);
    ~CByteStream();

    void Allocate(int capacity);
    bool AssureAddSize(int size);
    void AddPading8();

    void WriteBool(bool value);
    void ReadBool(bool &value);
    void Write(bool value);
    void Read(bool &value);
    void WriteChar(char value);
    char ReadChar();
    void Write(char value);
    void Read(char &value);
    void WriteByte(unsigned char value);
    unsigned char ReadByte();
    void Write(unsigned char value);
    void Read(unsigned char &value);
    void WriteShort(short value);
    short ReadShort();
    void Write(short value);
    void Read(short &value);
    void Write(unsigned short value);
    void Read(unsigned short &value);
    void WriteInt(int value);
    int ReadInt();
    void Write(int value);
    void Read(int &value);
    void Write(unsigned int value);
    void Read(unsigned int &value);
    void WriteFloat(float value);
    float ReadFloat();
    void Write(float value);
    void Read(float &value);

    void WriteString(const glitch::core::stringc &text);
    void ReadString(glitch::core::stringc &text);
    void WriteString(const glitch::core::stringw &text);
    void ReadString(glitch::core::stringw &text);
    const glitch::core::stringc &ReadString();
    void WriteStringC(const glitch::core::stringc &text);
    void ReadStringC(glitch::core::stringc &text);
    void WriteStringW(const glitch::core::stringw &text);
    void ReadStringW(glitch::core::stringw &text);

    void Write(const glitch::core::vector3d<float> &value);
    void Read(glitch::core::vector3d<float> &value);
    void Write(const glitch::core::vector2d<float> &value);
    void Read(glitch::core::vector2d<float> &value);
    void Write(const glitch::core::vector4d<float> &value);
    void Read(glitch::core::vector4d<float> &value);

    unsigned short ReadBlockStart();
    void ReadBlockEnd();
    void SkipBlock();
    void WriteBlockStart();
    void WriteBlockEnd();
    int ReadBlockStartInt();
    void ReadBlockEndInt();
    void SkipBlockInt();
    void WriteBlockStartInt();
    void WriteBlockEndInt();

    void WriteData(const void *source, int size);
    void ReadData(void *destination, int size);
    void *ReadData(int size);

    void BeginWrite(bool wide);
    void EndWrite();
    void BeginRead();
    void EndRead();
    void GetDictionary(std::vector<glitch::core::stringc> &narrow, std::vector<glitch::core::stringw> &wide,
                       bool &usesWide);
    void SetDictionary(std::vector<glitch::core::stringc> &narrow, std::vector<glitch::core::stringw> &wide,
                       bool usesWide);
    int SetStringC(const glitch::core::stringc &text);
    const glitch::core::stringc &GetStringC(int index);
    int SetStringW(const glitch::core::stringw &text);
    const glitch::core::stringw &GetStringW(int index);

private:
    static const glitch::core::stringc m_EmptyString;

    char *data;                                        // +0x00
    int capacity;                                      // +0x04: 0 when the buffer belongs to the caller
    int size;                                          // +0x08
    int position;                                      // +0x0c
    std::vector<int> blockStarts;                      // +0x10
    std::vector<glitch::core::stringc> narrowStrings;  // +0x1c
    std::vector<glitch::core::stringw> wideStrings;    // +0x28
    bool hasDictionary;                                // +0x34
    bool usesWideStrings;                              // +0x35
};

#endif
