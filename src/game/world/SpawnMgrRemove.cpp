// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// SpawnMgr::Remove, apart from SpawnMgr.cpp because erase must move the elements through
// std::copy with iterators, as libstdc++ does: calling memmove on plain pointers changes the
// registers of both searches.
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

class LevelObject {
};

class SpawnZone : public LevelObject {
};

class SpawnPoint : public LevelObject {
};

class SpawnMgr {
public:
    void Remove(LevelObject *object);

    unsigned char unknown_0000[57504];
    std::vector<SpawnZone *> zones;
    std::vector<SpawnPoint *> points;
};

// Kept with "used": retail weighs the removal as a function of its own, which makes GCC repeat the
// test of the result for the second list.
// Stand-in for callers elsewhere in the retail file: without used SpawnMgr::Remove does not match.
template <class T>
static inline __attribute__((used)) bool removeFrom(std::vector<T *> &objects, LevelObject *const &object)
{
    typename std::vector<T *>::iterator found = std::find(objects.begin(), objects.end(), object);
    const bool isFound = found != objects.end();
    if (isFound)
        objects.erase(found);
    return isFound;
}

void SpawnMgr::Remove(LevelObject *object)
{
    if (removeFrom(zones, object))
        return;
    removeFrom(points, object);
}
