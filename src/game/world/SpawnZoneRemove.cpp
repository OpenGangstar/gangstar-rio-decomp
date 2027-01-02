// FLAGS: -O3 -fno-strict-aliasing -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it SpawnZone::Remove() has 404 bytes in place of 396.
// Retail inlined the search without the early inlining pass, so this function
// has its own file. The containers repeat the libstdc++ structure, including
// the separate search function for random access iterators.
typedef __SIZE_TYPE__ size_t;

extern "C" void *memmove(void *destination, const void *source, size_t size);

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
    __normal_iterator operator+(const int &count) const { return __normal_iterator(current + count); }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

template <class Pointer, class Container>
inline int operator-(const __normal_iterator<Pointer, Container> &left,
                     const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

}

namespace std {

struct random_access_iterator_tag {};

// For element types that memmove may copy.
template <class Iterator>
inline Iterator copy(Iterator first, Iterator last, Iterator result)
{
    const int count = last - first;
    memmove(result.base(), first.base(), count * sizeof(*first));
    return result + count;
}

template <class Iterator, class T>
inline Iterator __find(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    for (int trips = (last - first) >> 2; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last - first) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <class Iterator, class T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    return __find(first, last, value, random_access_iterator_tag());
}

template <class T>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    iterator erase(iterator position)
    {
        if (position + 1 != end())
            copy(position + 1, end(), position);
        --last;
        return position;
    }

private:
    T *first;
    T *last;
    T *limit;
};

}

class SpawnZone {
public:
    static void Remove(SpawnZone *zone);
};

class SpawnMgr {
public:
    unsigned char unknown_0000[57504];
    std::vector<SpawnZone *> zones;
};

extern SpawnMgr gSpawnMgr;

void SpawnZone::Remove(SpawnZone *zone)
{
    std::vector<SpawnZone *>::iterator position = std::find(gSpawnMgr.zones.begin(), gSpawnMgr.zones.end(), zone);
    // The hint only reproduces the direction of retail's branch over the erase.
    if (__builtin_expect(position != gSpawnMgr.zones.end(), true))
        gSpawnMgr.zones.erase(position);
}
