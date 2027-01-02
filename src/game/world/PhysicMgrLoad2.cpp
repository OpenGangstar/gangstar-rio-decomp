// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// PhysicMgr::load2() reads the collision meshes, their triangle lists and the serialised tree of triangles.
// Partial views. Members named unknown_ have no confirmed use, and most of the other member names are inferred.
// What the exact code depends on:
// - Some lookups go through begin() plus an index, in elementAt() and getNeighbor(), and others through operator[]. The names of both
//   helpers are inferred. The two ways release different numbers of GCC's value names, and later passes use these numbers again.
//   They decide the order of the operands in several compares and the registers of the triangle loop. The lookup of z in the
//   loop over the positions was the last one of these: it moves only the compare at +0x0fe4.
// - The counts are read as int, and triangleCount is signed.
// - The explicit instances and the `extern template` declarations are stand-ins for the other users of these functions in the
//   original file. The address of the shared copy in retail stands at each of them.
#define GAME_VECTOR_FILL
#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
int printf(const char *format, ...);
void *memset(void *memory, int value, size_t count);
}
void operator delete(void *memory) throw();

namespace glitch {
namespace io {
class IReadFile {
public:
    virtual ~IReadFile();
    virtual void unknown_08();
    virtual int read(void *buffer, unsigned int size);
};
} // namespace io
namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};
} // namespace core
} // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

namespace boost {
template <class T> class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
} // namespace boost

typedef boost::intrusive_ptr<glitch::io::IReadFile> ReadFilePtr;

namespace std {
template <class T>
class list {
    struct Node {
        Node *next;
        Node *previous;
    };

public:
    list()
    {
        head.next = &head;
        head.previous = &head;
    }
    ~list()
    {
        for (Node *node = head.next; node != &head;) {
            Node *const next = node->next;
            ::operator delete(node);
            node = next;
        }
    }

private:
    Node head;
};
} // namespace std

class TriangleUID;
struct KDTreeNode;
struct Neighbor;
struct PackedPosition;

class TriangleUID {
public:
    TriangleUID() : value(-1) {}
    TriangleUID(const TriangleUID &other) : value(other.value) {}

    int value;
};

struct PackedPosition {
    PackedPosition() : x(0), y(0), z(0) {}

    short x, y, z;
};

// The triangles of one material layer refer to their neighbours by index.
struct Neighbor {
    Neighbor() : lanes(0) {}

    TriangleUID triangles[3];
    unsigned short unknown_0c[3];
    unsigned char lanes;
    int flagIndex;
    int firstTriangle;
    unsigned short triangleCount;
};

class MaterialMesh {
public:
    Neighbor &getNeighbor(int index)
    {
        return *(neighbors.begin() + index);
    }

    std::vector<Neighbor> neighbors;
    std::vector<unsigned short> unknown_0c;
    bool hasLanes;
};

class PhysicMesh {
public:
    char unknown_00[8];
    std::vector<MaterialMesh> materials;
    std::vector<PackedPosition> positions;
    int unknown_20;
};

class Intersection {
public:
    std::list<int> unknown_00;
    vector3df position;
    float radius;
};

struct NeighborsFlag {
    unsigned short value;
};

class PhysicMgr {
public:
    void load2(ReadFilePtr &file);

private:
    std::vector<Intersection> intersections;
    std::vector<PhysicMesh> meshes;
    int unknown_18[2];
    std::vector<TriangleUID> triangles;
    std::vector<NeighborsFlag> neighborsFlags;
};

struct KDTreeNode {
    unsigned char isInner : 1;
    unsigned char axis : 7;
    float split;
    union {
        KDTreeNode *left;
        unsigned int firstTriangle;
    };
    union {
        KDTreeNode *right;
        unsigned short triangleCount;
    };
};

class PhysicAttributes {
public:
    static KDTreeNode *s_KDTree;
    static std::vector<TriangleUID> s_kdTreeTriangles;
};

extern std::vector<KDTreeNode> s_serialisedKDTree;

namespace std {
// Stand-in: retail calls its shared copy at 0x40c3c4, so this one is only declared.
template <>
size_t vector<unsigned short>::_M_check_len(size_t count, const char *message) const;
// Stand-in: a second user of resize() makes GCC call _M_check_len() for this vector, as retail does (0x40c3c4).
template void vector<unsigned short>::resize(size_t, unsigned short);
// Stand-in: retail has this copy at 0x405dfc. It is a second user of _M_check_len() (0x40e1cc), which one of the two lists calls.
template void vector<TriangleUID>::_M_insert_aux(iterator, const TriangleUID &);

// Stand-in: retail shares this copy of size() at 0x452ed4.
template size_t vector<unsigned short>::size() const;
// Stand-ins: load2() calls the shared copies of these in retail, at the addresses given.
extern template void vector<PhysicMesh>::_M_fill_insert(iterator, size_t, const PhysicMesh &); // 0x40c908
extern template void vector<Intersection>::_M_fill_insert(iterator, size_t, const Intersection &); // 0x40cd8c
extern template void vector<MaterialMesh>::_M_fill_insert(iterator, size_t, const MaterialMesh &); // 0x40d3b4
extern template void vector<Neighbor>::_M_fill_insert(iterator, size_t, const Neighbor &); // 0x40d780
// Stand-in on an inferred helper: retail expanded this insert() late, after the block frequencies were set. Its body is the
// one that the library gives every vector, and it is expanded here, so no shared copy is called.
extern template void vector<KDTreeNode>::insert(iterator, size_t, const KDTreeNode &);
extern template void vector<PackedPosition>::_M_fill_insert(iterator, size_t, const PackedPosition &); // 0x40ddd0
} // namespace std

template <class T>
static inline T readValue(ReadFilePtr &file)
{
    T value;
    file->read(&value, sizeof(T));
    return value;
}

static inline void readData(ReadFilePtr &file, void *buffer, unsigned int size)
{
    file->read(buffer, size);
}

template <class T>
static inline void readArray(ReadFilePtr &file, T *items, unsigned int count)
{
    file->read(items, count * sizeof(T));
}

template <class T>
static inline T &elementAt(std::vector<T> &items, size_t index)
{
    return *(items.begin() + index);
}

void PhysicMgr::load2(ReadFilePtr &file)
{
    meshes.resize(readValue<int>(file));
    const unsigned int triangleTotal = readValue<int>(file);
    triangles.reserve(triangleTotal);
    intersections.resize(readValue<unsigned short>(file));
    for (int i = 0; i < intersections.size(); ++i)
        intersections[i].position = readValue<vector3df>(file);
    for (int i = 0; i < intersections.size(); ++i)
        intersections[i].radius = readValue<float>(file);
    int triangleCount = 0;
    for (int i = 0; i < meshes.size(); ++i) {
        PhysicMesh &mesh = elementAt(meshes, i);
        mesh.materials.resize(readValue<int>(file));
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = mesh.materials[j];
            material.neighbors.resize(readValue<unsigned short>(file));
        }
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = mesh.materials[j];
            for (int k = 0; k < material.neighbors.size(); ++k)
                readData(file, material.getNeighbor(k).triangles, sizeof(material.getNeighbor(k).triangles));
            for (int k = 0; k < material.neighbors.size(); ++k) {
                material.getNeighbor(k).flagIndex = triangleCount;
                readData(file, &elementAt(neighborsFlags, triangleCount++), sizeof(NeighborsFlag));
            }
        }
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = mesh.materials[j];
            material.hasLanes = readValue<char>(file) != 0;
            if (material.hasLanes) {
                for (int k = 0; k < material.neighbors.size(); ++k)
                    readData(file, &material.getNeighbor(k).lanes, sizeof(material.getNeighbor(k).lanes));
            }
        }
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = mesh.materials[j];
            if (readValue<char>(file) != 0) {
                material.unknown_0c.resize(material.neighbors.size());
                readData(file, &material.unknown_0c[0], material.neighbors.size() * sizeof(unsigned short));
            }
        }
        readValue<unsigned int>(file);
        readData(file, mesh.unknown_00, sizeof(mesh.unknown_00));
        readValue<unsigned int>(file);
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = mesh.materials[j];
            for (int k = 0; k < material.neighbors.size(); ++k) {
                Neighbor &neighbor = material.getNeighbor(k);
                neighbor.firstTriangle = triangles.size();
                readData(file, &neighbor.triangleCount, sizeof(neighbor.triangleCount));
                triangles.resize(triangles.size() + neighbor.triangleCount);
                if (neighbor.triangleCount != 0)
                    readArray(file, &triangles[neighbor.firstTriangle], neighbor.triangleCount);
            }
        }
        readValue<unsigned int>(file);
        mesh.positions.resize(readValue<unsigned short>(file));
        for (int j = 0; j < mesh.positions.size(); ++j) {
            readData(file, &mesh.positions[j].x, sizeof(short));
            readData(file, &mesh.positions[j].y, sizeof(short));
            readData(file, &elementAt(mesh.positions, j).z, sizeof(short));
        }
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = mesh.materials[j];
            for (int k = 0; k < material.neighbors.size(); ++k)
                readData(file, material.getNeighbor(k).unknown_0c, sizeof(material.getNeighbor(k).unknown_0c));
        }
    }
    printf("numTri %d\n", triangleCount);

    const unsigned int nodeCount = readValue<int>(file);
    s_serialisedKDTree.resize(nodeCount);
    PhysicAttributes::s_kdTreeTriangles.reserve(readValue<int>(file));
    for (unsigned int i = 0; i < nodeCount; ++i) {
        KDTreeNode &node = elementAt(s_serialisedKDTree, i);
        node.left = 0;
        node.right = 0;
        node.axis = readValue<unsigned char>(file);
        readData(file, &node.split, sizeof(node.split));
        const unsigned char isLeft = readValue<unsigned char>(file);
        const unsigned int parent = readValue<unsigned int>(file);
        const unsigned short count = readValue<unsigned short>(file);
        node.firstTriangle = -1;
        if (count != 0) {
            node.firstTriangle = PhysicAttributes::s_kdTreeTriangles.size();
            node.triangleCount = count;
            PhysicAttributes::s_kdTreeTriangles.resize(PhysicAttributes::s_kdTreeTriangles.size() + count);
            if (node.triangleCount != 0)
                readArray(file, &elementAt(PhysicAttributes::s_kdTreeTriangles, node.firstTriangle), count);
        }
        if (parent != -1) {
            KDTreeNode &parentNode = elementAt(s_serialisedKDTree, parent);
            parentNode.isInner = true;
            if (isLeft)
                parentNode.left = &node;
            else
                parentNode.right = &node;
        }
    }
    PhysicAttributes::s_KDTree = &s_serialisedKDTree[0];
}
