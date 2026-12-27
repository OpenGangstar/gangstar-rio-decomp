// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// NOT MATCHING: 736 instead of 732 bytes. Sections:
//   first tests, find()                        same shape; the early return stands before the search, in retail behind it
//   checks of replace()                        exact
//   _M_disjunct, _M_is_shared                  different place: retail continues with the second test, GCC here with the call
//   the three ways to replace                  same instructions in another block order
// Without -fno-early-inlining the size is 720, and find() is laid out differently.
// Tried: five forms of the loop and of the early return, less as a function and as a functor, and all parts of the string
// written out like libstdc++ (base of _Rep, _M_destroy, get_allocator), each with and without -fno-early-inlining.

#include <stddef.h>

void CustomFree(void *memory, int unknown);
extern "C" int memcmp(const void *left, const void *right, size_t size);
extern "C" void *memcpy(void *destination, const void *source, size_t size);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int change);
}

namespace std {

void __throw_out_of_range(const char *message) __attribute__((noreturn));
void __throw_length_error(const char *message) __attribute__((noreturn));

template <typename Char>
struct char_traits {
    static bool eq(const Char &left, const Char &right) { return left == right; }
    static int compare(const Char *left, const Char *right, size_t length) { return memcmp(left, right, length); }
    static void assign(Char &left, const Char &right) { left = right; }
    static void copy(Char *left, const Char *right, size_t length) { memcpy(left, right, length); }
};

template <typename T>
struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

// Partial copy-on-write string of the GNU library: only the parts that ReplaceAll needs.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t _M_length;
        size_t _M_capacity;
        int _M_refcount;

        static const size_t _S_max_size = ((static_cast<size_t>(-1) - 12) - 1) / 4;
        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        bool _M_is_shared() const { return _M_refcount > 0; }
        void _M_dispose(const Alloc &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&_M_refcount, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *data, const Alloc &allocator) : Alloc(allocator), _M_p(data) {}
        Char *_M_p;
    };

public:
    typedef size_t size_type;
    static const size_type npos = static_cast<size_type>(-1);

    basic_string(const Char *text, size_type length, const Alloc &allocator = Alloc())
        : _M_dataplus(_S_construct(text, text + length, allocator), allocator)
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(Alloc()); }

    size_type size() const { return _M_rep()->_M_length; }
    size_type max_size() const { return _Rep::_S_max_size; }
    bool empty() const { return size() == 0; }
    const Char *data() const { return _M_data(); }

    size_type find(const basic_string &text, size_type position = 0) const
    {
        return find(text.data(), position, text.size());
    }
    size_type find(const Char *text, size_type position, size_type length) const;
    basic_string &replace(size_type position, size_type removed, const basic_string &text)
    {
        return replace(position, removed, text._M_data(), text.size());
    }
    basic_string &replace(size_type position, size_type removed, const Char *text, size_type length);

private:
    Char *_M_data() const { return _M_dataplus._M_p; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    size_type _M_check(size_type position, const char *message) const
    {
        if (position > size())
            __throw_out_of_range(message);
        return position;
    }
    void _M_check_length(size_type removed, size_type added, const char *message) const
    {
        if (max_size() - (size() - removed) < added)
            __throw_length_error(message);
    }
    size_type _M_limit(size_type position, size_type offset) const
    {
        const bool inside = offset < size() - position;
        return inside ? offset : size() - position;
    }
    bool _M_disjunct(const Char *text) const { return less<const Char *>()(text, _M_data()) || less<const Char *>()(_M_data() + size(), text); }
    static void _M_copy(Char *destination, const Char *source, size_type length)
    {
        if (length == 1)
            Traits::assign(*destination, *source);
        else
            Traits::copy(destination, source, length);
    }
    void _M_mutate(size_type position, size_type removed, size_type added);
    basic_string &_M_replace_safe(size_type position, size_type removed, const Char *text, size_type length)
    {
        _M_mutate(position, removed, length);
        if (length)
            _M_copy(_M_data() + position, text, length);
        return *this;
    }
    template <typename Iterator>
    static Char *_S_construct(Iterator first, Iterator last, const Alloc &allocator);

    _Alloc_hider _M_dataplus;
};

template <typename Char, typename Traits, typename Alloc>
size_t basic_string<Char, Traits, Alloc>::find(const Char *text, size_t position, size_t length) const
{
    const size_type size = this->size();
    const Char *data = _M_data();
    if (length == 0)
        return position <= size ? position : npos;
    if (length <= size) {
        for (; position <= size - length; ++position)
            if (Traits::eq(data[position], text[0]) && Traits::compare(data + position + 1, text + 1, length - 1) == 0)
                return position;
    }
    return npos;
}

template <typename Char, typename Traits, typename Alloc>
basic_string<Char, Traits, Alloc> &basic_string<Char, Traits, Alloc>::replace(size_t position, size_t removed,
                                                                              const Char *text, size_t length)
{
    _M_check(position, "basic_string::replace");
    removed = _M_limit(position, removed);
    _M_check_length(removed, length, "basic_string::replace");
    bool left;
    if (_M_disjunct(text) || _M_rep()->_M_is_shared())
        return _M_replace_safe(position, removed, text, length);
    else if ((left = text + length <= _M_data() + position) || _M_data() + position + removed <= text) {
        // The text is a part of this string that the replacement does not overwrite.
        size_type offset = text - _M_data();
        left ? offset : (offset += length - removed);
        _M_mutate(position, removed, length);
        _M_copy(_M_data() + position, _M_data() + offset, length);
        return *this;
    } else {
        const basic_string copy(text, length);
        return _M_replace_safe(position, removed, copy._M_data(), length);
    }
}

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// Replaces every occurrence of a text in the string and returns the string.
GameString &ReplaceAll(GameString &text, const GameString &from, const GameString &to)
{
    size_t position = 0;
    if (!text.empty() && !from.empty())
        while (true) {
            position = text.find(from, position);
            if (position == GameString::npos)
                break;
            text.replace(position, from.size(), to);
            position += to.size();
        }
    return text;
}
