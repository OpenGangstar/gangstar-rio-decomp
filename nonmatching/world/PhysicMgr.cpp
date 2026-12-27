// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// PhysicMgr::~PhysicMgr at 0x413448: 10 of 75 words differ, all by the registers r8 and sl,
// which hold the object and the end of the meshes the other way round.
void operator delete(void *) throw();
void CustomFree(void *memory, int pool);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

// The parts of the C++ library that are used here. Names of types are fixed by
// retail symbols.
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

// The storage of a vector, released after the elements are destroyed.
template <class T, class Allocator>
struct _Vector_base {
    ~_Vector_base()
    {
        if (first)
            Allocator().deallocate(first, 0);
    }

    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator>
class vector : private _Vector_base<T, Allocator> {
    using _Vector_base<T, Allocator>::first;
    using _Vector_base<T, Allocator>::last;

public:
    ~vector() { destroy(first, last); }

private:
    static void destroy(T *item, T *end)
    {
        if (!__has_trivial_destructor(T)) {
            for (; item != end; ++item)
                item->~T();
        }
    }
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
    __attribute__((used)) ~PhysicMgr() {}
    void load();

private:
    std::vector<PhysicZone, GameAllocator<PhysicZone> > zones;
    std::vector<PhysicMesh, GameAllocator<PhysicMesh> > meshes;
    int unknown_18[2];
    std::vector<TriangleUID, GameAllocator<TriangleUID> > triangles;
    std::vector<int, GameAllocator<int> > unknown_2c;
};

void PhysicMgr::load()
{
}
