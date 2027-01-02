// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// FLAGS: --param large-unit-insns=0 --param inline-unit-growth=89
//
// The constructor of RadioStationController; it needs the library containers in full, while
// RadioStationController.cpp declares only the parts it uses. unknown_ members are named
// after their offset.
//
// Retail compiled this constructor in a file so large that GCC stopped inlining between its two copies:
// the complete one has std::vector<String>::resize inline, the base one calls it. The two limits above
// stand for the size of that file. The functions marked used and the explicit instantiations below are
// library members that the rest of the file kept as functions of their own; they decide the order in
// which GCC inlines.

typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);

template <class T>
class GameAllocator {
public:
    template <class U>
    struct rebind {
        typedef GameAllocator<U> other;
    };

    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void destroy(T *object) { object->~T(); }
};

namespace __gnu_cxx {

int __exchange_and_add(volatile int *value, int amount);

inline int __exchange_and_add_dispatch(int *value, int amount)
{
    return __exchange_and_add(value, amount);
}

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}

private:
    Pointer current;
};
}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class Iterator, class Alloc>
inline void _Destroy(Iterator first, Iterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class Char>
struct char_traits;

template <>
struct char_traits<char> {
    static void assign(char &a, const char &b) { a = b; }
    static char *copy(char *a, const char *b, size_t n) { return static_cast<char *>(__builtin_memcpy(a, b, n)); }
    static char *move(char *a, const char *b, size_t n) { return static_cast<char *>(__builtin_memmove(a, b, n)); }
    // Stand-ins for callers elsewhere in the retail file, here and below: without used
    // RadioStationController::RadioStationController has 1744 bytes in place of 2068.
    __attribute__((used)) static size_t length(const char *text) { return __builtin_strlen(text); }
};

template <class Char, class Traits, class Alloc>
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

        Char *_M_refdata() throw() { return reinterpret_cast<Char *>(this + 1); }
        void _M_dispose(const Alloc &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add_dispatch(&this->_M_refcount, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Alloc &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->_M_capacity + 1) * sizeof(Char);
            typename Alloc::template rebind<char>::other(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
        bool _M_is_shared() const { return this->_M_refcount > 0; }
        void _M_set_sharable() { this->_M_refcount = 0; }
        void _M_set_length_and_sharable(size_t count)
        {
            this->_M_set_sharable();
            this->_M_length = count;
            Traits::assign(this->_M_refdata()[count], Char());
        }
        Char *_M_grab(const Alloc &first, const Alloc &second);
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const basic_string &other)
        : _M_dataplus(other._M_rep()->_M_grab(Alloc(other.get_allocator()), other.get_allocator()), other.get_allocator()) {}
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    void _M_mutate(size_t position, size_t oldLength, size_t newLength);
    basic_string &operator=(const Char *text) { return this->assign(text); }
    basic_string &assign(const Char *text) { return this->assign(text, Traits::length(text)); }
    basic_string &assign(const Char *text, size_t count)
    {
        _M_check_length(this->size(), count, "basic_string::assign");
        if (_M_disjunct(text) || _M_rep()->_M_is_shared())
            return _M_replace_safe(size_t(0), this->size(), text, count);
        else {
            const size_t position = text - _M_data();
            if (position >= count)
                _M_copy(_M_data(), text, count);
            else if (position)
                _M_move(_M_data(), text, count);
            _M_rep()->_M_set_length_and_sharable(count);
            return *this;
        }
    }
    size_t max_size() const { return 0x3ffffffc; }
    size_t size() const { return _M_rep()->_M_length; }
    Alloc get_allocator() const { return _M_dataplus; }

private:
    static bool less(const Char *a, const Char *b) { return a < b; }
    void _M_check_length(size_t replaced, size_t count, const char *message) const
    {
        if (this->max_size() - (this->size() - replaced) < count)
            __throw_length_error(message);
    }
    bool _M_disjunct(const Char *text) const { return (less(text, _M_data()) || less(_M_data() + this->size(), text)); }
    __attribute__((used)) static void _M_copy(Char *target, const Char *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*target, *source);
        else
            Traits::copy(target, source, count);
    }
    static void _M_move(Char *target, const Char *source, size_t count)
    {
        if (count == 1)
            Traits::assign(*target, *source);
        else
            Traits::move(target, source, count);
    }
    basic_string &_M_replace_safe(size_t position, size_t replaced, const Char *text, size_t count)
    {
        _M_mutate(position, replaced, count);
        if (count)
            _M_copy(_M_data() + position, text, count);
        return *this;
    }
    Char *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &((reinterpret_cast<_Rep *>(_M_data()))[-1]); }

    mutable _Alloc_hider _M_dataplus;
};

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&this->_M_impl); }

    ~_Vector_base()
    {
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
    }

    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Alloc = GameAllocator<T> >
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : _Base() {} // clears the pointers
    ~vector() { std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator()); }

    iterator end() { return iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(this->_M_impl._M_start + count);
        else
            insert(end(), count - size(), value);
    }
    void insert(iterator position, size_t count, const T &value) { _M_fill_insert(position, count, value); }
    void _M_fill_insert(iterator position, size_t count, const T &value);
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_impl._M_finish = position;
    }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

inline void *operator new[](size_t size, const char *file, int line) { return CustomAlloc(size, file, line, 2); }

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();

private:
    bool m_isOpen;
};

class BufferStream : public Stream {
public:
    virtual void Close();
};

class ResStream : public BufferStream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();

private:
    unsigned char unknown_08[1048];
};

class DataStream : public Stream {
public:
    enum endian { LITTLE, BIG };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    int ReadInt();
    void ReadString(String &text);
    char *ReadAndAllocateString();

private:
    Stream *m_stream;
    int unknown_0c;
};

namespace std {
template <>
vector<String>::~vector();
}

namespace Structs {
struct RadioStation {
    std::vector<String> jingles;
    std::vector<String> songs;
    String iconAnim;
    int unknown_1c;

    __attribute__((used)) ~RadioStation() {}
    void Read(DataStream &stream)
    {
        jingles.resize(stream.ReadInt());
        for (int i = 0; i < jingles.size(); ++i)
            stream.ReadString(jingles[i]);
        songs.resize(stream.ReadInt());
        for (int i = 0; i < songs.size(); ++i)
            stream.ReadString(songs[i]);
        stream.ReadString(iconAnim);
        unknown_1c = stream.ReadInt();
    }
};
}

struct PlayFrequencies {
    int songs;
    int jingles;
    int ads;
};

class RadioStationController {
public:
    struct RadioUse {
        std::vector<int> songs;
        std::vector<int> jingles;
    };

    RadioStationController(const char *stationFile, const char *adFile);

    static const PlayFrequencies s_playFreqs;

private:
    void _resetFrequencies();

    int unknown_00;
    std::vector<int> m_availableAds;
    std::vector<String> m_ads;
    int m_adCount;
    std::vector<RadioUse> m_uses;
    std::vector<Structs::RadioStation> m_stations;
    int m_stationCount;
    int m_frequencyCount;
    int *m_frequencies;
    int m_frequenciesRemaining;
    int m_station;
    bool m_adSkipped;
};

// Retail calls the separate copies of these.
namespace std {
template <>
void vector<Structs::RadioStation>::resize(size_t count, Structs::RadioStation value);
template <>
void vector<RadioStationController::RadioUse>::resize(size_t count, RadioStationController::RadioUse value);
}

// The copy of std::vector<int>::resize that GCC specialized for the value 0, at 0x54e700. It has no symbol; the
// name is the one other files use for that address.
template <class T>
class Vector {
public:
    void resize(size_t count);
};

inline void resize(std::vector<int> &items, size_t count) { reinterpret_cast<Vector<int> &>(items).resize(count); }

template String &String::operator=(const char *);
// Stand-ins for uses elsewhere in the retail file, here and below: without the first
// RadioStationController::RadioStationController has 1800 bytes in place of 2068.
template void std::vector<String>::resize(size_t, String);
template void String::_Rep::_M_dispose(const GameAllocator<char> &);
template std::vector<int>::~vector();

RadioStationController::RadioStationController(const char *stationFile, const char *adFile)
    : unknown_00(0),
      m_frequencyCount(s_playFreqs.songs + s_playFreqs.jingles + s_playFreqs.ads),
      m_frequencies(new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/IO/Audio/RadioStationController.cpp", 20) int[m_frequencyCount]),
      m_frequenciesRemaining(m_frequencyCount),
      m_station(0),
      m_adSkipped(false)
{
    ResStream stationResource(stationFile, 1);
    DataStream stationStream(stationResource, DataStream::LITTLE);
    m_stationCount = stationStream.ReadInt();
    m_stations.resize(m_stationCount);
    m_uses.resize(m_stationCount);
    for (int i = 0; i < m_stationCount; ++i) {
        m_stations[i].Read(stationStream);
        resize(m_uses[i].songs, m_stations[i].songs.size());
        for (int j = 0; j < m_stations[i].songs.size(); ++j)
            m_uses[i].songs[j] = j;
        resize(m_uses[i].jingles, m_stations[i].jingles.size());
        for (int j = 0; j < m_stations[i].jingles.size(); ++j)
            m_uses[i].jingles[j] = j;
    }
    stationStream.Close();
    stationResource.Close();

    ResStream adResource(adFile, 1);
    DataStream adStream(adResource, DataStream::LITTLE);
    m_adCount = adStream.ReadInt();
    m_ads.resize(m_adCount);
    resize(m_availableAds, m_adCount);
    for (int i = 0; i < m_adCount; ++i) {
        char *name = adStream.ReadAndAllocateString();
        m_ads[i] = name;
        m_availableAds[i] = i;
        delete[] name;
    }
    adStream.Close();
    adResource.Close();
    _resetFrequencies();
}
