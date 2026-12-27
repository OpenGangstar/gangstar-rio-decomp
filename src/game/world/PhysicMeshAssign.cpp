// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=276 --param inline-unit-growth=0
// PhysicMesh::operator=, apart from the copy constructor in PhysicMesh.cpp because it needs the assignment
// of the library's vector. The two limits are fitted: they stop GCC after the first call of size() in each
// of the two assignments, and retail calls the others.
#define GAME_VECTOR_COPY
#include "../core/LibraryContainers.h"

// Partial views. The fields follow their use in PhysicMgr::load2.
struct PackedPosition {
    short X, Y, Z;
};

namespace std {
struct random_access_iterator_tag;

template <bool IsMove, bool IsSimple, class Category>
struct __copy_move {
    template <class T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

// Retail calls the library's copy for simple types.
template <>
inline PackedPosition *__copy_m(const PackedPosition *first, const PackedPosition *last, PackedPosition *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}

template <>
inline PackedPosition *__copy_m(PackedPosition *first, PackedPosition *last, PackedPosition *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m<PackedPosition>(first, last, result);
}
}

struct Neighbor {
    int unknown_00[8];
};

class MaterialMesh {
public:
    MaterialMesh(const MaterialMesh &other);
    MaterialMesh &operator=(const MaterialMesh &other);

private:
    std::vector<Neighbor, GameAllocator<Neighbor> > neighbors;
    std::vector<unsigned short, GameAllocator<unsigned short> > unknown_0c;
    bool unknown_18;
};

class PhysicMesh {
public:
    PhysicMesh &operator=(const PhysicMesh &other);

private:
    struct Header {
        int unknown_00;
        int unknown_04;
    } header;
    std::vector<MaterialMesh, GameAllocator<MaterialMesh> > materials;
    std::vector<PackedPosition, GameAllocator<PackedPosition> > positions;
    int unknown_20;
};

PhysicMesh &PhysicMesh::operator=(const PhysicMesh &other)
{
    header = other.header;
    materials = other.materials;
    positions = other.positions;
    unknown_20 = other.unknown_20;
    return *this;
}
