// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; member names are inferred.
#define GAME_VECTOR_COPY
#include "../core/LibraryContainers.h"

// A neighbouring triangle or edge; only the member sizes are known.
struct Neighbor {
    struct Reference {
        Reference(const Reference &other) : value(other.value) {}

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

class MaterialMesh {
public:
    MaterialMesh(const MaterialMesh &other);

private:
    std::vector<Neighbor, GameAllocator<Neighbor> > neighbors;
    std::vector<unsigned short, GameAllocator<unsigned short> > indices;
    bool unknown_18;
};

MaterialMesh::MaterialMesh(const MaterialMesh &other)
    : neighbors(other.neighbors), indices(other.indices), unknown_18(other.unknown_18)
{
}
