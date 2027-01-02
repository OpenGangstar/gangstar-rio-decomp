// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The destructor of PhysicMgr. Retail has it only as an inline function that one object uses.
#include "../core/LibraryContainers.h"

void operator delete(void *) throw();
namespace std {
template <class T> class allocator;

template <class T, class Allocator = allocator<T> >
class list {
    struct Node {
        Node *next;
        Node *previous;
    };

public:
    ~list()
    {
        for (Node *node = head.next; node != &head;) {
            Node *const next = node->next;
            operator delete(node);
            node = next;
        }
    }

private:
    Node head;
};

}

// Partial views. The fields follow their use in the retail loader.
struct TriangleUID {
    unsigned short room;
    unsigned short mesh;
    unsigned short triangle;
};

struct PackedPosition {
    short X, Y, Z;
};

struct Neighbor {
    int unknown_00[3];
    PackedPosition unknown_0c;
    unsigned char lanes; // the number of lanes is in the upper two bits
    unsigned char unknown_13;
    float unknown_14;
    float unknown_18;
    unsigned short unknown_1c;
};

class MaterialMesh {
    std::vector<Neighbor, GameAllocator<Neighbor> > neighbors;
    std::vector<unsigned short, GameAllocator<unsigned short> > unknown_0c;
    bool unknown_18;
};

class PhysicMesh {
    int unknown_00[2];
    std::vector<MaterialMesh, GameAllocator<MaterialMesh> > materials;
    std::vector<PackedPosition, GameAllocator<PackedPosition> > positions;
    int unknown_20;
};

struct PhysicZone {
    std::list<int> unknown_00;
    float unknown_08[3]; // a position
    float unknown_14;
};

class PhysicMgr {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) ~PhysicMgr() {}

private:
    std::vector<PhysicZone, GameAllocator<PhysicZone> > zones;
    std::vector<PhysicMesh, GameAllocator<PhysicMesh> > meshes;
    int unknown_18[2];
    std::vector<TriangleUID, GameAllocator<TriangleUID> > triangles;
    std::vector<int, GameAllocator<int> > unknown_2c;
};
