// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining -fno-tree-ccp
// MaterialMesh::operator=, apart from the copy constructor in src/game/rendering/MaterialMesh.cpp.
// Differs from retail: the size agrees and 38 of 261 words differ, first at +0x234. Retail places the copy of a vector
// that fits into the used part of the index vector before the copy that grows it; every other block agrees.
// The two last flags are fitted: with the plain flags the function is 1040 bytes, and GCC exchanges the operands of
// the comparison of size() and moves the blocks that allocate.
// Tried: comparison forms, empty _Destroy overloads, attributes of size(), inlining limits, a separate operator= for the
// index vector, and single and paired optimisation switches.
// Eight forms of operator= for the index vector with four sets of flags keep the order of the two blocks: GCC gives
// both a frequency of 158, so an estimate that favours the copy without growth is missing.
// Round 9: four forms. The function with its own specialisation of operator= for the index vector is unchanged. A
// __builtin_expect on size() >= length does put the copy without growth first, but moves the growing copy out of line
// and gives 1020 bytes and 71 differing instructions, so the estimate that is missing must be a weak one.
// Partial layouts; member names are inferred.
#define GAME_VECTOR_COPY
#include "../../src/game/core/LibraryContainers.h"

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

namespace std {

// Retail calls size() here, except for the length of the other vector.
template <>
size_t vector<Neighbor, GameAllocator<Neighbor> >::size() const;

template <>
inline vector<Neighbor, GameAllocator<Neighbor> > &
vector<Neighbor, GameAllocator<Neighbor> >::operator=(const vector &other)
{
    if (&other != this) {
        const size_t length = other.inlineSize();
        if (length > capacity()) {
            Neighbor *storage = _M_allocate_and_copy(length, other.begin(), other.end());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = storage;
            this->_M_impl._M_end_of_storage = this->_M_impl._M_start + length;
        } else if (size() >= length) {
            std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), this->_M_get_Tp_allocator());
        } else {
            std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), this->_M_impl._M_start);
            std::__uninitialized_copy_a(other._M_impl._M_start + size(), other._M_impl._M_finish,
                                        this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        }
        this->_M_impl._M_finish = this->_M_impl._M_start + length;
    }
    return *this;
}

}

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
