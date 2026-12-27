#ifndef RIO_CORE_STRUCTS_H
#define RIO_CORE_STRUCTS_H

// The parts of libstdc++ 4.4.3 that the game containers instantiate, written
// with the library's member names because retail exports them.

typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int hint);
void CustomFree(void *memory, int hint);
extern "C" void *memmove(void *to, const void *from, size_t count);

inline void *operator new(size_t, void *place) throw() { return place; }

template <class T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    ~GameAllocator() {}

    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
};

namespace __gnu_cxx {

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator &operator--()
    {
        --current;
        return *this;
    }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <class Char>
struct char_traits;

template <class Char, class Traits, class Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        Char *text() { return reinterpret_cast<Char *>(this + 1); }
        bool isLeaked() const { return references < 0; }
        void setSharable() { references = 0; }
        void _M_dispose(const Alloc &allocator);
        Char *_M_grab(const Alloc &first, const Alloc &second);
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const basic_string &other)
        : data(other.rep()->_M_grab(Alloc(other.get_allocator()), other.get_allocator())) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { rep()->_M_dispose(this->get_allocator()); }

    template <class Iterator>
    static Char *_S_construct(Iterator from, Iterator to, const Alloc &allocator);

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &assign(const basic_string &other);
    void swap(basic_string &other)
    {
        if (rep()->isLeaked())
            rep()->setSharable();
        if (other.rep()->isLeaked())
            other.rep()->setSharable();
        Char *const text = data;
        data = other.data;
        other.data = text;
    }
    int compare(const Char *text) const;
    const Char *c_str() const { return data; }
    size_t size() const { return rep()->length; }
    bool empty() const { return size() == 0; }
    Alloc get_allocator() const { return Alloc(); }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <class T, class Alloc = GameAllocator<T> >
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() : first(0), last(0), limit(0) {}
    vector(const vector &other);
    ~vector()
    {
        destroy(first, last);
        deallocate(first, limit - first);
    }

    vector &operator=(const vector &other);

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    const_iterator begin() const { return const_iterator(first); }
    const_iterator end() const { return const_iterator(last); }
    size_t size() const { return size_t(last - first); }
    size_t max_size() const { return Alloc().max_size(); }
    bool empty() const { return first == last; }
    T &operator[](size_t index) { return *(first + index); }
    const T &operator[](size_t index) const { return *(first + index); }
    T &back() { return *(last - 1); }
    const T &back() const { return *(last - 1); }

    void push_back(const T &value)
    {
        if (last != limit) {
            Alloc().construct(last, value);
            ++last;
        } else
            _M_insert_aux(end(), value);
    }
    void pop_back()
    {
        --last;
        Alloc().destroy(last);
    }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            erase_at_end(first + count);
        else
            _M_fill_insert(end(), count - size(), value);
    }
    void clear() { erase_at_end(first); }
    // Only for elements that can be moved bytewise.
    iterator erase(iterator position)
    {
        iterator next = position;
        ++next;
        if (next != end())
            memmove(position.base(), next.base(), size_t(last - next.base()) * sizeof(T));
        --last;
        return position;
    }

    void _M_insert_aux(iterator position, const T &value);
    void _M_fill_insert(iterator position, size_t count, const T &value);

private:
    static void destroy(T *from, T *to)
    {
        for (; from != to; ++from)
            from->~T();
    }
    T *allocate(size_t count) { return count != 0 ? Alloc().allocate(count) : 0; }
    void deallocate(T *memory, size_t count)
    {
        if (memory)
            Alloc().deallocate(memory, count);
    }
    void erase_at_end(T *position)
    {
        destroy(position, last);
        last = position;
    }
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    static T *copy(T *from, T *to, T *result)
    {
        for (; from != to; ++from, ++result)
            Alloc().construct(result, *from);
        return result;
    }

    T *first;
    T *last;
    T *limit;
};

#ifdef GAME_VECTOR_GROWTH
template <class T, class Alloc>
void vector<T, Alloc>::_M_insert_aux(iterator position, const T &value)
{
    const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
    const size_t before = position.base() - first;
    T *newFirst = allocate(length);
    T *newLast;
    Alloc().construct(newFirst + before, value);
    newLast = copy(first, position.base(), newFirst);
    ++newLast;
    newLast = copy(position.base(), last, newLast);
    destroy(first, last);
    deallocate(first, limit - first);
    first = newFirst;
    last = newLast;
    limit = newFirst + length;
}
#endif

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

#endif
