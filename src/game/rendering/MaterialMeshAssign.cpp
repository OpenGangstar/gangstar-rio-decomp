// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=286
// MaterialMesh::operator=, apart from the copy constructor in MaterialMesh.cpp because it needs its own limits.
// The two limits are fitted and only the matching bytes support them. They stand for the size of the original source file:
// GCC expands the calls of size() by falling frequency until the limit is reached, and retail keeps the last three.
// Partial layouts; member names are inferred.
#define GAME_VECTOR_COPY
#include "../core/LibraryContainers.h"

namespace std {
struct random_access_iterator_tag {
};

template <bool IsMove, bool IsSimple, class Category>
struct __copy_move {
    template <class T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

template <>
inline unsigned short *__copy_m(const unsigned short *first, const unsigned short *last, unsigned short *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}

template <>
inline unsigned short *__copy_m(unsigned short *first, unsigned short *last, unsigned short *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m<unsigned short>(first, last, result);
}
}

// A neighbouring triangle or edge; only the member sizes are known.
struct Neighbor {
    struct Reference {
        Reference(const Reference &other) : value(other.value) {}

        Reference &operator=(const Reference &other)
        {
            value = other.value;
            return *this;
        }

        int value;
    };
    struct Indices {
        unsigned short values[3];
    };

    Reference unknown_00[3];
    Indices unknown_0c;
    unsigned char unknown_12;
    unsigned char unknown_13;
    int unknown_14;
    int unknown_18;
    unsigned short unknown_1c;
};

// Retail calls this copy where its budget for inlining is used up.
template size_t std::vector<Neighbor, GameAllocator<Neighbor> >::size() const;

class MaterialMesh {
public:
    MaterialMesh &operator=(const MaterialMesh &other);

private:
    std::vector<Neighbor, GameAllocator<Neighbor> > neighbors;
    std::vector<unsigned short, GameAllocator<unsigned short> > indices;
    bool unknown_18;
};

MaterialMesh &MaterialMesh::operator=(const MaterialMesh &other)
{
    neighbors = other.neighbors;
    indices = other.indices;
    unknown_18 = other.unknown_18;
    return *this;
}
