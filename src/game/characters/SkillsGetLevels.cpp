// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Skills::GetSkillsLevel, apart from Skills.cpp because it needs a fuller vector. Partial layouts; the member
// names without a retail accessor are inferred from their use.
#include <stddef.h>

extern "C" void *memmove(void *destination, const void *source, size_t size);

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int type);
inline void *operator new(size_t, void *place) throw() { return place; }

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
    typedef int difference_type;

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
typename __normal_iterator<Pointer, Container>::difference_type operator-(
    const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right);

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

template <class T>
struct char_traits;

// Only the size of the string matters here.
template <class T, class Traits, class Allocator>
class basic_string {
    T *data;
};

// The parts of libstdc++'s vector that are used here, in the shape of GCC 4.4: the storage base class and the
// empty destruction loops affect the code.
template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}
        void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
        void destroy(T *place) { place->~T(); }

        T *start;
        T *finish;
        T *endOfStorage;
    } impl;

    ~_Vector_base() { release(impl.start, impl.endOfStorage - impl.start); }
    void release(T *memory, size_t count)
    {
        if (memory)
            impl.deallocate(memory, count);
    }
    void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            impl.destroy(&*first);
    }
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    static T *copy(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            construct(result, *first);
        return result;
    }
    static T *allocate(size_t count)
    {
        return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
    }
    // The end of _M_insert_aux: moves the elements to new storage.
    void insertGrown(T *const &position, const T &value, size_t length, size_t before)
    {
        T *newStart = allocate(length);
        construct(newStart + before, value);
        T *newFinish = copy(impl.start, position, newStart);
        ++newFinish;
        newFinish = copy(position, impl.finish, newFinish);
        destroy(impl.start, impl.finish);
        release(impl.start, impl.endOfStorage - impl.start);
        impl.start = newStart;
        impl.finish = newFinish;
        impl.endOfStorage = newStart + length;
    }
};

template <class T, class Allocator>
class vector : protected _Vector_base<T, Allocator> {
    typedef _Vector_base<T, Allocator> Base;
    using Base::destroy;
    using Base::impl;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() {}
    ~vector() { destroy(impl.start, impl.finish); }
    size_t size() const { return impl.finish - impl.start; }
    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
    const_iterator begin() const { return const_iterator(impl.start); }
    const_iterator end() const { return const_iterator(impl.finish); }
    void push_back(const T &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, value);
            ++impl.finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    size_t _M_check_len(size_t count, const char *message) const;
    void _M_insert_aux(iterator position, const T &value)
    {
        if (impl.finish != impl.endOfStorage) {
            this->construct(impl.finish, *(impl.finish - 1));
            ++impl.finish;
            const T copied = value;
            memmove(position.base() + 1, position.base(), (impl.finish - 2 - position.base()) * sizeof(T));
            *position = copied;
            return;
        }
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        this->insertGrown(position.base(), value, length, before);
    }
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Skill {
public:
    virtual void ApplySkillParameters();
    virtual void SpecificPostUpgrade();
    virtual void SpecificPostDowngrade();

    int level;

private:
    std::vector<int, GameAllocator<int> > unknown_08;
    std::vector<int, GameAllocator<int> > unknown_14;
    GameString name;
};

class Skills {
public:
    void GetSkillsLevel(std::vector<int, GameAllocator<int> > &levels) const;

private:
    typedef std::vector<Skill *, GameAllocator<Skill *> > SkillList;
    typedef SkillList::const_iterator ConstSkillIterator;

    SkillList skills;
    // The class goes on after this; Skills.cpp has the rest.
};

void Skills::GetSkillsLevel(std::vector<int, GameAllocator<int> > &levels) const
{
    ConstSkillIterator skill = skills.begin();
    while (skill != skills.end()) {
        Skill *const entry = *skill;
        ++skill;
        levels.push_back(entry->level);
    }
}
