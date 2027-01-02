// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=431
// Skills::GetSkill, apart from Skills.cpp: retail reached GCC's inlining limit in this function, so the search
// expands basic_string::_Rep::_M_clone in three of its four comparisons and calls it in the fourth. The fitted
// limit in FLAGS repeats that. Partial layouts; the member names without a retail accessor are inferred from their use.
#include <stddef.h>

extern "C" {
int memcmp(const void *left, const void *right, size_t size);
void *memcpy(void *destination, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int type);
// The compiler library's atomic helpers; retail keeps them unnamed.
int exchangeAndAdd(volatile int *value, int amount);
void atomicAdd(volatile int *value, int amount);

namespace __gnu_cxx {

template <class Pointer>
struct pointer_traits;

template <class T>
struct pointer_traits<T *> {
    typedef T &reference;
};

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    typename pointer_traits<Pointer>::reference operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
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

template <class T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
};

namespace std {

void throwLengthError(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits;

// The parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - 3 * sizeof(size_t)) / sizeof(T) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &);
        T *text() { return reinterpret_cast<T *>(this + 1); }
        bool isShared() const { return references > 0; }
        bool isLeaked() const { return references < 0; }
        void setSharable() { references = 0; }
        void setLengthAndSharable(size_t size)
        {
            setSharable();
            length = size;
            text()[size] = 0;
        }
        T *_M_clone(const Allocator &allocator, size_t extra);
        T *_M_refcopy()
        {
            if (__builtin_expect(this != &empty(), false))
                atomicAdd(&references, 1);
            return text();
        }
        T *_M_grab(const Allocator &allocator, const Allocator &)
        {
            return !isLeaked() ? _M_refcopy() : _M_clone(allocator, 0);
        }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false) && exchangeAndAdd(&references, -1) <= 0)
                CustomFree(this, 0);
        }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    void reserve(size_t count)
    {
        if (count != capacity() || rep()->isShared()) {
            if (count < size())
                count = size();
            const Allocator allocator;
            T *copy = rep()->_M_clone(allocator, count - size());
            rep()->_M_dispose(allocator);
            data = copy;
        }
    }
    size_t capacity() const { return rep()->capacity; }
    size_t size() const { return rep()->length; }
    int compare(const basic_string &other) const
    {
        const size_t length = size();
        const size_t otherLength = other.size();
        const size_t shortest = otherLength < length ? otherLength : length;
        int result = memcmp(data, other.data, shortest);
        if (!result)
            result = length - otherLength;
        return result;
    }

private:
    // Stand-in for callers elsewhere in the retail file: without used Skills::GetSkill does not match.
    static void _M_copy(T *destination, const T *source, size_t count) __attribute__((used));
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

template <class T, class Traits, class Allocator>
typename basic_string<T, Traits, Allocator>::_Rep *
basic_string<T, Traits, Allocator>::_Rep::_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
{
    if (capacity > MAX_SIZE)
        throwLengthError("basic_string::_S_create");
    const size_t pageSize = 4096;
    const size_t mallocHeaderSize = 4 * sizeof(void *);
    if (capacity > oldCapacity && capacity < 2 * oldCapacity)
        capacity = 2 * oldCapacity;
    size_t size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
    const size_t adjustedSize = size + mallocHeaderSize;
    if (adjustedSize > pageSize && capacity > oldCapacity) {
        const size_t extra = pageSize - adjustedSize % pageSize;
        capacity += extra / sizeof(T);
        if (capacity > MAX_SIZE)
            capacity = MAX_SIZE;
        size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
    }
    _Rep *rep = static_cast<_Rep *>(CustomAlloc(size));
    rep->capacity = capacity;
    rep->setSharable();
    return rep;
}

template <class T, class Traits, class Allocator>
void basic_string<T, Traits, Allocator>::_M_copy(T *destination, const T *source, size_t count)
{
    if (count == 1)
        *destination = *source;
    else
        memcpy(destination, source, count);
}

template <class T, class Traits, class Allocator>
T *basic_string<T, Traits, Allocator>::_Rep::_M_clone(const Allocator &allocator, size_t extra)
{
    _Rep *rep = _S_create(length + extra, capacity, allocator);
    if (length)
        _M_copy(rep->text(), text(), length);
    rep->setLengthAndSharable(length);
    return rep->text();
}

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const basic_string<T, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

template <class T, class Allocator>
class vector : private Allocator {
public:
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    const_iterator begin() const { return const_iterator(start); }
    const_iterator end() const { return const_iterator(finish); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

// The four-fold unrolled search of libstdc++ for random access iterators.
template <class Iterator, class Predicate>
inline Iterator find_if(Iterator first, Iterator last, Predicate matches)
{
    for (int trips = (last.base() - first.base()) >> 2; trips > 0; --trips) {
        if (matches(*first))
            return first;
        ++first;
        if (matches(*first))
            return first;
        ++first;
        if (matches(*first))
            return first;
        ++first;
        if (matches(*first))
            return first;
        ++first;
    }
    switch (last.base() - first.base()) {
    case 3:
        if (matches(*first))
            return first;
        ++first;
    case 2:
        if (matches(*first))
            return first;
        ++first;
    case 1:
        if (matches(*first))
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

// A second caller of _M_clone; without one GCC expands it before it counts the limit.
// Stand-in for uses elsewhere in the retail file: without it isSkill::operator() has 396 bytes in place of 224.
template void basic_string<char, char_traits<char>, GameAllocator<char> >::reserve(size_t count);

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Skill {
public:
    GameString getName() const { return name; }

    virtual void ApplySkillParameters();
    virtual void SpecificPostUpgrade();
    virtual void SpecificPostDowngrade();

private:
    int level;
    std::vector<int, GameAllocator<int> > unknown_08;
    std::vector<int, GameAllocator<int> > unknown_14;
    GameString name;
};

struct isSkill {
    explicit isSkill(const GameString &name_) : name(name_) {}
    bool operator()(Skill *skill) { return skill->getName() == name; }

    const GameString &name;
};

class Skills {
public:
    Skill *GetSkill(const GameString &name) const;

private:
    typedef std::vector<Skill *, GameAllocator<Skill *> > SkillList;
    typedef SkillList::const_iterator ConstSkillIterator;

    SkillList skills;
    // The class goes on after this; Skills.cpp has the rest.
};

Skill *Skills::GetSkill(const GameString &name) const
{
    ConstSkillIterator skill = std::find_if(skills.begin(), skills.end(), isSkill(name));
    if (skill != skills.end())
        return *skill;
    return 0;
}

