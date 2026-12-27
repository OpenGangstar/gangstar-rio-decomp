// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// MenuMgr::Unload: 76 bytes. The iterators in empty() keep the test of the loop as in retail.
// Partial layouts; members named unknown_ are inferred.
namespace __gnu_cxx {
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator operator-(const int &count) const { return __normal_iterator(current - count); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline bool operator==(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() == right.base();
}
}

template <typename T>
class GameAllocator;

// The parts of libstdc++'s vector that are used here.
namespace std {
template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    iterator end() { return iterator(finish); }
    const_iterator begin() const { return const_iterator(start); }
    const_iterator end() const { return const_iterator(finish); }
    bool empty() const { return begin() == end(); }
    T &back() { return *(end() - 1); }
    void pop_back() { --finish; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

class MenuFlash {
public:
    virtual ~MenuFlash();
};

class MenuMgr {
public:
    void Unload();

private:
    unsigned char unknown_00[164];
    std::vector<MenuFlash *, GameAllocator<MenuFlash *> > flashes;
};

void MenuMgr::Unload()
{
    while (!flashes.empty()) {
        delete flashes.back();
        flashes.pop_back();
    }
}
