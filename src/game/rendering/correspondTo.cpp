// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param hot-bb-frequency-fraction=2000
// The predicate that CStreamTextureManager gives to std::find_if(): does a streamed texture own a given texture? It has a file
// of its own because the search must have the structure of libstdc++, as in vehicles/EngineCarNotify.cpp. The class
// views are partial; members named unknown_ have no confirmed use, and the name hasLowResTextures is inferred.
//
// Two stand-ins for the rest of the original translation unit, both needed for the match:
// - "used" on the difference of two iterators. In a unit with more callers GCC expands it late. Until then "first" stays in
//   memory, and each way out of the search keeps a block and a position of its own.
// - The parameter hot-bb-frequency-fraction. The second difference in __find() runs 0.08 times for each call of the
//   predicate, and by default GCC does not expand a call below 0.1. Every tested value from 1200 to 10000 gives the same code.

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

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

// "used" is a stand-in, see above.
template <class Pointer, class Container>
__attribute__((used)) inline int operator-(const __normal_iterator<Pointer, Container> &left,
                                           const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

}

namespace std {

struct random_access_iterator_tag {};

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

private:
    T *first;
    T *last;
    T *limit;
};

}

namespace glitch {
namespace video {
class ITexture;
}
}

class CStreamTexture {
public:
    unsigned char unknown_000[0x98];
    glitch::video::ITexture *lowResTexture;
    glitch::video::ITexture *highResTexture;
    glitch::video::ITexture *alphaTexture;
    std::vector<glitch::video::ITexture *> lowResTextures;
    unsigned char unknown_0b0[0x1c];
    bool hasLowResTextures;
};

class correspondTo {
public:
    bool operator()(CStreamTexture *texture);

private:
    glitch::video::ITexture *m_texture;
};

bool correspondTo::operator()(CStreamTexture *texture)
{
    if (m_texture == texture->lowResTexture || m_texture == texture->highResTexture)
        return true;
    return texture->hasLowResTextures
        && std::find(texture->lowResTextures.begin(), texture->lowResTextures.end(), m_texture) != texture->lowResTextures.end();
}
