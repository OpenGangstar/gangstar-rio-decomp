// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Not matching: 8,508 of 8,516 bytes. In the loop that reads the triangle lists retail keeps the start of the
// materials in two registers and copies one to the other for each step; here GCC uses one register, which removes
// two instructions (first difference at +0xd58). Everything after it is the same code at other addresses, apart from
// the operand order of some unsigned loop comparisons.
// GCC inlines vector::_M_check_len() for the triangle list and calls it for the other two vectors only when the
// file also holds another user of it, hence the explicit instantiations.
// Sections: 0x0000 to 0x0d2b exact; 0x0d2c to 0x109b (triangle lists) different, 8 bytes short; 0x109c to 0x144b
// same shape, moved blocks; 0x144c to 0x1a1b (nodes) same shape, other registers; the rest (cold blocks) same
// blocks in another order. Unsigned indexes in any one of the 15 loops, and leaving out the library's destroy
// loop for any set of the element types, are all further from retail.
// Round 9, three attempts: an explicit instance of vector<unsigned short>::size(), which retail shares, brings the code
// closer (616 instead of 670 differing lines of the listing). The shared size() of the other vectors and the shared
// destructors change nothing. 44 forms of the triangle loop (unsigned indexes, without the two references, with a
// named count, a pointer or a reference to the vector) and 13 forms of the other material loops are further away. In
// retail the loop has one register for the start that size() read and a copy of it for operator[].
// Round 10, one attempt: 23 forms of the read helpers, the triangle loop's inner statements and the surrounding loops. None is
// closer; readArray through readData gives the number of instructions of retail, but not the copied register.
// Round 11, two attempts: in retail the copy constructors of PhysicMesh and MaterialMesh stand directly before this function
// and PhysicAttributes::LoadArrays directly after it. With the constructors in this file the explicit instance of
// vector<unsigned short>::size() is not needed any more, so they are its real users. They do not bring the copied
// register, and neither do 37 forms with accessors for the materials and the neighbours (all the same code).
// Round 13, five attempts (37, 35, 45, 29 and 47 variants), no gain. The cause of the copied register is known: after
// vector::size() and operator[] the start of the materials has two PHI nodes at the loop's head. Leaving SSA form, GCC
// joins the first load with one of them; here it takes the one for operator[], so both copies go the same way and copy
// propagation removes them. In retail the load is joined with the other one. Both choices cost the same, and the smaller
// SSA version number seems to win, so statements elsewhere shift the choice. One form shows it: with the triangle count
// read by readValue() and the resize inside the test of the count, the head of the loop is retail's, but GCC inlines
// more and the listing has 40 instructions too many. 17 other spellings, alone and combined, leave this loop as it is.
// Round 14, four attempts, no gain: extern template on size() and operator[] of each vector (37 forms) and on resize(),
// _M_fill_insert() and operator-> (45); the test at the head of each loop and of several (48); whole loops in helpers,
// expanded early or late (48, of which 16 did not compile: the flags are a vector, not a pointer, so a helper for the
// loop over neighborsFlags is still untried). Nearly all give the same code.
// Round 15, one attempt, no gain: the loop over neighborsFlags in a helper, alone and with each other loop, expanded early or
// late (30 forms, 28 compiled). The function has no operator new and no test of a pointer as a condition.
// Round 21, six attempts (281 forms; 16 did not compile, and attempts 4 to 6 were first sorted by SSA version, so only part
// of their forms was scored against retail). The cause is now exact. The start of the materials has two PHI nodes at
// the head of the triangle loop, one from loop header copying and one from PRE. The load joins the one with the smaller
// version, and retail needs that to be PRE's. PRE takes its versions from the list of freed names, which here runs out
// just before this loop (versions 244 and 2659). Of 216 forms looked at, only two fulfil the condition (1909 and
// 938): an int node index compared with s_serialisedKDTree.size(), together with two lookups of the parent node. They
// make +0x0c80 to +0x1130 exact (1810 instructions instead of 1754), but their node loop is not retail's. Needed is a form
// that raises the version of the header copy to about 1900 and keeps the node loop. &*begin() at the end is
// slightly closer than &[0].
// Round 22, two sections with six attempts each (563 forms; all were sorted by SSA version, and those that fulfil the
// condition were scored, in most attempts with others). 8,532 bytes, 1869 of 2007 instructions equal instead of 1757. The triangle lists (+0x0c80
// to +0x112f) are now exact and the node loop keeps its shape. What did it, always together:
// - PRE's version falls to about 910 when a few more names are freed: triangleCount and parent are unsigned and
//   node.split is read by readValue<float>(). The last one costs four instructions that retail does not have, so another source
//   of freed names is still to be found.
// - The version of the header copy rises to about 1950 when the loop over neighborsFlags is a function that is called once
//   and takes the counter by reference. Its name is inferred. By value with a result, the version stays at 230.
// "if (nodeCount != 0)" in front of the node loop, as do-while or for, raises it too (1899 to 2147), but changes the code of the node
// loop (56 instead of 80 instructions of 98 equal). Helpers for the parts of the node loop and conversions in its test do not.
// Sections: exact up to +0x04af and +0x0640 to +0x112f, apart from one compare after +0x07d0; +0x04b0 to +0x063f (head of the loop over
// meshes) 64 of 84, registers and the order of some stores; from +0x12c0 the registers of the node list's resize() and node loop, then cold blocks.
// The compares with exchanged operands (one each after +0x07d0, +0x1130 and +0x12c0) have the same cause: for two SSA names GCC puts the smaller
// version first. Writing size() > i, or a counter that is unsigned, does not change them or changes more.
// Round 23, six attempts (286 forms, 8 did not compile; in one attempt the forms were first sorted by SSA version).
// 8,528 bytes, 1871 of 2007 instructions equal. The fitted read of node.split is gone, and with it its four instructions: the
// names that PRE needs are freed when the node and its parent are looked up through begin() plus index, in a small
// inline function (elementAt, name inferred). The whole loop over the materials now stands in readNeighborFlags, which
// makes one more compare equal.
// +0x04b0 to +0x063f, five of six attempts: retail sets the index of the meshes to 0 in r2 and stores both counters from it; here
// the triangle counter is set first, in r9, and the index is a copy. Leaving SSA form, GCC writes the zeros in
// falling order of their PHI versions, and the counter has the largest one (about 1285 against 455 and 460). With
// meshes.begin() + i the index comes first, but it then has a second register. An unsigned index, other places for
// the two declarations, a pointer instead of the reference, and helpers for one flag or one material do not help. A signed
// triangleCount makes the compare after +0x07d0 equal, but PRE's version is then too large in all 48 forms tried.
// Still open behind it: the fill loop in resize() of the node list, which retail does not rotate.
// Round 24, one section with six attempts (288 forms), the resize() of the node list. 8,524 bytes, 1934 of 2007 instructions
// equal instead of 1871; +0x15e0, +0x1770, +0x1c20 and +0x1db0 are exact now. _M_fill_insert() has its own form for KDTreeNode: the
// fill of free room addresses the nodes by an index from the start of the room. With a moving pointer GCC sinks the step into
// the loop's latch, and the registers of the whole node loop change. elementAt() is used for the flags too, which releases the
// names that PRE needs.
// Left there: retail counts down (mov ip, r7; subs ip) and advances the address; here the index counts up, two instructions
// more. With a counter that goes down beside the index (for (size_t i = 0; left > 0; --left, ++i)) this loop is retail's and
// +0x1450 has 99 of 100, but loop header copying then finds two released names more, its PHI gets version 195
// instead of 1954, and the triangle lists are lost (1795). No choice of other names brought that back in 96 forms.
// Needed: that loop, and two names fewer released before loop header copying.
// Round 25: 8,516 of 8,516 bytes, 1973 of 2007 instructions equal. All instructions are there; 34 have exchanged operands or stand in
// another place. Differing instructions for each section of 0x190 bytes (100 instructions, the last one 48):
//   +0x0000 0   +0x0190 0   +0x0320 0   +0x04b0 0   +0x0640 0   +0x07d0 2   +0x0960 0   +0x0af0 0   +0x0c80 0   +0x0e10 0   +0x0fa0 1
//   +0x1130 2   +0x12c0 2   +0x1450 0   +0x15e0 0   +0x1770 1   +0x1900 3   +0x1a90 13  +0x1c20 0   +0x1db0 0   +0x1f40 10
// +0x1450, one attempt (16 forms), exact now. The value range pass gives each variable of a loop two more names. Counter and index
// together are two variables, and the two names shift the list before loop header copying, hence version 195. With the counter
// alone (room + (number - left)) the loop still counts down and the version stays at 1955.
// +0x04b0, one attempt (40 forms), exact now, and with it the size. The index comes before the triangle counter only if the
// counter has no address, so the loop over neighborsFlags stands in load2() itself, not in a function that takes it by reference.
// Elements looked up by elementAt() with an unsigned index release the names that PRE needs.
// The other sections as one group, six attempts (269 forms):
// - The counts are read as int. That puts nodeCount before the index in the compare at the end of the node loop (+0x15bc),
//   because the conversion keeps nodeCount as a name of its own.
// - &[0] in place of &*begin() at the end gives the registers of the last block.
// - A signed triangleCount makes the compare at +0x0850 equal, but loses the triangle lists in all forms tried.
// Left are five compares with exchanged operands (+0x0850, +0x0fe4, +0x1250, +0x13bc, +0x18b8). At +0x0850, +0x1250 and +0x13bc the
// name of the converted index comes from the induction variable pass; at +0x0fe4 and +0x18b8 the PHI comes from loop header copying.
// Also left is the order of nine assert blocks. All have frequency 2, so the heap of the block order pass decides: retail has those
// of the node loop (branches at +0x1674, +0x1648, +0x1624, +0x15ec) before those of the mesh loop (+0x08c8, +0x0a3c, +0x0cc8, +0x0ca4).
// build/shared/blockheap.py replays our order exactly and finds no single changed frequency (of those below 400) that gives retail's; two do, for
// example 3 in place of 2 for the block before the node loop and 15 in place of 18 for an assert of the positions loop.
// Inert: get() in operator->, elementAt() for positions, types of isLeft and count. Worse: the other branches of
// _M_fill_insert() left out, an early return in _M_check_len(), readArray() through readData().
// Round 26: 8,516 of 8,516 bytes, 2006 of 2007 instructions equal. Only the compare at +0x0fe4 is left, with exchanged operands. The
// section table is now 0 everywhere except +0x0fa0, which has 1.
// Order of the nine assert blocks, solved in three attempts (52 forms). The replay of the block order names two blocks: the one before
// the node loop (it reads the size for s_kdTreeTriangles.reserve() and starts at the null test of operator->; frequency 2, needed 3 or 4)
// and an assert behind the null test of operator-> for y or z in the positions loop (frequency 18, needed 9 to 15). What solved it is
// another change: insert() of the node list is expanded late, after the block frequencies are set. That leaves the 18 as it is
// and changes the weights of the blocks of the node list's resize(). The `extern template` below does it.
// Inert or worse: late helpers for readValue(), readData(), readArray(), elementAt(), size(), operator[] and begin(), late insert(),
// resize() and _M_erase_at_end() of the other vectors, and five tests in load2() written with an early `continue` or the other way round.
// The five compares, six attempts (26, 49, 30, 16, 46 and 41 forms; the first one mixed several kinds of change):
// - +0x0850 needs a signed triangleCount. Its conversion for the address is then a statement of its own in the loop over the flags. The
//   induction variable pass removes it, and the loop before takes the released name, which is smaller than that of the size.
// - The signed counter releases fewer names for PRE. elementAt() with a size_t index, used for the materials too, gives them back.
// - +0x18b8 is equal without the own form of _M_fill_insert() for KDTreeNode from round 24. The library's form is used again.
// - Unsigned indexes in any of the 15 loops are worse.
// - +0x0fe4 (the second copy loop in resize() of the triangle list) depends on the number of names released by code after the triangle
//   loop. With elementAt() for the materials of the last loop it is the only difference; with elementAt() for the neighbours there as well
//   it becomes equal, but the compare at +0x0ed0 is then exchanged; with neither, both are. Other places do not change the two.
//   Untried: one or two names more from there, for example elementAt() in only one or two of the three reads of the positions.
// Round 27, six attempts (14, 30, 29, 14, 40 and 48 forms, 4 did not compile), still 2006 of 2007: only the operands at +0x0fe4.
// The list of released names is now modelled: names released by copy propagation stand in block order, the last block of the code on top.
// Loop header copying takes them for the triangle list's copy loops in this order: memory, memory, memory, start at the loop, start at the
// exit, finish at the loop, memory. The start at the exit must be below 1119 (+0x0fe4), and of the two at the loop at most one may be above
// 1227 (+0x0ed0). The model explains every form of rounds 26 and 27 that was compared with it.
// - elementAt() in one, two or three reads of the positions: these names lie deeper than the two compares, so they only move the version of
//   the size at the head of the materials loop, and the triangle lists are lost for most counts.
// - Named or late assigned counts, for the positions, the nodes and the triangle list: no change.
// - Members getMaterial() and getNeighbor() around operator[] or elementAt(): one more level of inlining releases no more names. The
//   iterator with an int index releases one name less than operator[]; with a size_t index, one more.
// - With both members as begin() + index and elementAt() for intersections and meshes, +0x0fe4 is one name away from its value.
// - The same with each of the eight skipped words read by readData() into a local of its own block: +0x0fe4 and +0x0ed0 are both equal,
//   but +0x18b8 is then exchanged (2006 again). Only the fourth or only the eighth word read this way leaves +0x0fe4 exchanged.
//   Untried, and the next step: two to seven of the eight words, above all those that stand behind the read of unknown_0c.
// - Locals for the two flags do not help; locals declared outside the loops, or for the number of positions, change the stack frame.
#define GAME_VECTOR_FILL
#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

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
    std::vector<Neighbor> neighbors;
    std::vector<unsigned short> unknown_0c;
    bool hasLanes;
};

class PhysicMesh {
public:
    PhysicMesh() {}
    PhysicMesh(const PhysicMesh &other);

    char unknown_00[8];
    std::vector<MaterialMesh> materials;
    std::vector<PackedPosition> positions;
    int unknown_20;
};

class Intersection {
public:
    Intersection() {}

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

// Retail calls a local copy of vector::size() for this one vector, at 0x41ec60. The name is inferred.
static __attribute__((noinline)) size_t getNodeCount()
{
    return s_serialisedKDTree.inlineSize();
}

namespace std {
template <>
inline size_t vector<KDTreeNode>::size() const
{
    return getNodeCount();
}

template <>
inline void vector<KDTreeNode>::resize(size_t count, KDTreeNode value)
{
    if (count < inlineSize())
        _M_erase_at_end(this->_M_impl._M_start + count);
    else
        insert(end(), count - inlineSize(), value);
}

template <>
size_t vector<unsigned short>::_M_check_len(size_t count, const char *message) const;
template void vector<unsigned short>::resize(size_t, unsigned short);
template void vector<TriangleUID>::_M_insert_aux(iterator, const TriangleUID &);

// Retail shares this copy of size() at 0x452ed4.
template size_t vector<unsigned short>::size() const;
extern template void vector<PhysicMesh>::_M_fill_insert(iterator, size_t, const PhysicMesh &);
extern template void vector<Intersection>::_M_fill_insert(iterator, size_t, const Intersection &);
extern template void vector<MaterialMesh>::_M_fill_insert(iterator, size_t, const MaterialMesh &);
extern template void vector<Neighbor>::_M_fill_insert(iterator, size_t, const Neighbor &);
// Stand-in on an inferred helper: retail expanded this insert() late, after the block frequencies were set. Its body is the
// one that the library gives every vector, and it is expanded here, so no shared copy is called.
extern template void vector<KDTreeNode>::insert(iterator, size_t, const KDTreeNode &);
extern template void vector<PackedPosition>::_M_fill_insert(iterator, size_t, const PackedPosition &);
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
        PhysicMesh &mesh = meshes[i];
        mesh.materials.resize(readValue<int>(file));
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = elementAt(mesh.materials, j);
            material.neighbors.resize(readValue<unsigned short>(file));
        }
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = elementAt(mesh.materials, j);
            for (int k = 0; k < material.neighbors.size(); ++k)
                readData(file, material.neighbors[k].triangles, sizeof(material.neighbors[k].triangles));
            for (int k = 0; k < material.neighbors.size(); ++k) {
                material.neighbors[k].flagIndex = triangleCount;
                readData(file, &elementAt(neighborsFlags, triangleCount++), sizeof(NeighborsFlag));
            }
        }
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = elementAt(mesh.materials, j);
            material.hasLanes = readValue<char>(file) != 0;
            if (material.hasLanes) {
                for (int k = 0; k < material.neighbors.size(); ++k)
                    readData(file, &material.neighbors[k].lanes, sizeof(material.neighbors[k].lanes));
            }
        }
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = elementAt(mesh.materials, j);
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
            MaterialMesh &material = elementAt(mesh.materials, j);
            for (int k = 0; k < material.neighbors.size(); ++k) {
                Neighbor &neighbor = material.neighbors[k];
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
            readData(file, &mesh.positions[j].z, sizeof(short));
        }
        readValue<unsigned int>(file);
        for (int j = 0; j < mesh.materials.size(); ++j) {
            MaterialMesh &material = elementAt(mesh.materials, j);
            for (int k = 0; k < material.neighbors.size(); ++k)
                readData(file, material.neighbors[k].unknown_0c, sizeof(material.neighbors[k].unknown_0c));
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
