// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=515
// GetTokens, which splits a text at separators. The string, iterator and vector are reduced to what this file needs.
// The limit is a fitted stand-in for the rest of the original file, which used up the growth that GCC allows for inlining.
// Limits of 500 to 530 give the same code: the iterator difference is expanded, and the last release of a string stays a call, as
// in retail.
typedef unsigned int size_t;

extern "C" void *memcpy(void *destination, const void *source, size_t size);

void operator delete(void *memory);
void operator delete[](void *memory);
inline void *operator new(size_t, void *place) throw() { return place; }

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);

template <class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline int operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

template <class T> class new_allocator {
public:
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void deallocate(T *memory, size_t) { ::operator delete(memory); }
};
}

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T> struct char_traits;

template <class T> class allocator : public __gnu_cxx::new_allocator<T> {
public:
    allocator() throw() {}
    ~allocator() throw() {}
};

template <class T> inline const T &max(const T &left, const T &right)
{
    if (left < right)
        return right;
    return left;
}

// The reference-counted string of libstdc++, reduced to what this file needs.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int referenceCount;

        static size_t _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        bool _M_is_leaked() const { return referenceCount < 0; }
        void _M_destroy(const Allocator &) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&referenceCount, -1) <= 0)
                    _M_destroy(allocator);
        }
    };

public:
    basic_string(const basic_string &other);
    basic_string(const T *text, const Allocator &allocator = Allocator());
    basic_string &operator=(const basic_string &other) { return this->assign(other); }
    basic_string &assign(const basic_string &other);
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    size_t size() const { return _M_rep()->length; }
    T &operator[](size_t position)
    {
        _M_leak();
        return _M_p[position];
    }
    Allocator get_allocator() const { return Allocator(); }

private:
    _Rep *_M_rep() const { return &(reinterpret_cast<_Rep *>(_M_p))[-1]; }
    void _M_leak()
    {
        if (!_M_rep()->_M_is_leaked())
            _M_leak_hard();
    }
    void _M_leak_hard();

    T *_M_p;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;
extern template class basic_string<char, char_traits<char>, allocator<char> >;

template <class T> inline void _Destroy(T *object) { object->~T(); }
template <class T> inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        std::_Destroy(first);
}

template <class T> inline T *__uninitialized_copy(T *first, T *last, T *result)
{
    for (; first != last; ++first, ++result)
        ::new (static_cast<void *>(result)) T(*first);
    return result;
}

template <class T> inline T *copy_backward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class Iterator> inline int distance(Iterator first, Iterator last) { return last - first; }

template <class Iterator> inline Iterator copy(Iterator first, Iterator last, Iterator result)
{
    for (int count = last - first; count > 0; --count) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}

template <class T, class Alloc> struct _Vector_base {
    struct _Vector_impl : public Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    _Vector_base() : _M_impl() {}
    ~_Vector_base();
    T *_M_allocate(size_t count);
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Alloc = allocator<T> > class vector : protected _Vector_base<T, Alloc> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() {}
    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    vector(const vector &other);
    ~vector();
    size_t size() const; // called, not inlined, in retail
    size_t max_size() const { return this->_M_impl.max_size(); }
    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
            ++this->_M_impl._M_finish;
            T copy = value;
            std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
            *position = copy;
        } else {
            const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
            const size_t before = position - begin();
            T *newStart(this->_M_allocate(length));
            T *newFinish(newStart);
            this->_M_impl.construct(newStart + before, value);
            newFinish = std::__uninitialized_copy(this->_M_impl._M_start, position.base(), newStart);
            ++newFinish;
            newFinish = std::__uninitialized_copy(position.base(), this->_M_impl._M_finish, newFinish);
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish);
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = newStart;
            this->_M_impl._M_finish = newFinish;
            this->_M_impl._M_end_of_storage = newStart + length;
        }
    }
};
}

// Retail holds this copy, which the last call of push_back in GetTokens uses.
template void std::vector<std::string>::push_back(const std::string &);

typedef std::vector<std::string> Tokens;

// Stand-ins for other callers of the iterator difference in the original file. With at least three callers GCC expands it late.
// The position in _M_insert_aux then stays in memory longer, and its comparisons have retail's order. Retail shows no such
// callers, so these two are fitted; either one alone is not enough.
template int std::distance(Tokens::iterator, Tokens::iterator);
template Tokens::iterator std::copy(Tokens::iterator, Tokens::iterator, Tokens::iterator);

// Adds the first characters of text as a token. Three stand-ins, all fitted: "used" makes GCC expand the call late, as it does
// with a helper that other functions call. The test of a negative length is never true; it lowers the estimate of the block,
// and GCC removes it. The allocator is a parameter so that its temporary belongs to the caller, as the stack slots show.
inline __attribute__((used)) void addToken(Tokens &tokens, const char *text, int length,
    const std::allocator<char> &allocator = std::allocator<char>())
{
    if (length < 0)
        return;
    char *copy = new char[length + 1];
    memcpy(copy, text, length);
    copy[length] = '\0';
    std::string token(copy, allocator);
    delete[] copy;
    tokens.push_back(token);
}

// Splits text at every character that separators holds. skipEmpty drops the tokens without characters.
std::vector<std::string> GetTokens(const char *text, std::string separators, bool skipEmpty)
{
    std::vector<std::string> tokens;
    const char *current = text;
    int length = 0;
    while (*current) {
        bool found = false;
        for (int i = 0; i < separators.size(); ++i) {
            if (*current == separators[i]) {
                if (!skipEmpty || length > 0)
                    addToken(tokens, text, length);
                found = true;
                ++current;
                text = current;
                length = 0;
            }
        }
        if (!found) {
            ++current;
            ++length;
        }
    }
    if (length > 0) {
        char *copy = new char[length + 1];
        memcpy(copy, text, length);
        copy[length] = '\0';
        std::string token(copy);
        delete[] copy;
        tokens.push_back(token);
    }
    return tokens;
}
