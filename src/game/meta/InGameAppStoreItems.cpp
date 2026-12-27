// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GetAllItems has a file of its own because it needs the library code that sorts an ObjectArray.
// The sort functions follow libstdc++ 4.4.3; the names of the members are inferred.

typedef __SIZE_TYPE__ size_t;

namespace __gnu_cxx {

template <class Iterator, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &current) : _M_current(current) {}
    typename Container::reference operator*() const { return *_M_current; }
    __normal_iterator &operator++()
    {
        ++_M_current;
        return *this;
    }
    __normal_iterator &operator--()
    {
        --_M_current;
        return *this;
    }
    __normal_iterator operator+(int count) const { return __normal_iterator(_M_current + count); }
    const Iterator &base() const { return _M_current; }

private:
    Iterator _M_current;
};

template <class Iterator, class Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

template <class Iterator, class Container>
inline int operator-(const __normal_iterator<Iterator, Container> &left,
                     const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}

}

namespace std {

template <class T, class Alloc>
class vector {
public:
    typedef T &reference;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    size_t size() const { return finish - start; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

template <class Iterator, class Size, class Compare>
void __introsort_loop(Iterator first, Iterator last, Size depth, Compare compare);

template <class Iterator, class Compare>
void __insertion_sort(Iterator first, Iterator last, Compare compare);

template <class Iterator, class T, class Compare>
inline void __unguarded_linear_insert(Iterator last, T value, Compare compare)
{
    Iterator next = last;
    --next;
    while (compare(value, *next)) {
        *last = *next;
        last = next;
        --next;
    }
    *last = value;
}

template <class T, class Iterator, class Compare>
inline void __unguarded_insertion_sort(Iterator first, Iterator last, Compare compare)
{
    for (Iterator i = first; i != last; ++i)
        std::__unguarded_linear_insert(i, T(*i), compare);
}

template <class T, class Iterator, class Compare>
inline void __final_insertion_sort(Iterator first, Iterator last, Compare compare)
{
    if (last - first > 16) {
        std::__insertion_sort(first, first + 16, compare);
        std::__unguarded_insertion_sort<T>(first + 16, last, compare);
    } else {
        std::__insertion_sort(first, last, compare);
    }
}

inline int __lg(int value) { return sizeof(int) * 8 - 1 - __builtin_clz(value); }

template <class T, class Iterator, class Compare>
inline void sort(Iterator first, Iterator last, Compare compare)
{
    if (first != last) {
        std::__introsort_loop(first, last, std::__lg(last - first) * 2, compare);
        std::__final_insertion_sort<T>(first, last, compare);
    }
}

}

namespace glwt {

enum MemHint { MEM_HINT_4 = 4 };

template <class T, MemHint hint>
class SAllocator;

class Referencable {
public:
    virtual ~Referencable();
};

template <class T>
class ObjectArray : public Referencable {
public:
    // Sorts by address unless a derived class compares in another way. A copy refers to the
    // original, so the comparison of the derived class survives when std::sort copies it.
    class Comparator {
    public:
        Comparator() : original(0) {}
        Comparator(const Comparator &other) : original(other.original) {}
        virtual bool operator()(const T &left, const T &right) const;
        virtual bool Compare(const T &left, const T &right) const;

    protected:
        const Comparator *original;
    };

    void Sort(const Comparator &comparator) // Name inferred.
    {
        if (objects.size() > 1)
            std::sort<T>(objects.begin(), objects.end(), comparator);
    }

private:
    unsigned char unknown_04[20];
    std::vector<T, SAllocator<T, MEM_HINT_4> > objects;
};

template <class T>
class ObjectArrayRef : public Referencable {
public:
    virtual ~ObjectArrayRef();
    void Sort(const typename ObjectArray<T>::Comparator &comparator) { array->Sort(comparator); }

private:
    ObjectArray<T> *array;
    T none;
};

}

namespace iap {

class StoreItem;

class InAppStore {
public:
    glwt::ObjectArrayRef<StoreItem *> GetItemArray(const char *type, const char *category);
};

}

class ItemsComparator : public glwt::ObjectArray<iap::StoreItem *>::Comparator {
public:
    ItemsComparator() { original = this; }
    virtual bool Compare(iap::StoreItem *const &left, iap::StoreItem *const &right) const;
};

class InGameAppStore {
public:
    glwt::ObjectArrayRef<iap::StoreItem *> GetAllItems();

private:
    unsigned char unknown_00[16];
    iap::InAppStore *store;
};

glwt::ObjectArrayRef<iap::StoreItem *> InGameAppStore::GetAllItems()
{
    const ItemsComparator comparator;
    glwt::ObjectArrayRef<iap::StoreItem *> items = store->GetItemArray(0, 0);
    items.Sort(comparator);
    return items;
}
