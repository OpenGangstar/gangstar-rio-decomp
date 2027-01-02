#ifndef GANGSTAR_RIO_CHARACTERS_PHYSICATTRIBUTES_H
#define GANGSTAR_RIO_CHARACTERS_PHYSICATTRIBUTES_H

#include <stddef.h>

// Partial layouts. Names without a retail symbol follow the Miami Vindication reconstruction or their use.

void *CustomAlloc(unsigned int size, const char *file, int line, int category);
void CustomFree(void *memory, int category);
extern "C" float fmodf(float value, float divisor);
extern "C" float sinf(float value);
extern "C" long lrand48();

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}
inline void *operator new[](size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

inline void *operator new(size_t, void *memory) throw() { return memory; }

#ifdef PHYSIC_LIBRARY_LIST
void *CustomAlloc(unsigned int size);
template <class T> class GameAllocator {
public:
    template <class U> struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    template <class U> GameAllocator(const GameAllocator<U> &) throw() {}
    ~GameAllocator() throw() {}

    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};
#else
template <class T> class GameAllocator {};
#endif

template <class T> inline void deleteArray(T *&array)
{
    delete[] array;
    array = 0;
}

namespace __gnu_cxx {
template <class Iterator, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    const Iterator &base() const { return current; }

private:
    Iterator current;
};
template <class Iterator, class Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() != b.base();
}
} // namespace __gnu_cxx

namespace std {
// The parts of the library containers that this class uses.
template <class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), limit(0) {}
#ifdef PHYSIC_LIBRARY_VECTOR
    vector(const vector &other);
#endif
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }

    unsigned int size() const { return finish - start; }
    T &operator[](unsigned int index) { return start[index]; }
    const T &operator[](unsigned int index) const { return start[index]; }
    __gnu_cxx::__normal_iterator<T *, vector> begin() { return __gnu_cxx::__normal_iterator<T *, vector>(start); }
    __gnu_cxx::__normal_iterator<T *, vector> end() { return __gnu_cxx::__normal_iterator<T *, vector>(finish); }
    void clear() { finish = start; }
#ifdef PHYSIC_LIBRARY_LIST
    void resize(unsigned int count, T value = T()) __attribute__((noinline));
    void insert(__gnu_cxx::__normal_iterator<T *, vector> position, const T &value)
    {
        if (finish != limit && position.base() == finish) {
            new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(position, value);
        }
    }
#endif
    void swap(vector &other)
    {
        swapPointer(start, other.start);
        swapPointer(finish, other.finish);
        swapPointer(limit, other.limit);
    }
#ifdef PHYSIC_LIBRARY_VECTOR
    void push_back(const T &value);
#else
    void push_back(const T &value)
    {
#ifdef PHYSIC_LIBRARY_LIST
        if (finish != limit) {
#else
        if (__builtin_expect(finish != limit, 1)) {
#endif
            new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(__gnu_cxx::__normal_iterator<T *, vector>(finish), value);
        }
    }
#endif

private:
    static void swapPointer(T *&a, T *&b)
    {
        T *const value = a;
        a = b;
        b = value;
    }
    size_t _M_check_len(size_t count, const char *message) const;
    void _M_insert_aux(__gnu_cxx::__normal_iterator<T *, vector> position, const T &value);

    T *start;
    T *finish;
    T *limit;
};

#ifdef PHYSIC_LIBRARY_LIST
// The list of GCC 4.4, for functions that change lists.
struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position);
    void unhook();
};
template <class T> struct _List_node : public _List_node_base {
    T value;
};
template <class T> struct _List_iterator {
    typedef T *pointer;
    typedef T &reference;

    _List_iterator() : node(0) {}
    explicit _List_iterator(_List_node_base *node) : node(node) {}
    T &operator*() const { return static_cast<_List_node<T> *>(node)->value; }
    T *operator->() const { return &static_cast<_List_node<T> *>(node)->value; }
    _List_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    _List_iterator &operator--()
    {
        node = node->previous;
        return *this;
    }
    bool operator==(const _List_iterator &other) const { return node == other.node; }
    bool operator!=(const _List_iterator &other) const { return node != other.node; }

    _List_node_base *node;
};
template <class Iterator> class reverse_iterator {
public:
    reverse_iterator() : current() {}
    explicit reverse_iterator(Iterator iterator) : current(iterator) {}
    reverse_iterator(const reverse_iterator &other) : current(other.current) {}
    Iterator base() const { return current; }
    typename Iterator::reference operator*() const
    {
        Iterator previous = current;
        return *--previous;
    }
    typename Iterator::pointer operator->() const { return &operator*(); }

protected:
    Iterator current;
};
template <class Iterator> inline bool operator==(const reverse_iterator<Iterator> &a, const reverse_iterator<Iterator> &b)
{
    return a.base() == b.base();
}
template <class Iterator> inline bool operator!=(const reverse_iterator<Iterator> &a, const reverse_iterator<Iterator> &b)
{
    return !(a == b);
}
template <class Iterator> inline int distance(Iterator first, Iterator last)
{
    int count = 0;
    while (first != last) {
        ++first;
        ++count;
    }
    return count;
}
template <class Iterator, class T> inline Iterator find(Iterator first, Iterator last, const T &value)
{
    while (first != last && !(*first == value))
        ++first;
    return first;
}
template <class T, class Allocator> class _List_base {
protected:
    typedef typename Allocator::template rebind<_List_node<T> >::other NodeAllocator;

    struct _List_impl : public NodeAllocator {
        _List_impl() : NodeAllocator(), header() {}

        _List_node_base header;
    };

    _List_base() : impl() { initialize(); }
    ~_List_base() { freeNodes(); }
    Allocator allocator() const { return Allocator(*static_cast<const NodeAllocator *>(&impl)); }
    _List_node<T> *getNode() { return impl.NodeAllocator::allocate(1); }
    void putNode(_List_node<T> *node) { impl.NodeAllocator::deallocate(node, 1); }
    void initialize()
    {
        impl.header.next = &impl.header;
        impl.header.previous = &impl.header;
    }
    void freeNodes()
    {
        _List_node<T> *current = static_cast<_List_node<T> *>(impl.header.next);
        while (current != &impl.header) {
            _List_node<T> *const removed = current;
            current = static_cast<_List_node<T> *>(current->next);
            allocator().destroy(&removed->value);
            putNode(removed);
        }
    }

    _List_impl impl;
};
template <class T, class Allocator> class list : protected _List_base<T, Allocator> {
    typedef _List_base<T, Allocator> Base;
    using Base::impl;

public:
    typedef _List_iterator<T> iterator;
    typedef std::reverse_iterator<iterator> reverse_iterator;

    list() : Base() {}
    iterator begin() { return iterator(impl.header.next); }
    iterator end() { return iterator(&impl.header); }
    reverse_iterator rbegin() { return reverse_iterator(end()); }
    reverse_iterator rend() { return reverse_iterator(begin()); }
    T &front() { return *begin(); }
    T &back()
    {
        iterator last = end();
        --last;
        return *last;
    }
    bool empty() const { return impl.header.next == &impl.header; }
    unsigned int size() const
    {
        return std::distance(_List_iterator<T>(impl.header.next),
                             _List_iterator<T>(const_cast<_List_node_base *>(&impl.header)));
    }
    void push_back(const T &value) { insertBefore(end(), value); }
    void push_front(const T &value) { insertBefore(begin(), value); }
    iterator erase(iterator position)
    {
        iterator following(position.node->next);
        eraseNode(position);
        return following;
    }
    void clear()
    {
        this->freeNodes();
        this->initialize();
    }

private:
    _List_node<T> *createNode(const T &value)
    {
        _List_node<T> *const node = this->getNode();
        this->allocator().construct(&node->value, value);
        return node;
    }
    void insertBefore(iterator position, const T &value)
    {
        _List_node<T> *const node = createNode(value);
        node->hook(position.node);
    }
    void eraseNode(iterator position)
    {
        position.node->unhook();
        _List_node<T> *const node = static_cast<_List_node<T> *>(position.node);
        this->allocator().destroy(&node->value);
        this->putNode(node);
    }
};
#else
template <class T> struct _List_node {
    _List_node *next;
    _List_node *previous;
    T value;
};
template <class T> struct _List_iterator {
    explicit _List_iterator(_List_node<T> *node) : node(node) {}
    T &operator*() const { return node->value; }
    T *operator->() const { return &node->value; }
    _List_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const _List_iterator &other) const { return node != other.node; }

    _List_node<T> *node;
};
template <class T, class Allocator> class list {
public:
    typedef _List_iterator<T> iterator;

    iterator begin() { return iterator(next); }
    iterator end() { return iterator(reinterpret_cast<_List_node<T> *>(this)); }

    _List_node<T> *next;
    _List_node<T> *previous;
};
#endif
} // namespace std

namespace glitch {
namespace core {
#ifdef PHYSIC_VECTOR_ARRAY
// The components in an array that every member indexes. This is probably the original declaration: every matching file that
// includes this header also matches with it. The names below stay the default until the drafts that use them are changed.
template <class T> class vector3d {
public:
    vector3d() { v[0] = 0; v[1] = 0; v[2] = 0; }
    vector3d(T x, T y, T z) { v[0] = x; v[1] = y; v[2] = z; }
    vector3d(const vector3d &other) { v[0] = other.v[0]; v[1] = other.v[1]; v[2] = other.v[2]; }
    vector3d &operator=(const vector3d &other)
    {
        v[0] = other.v[0];
        v[1] = other.v[1];
        v[2] = other.v[2];
        return *this;
    }
    vector3d &operator+=(const vector3d &other)
    {
        v[0] += other.v[0];
        v[1] += other.v[1];
        v[2] += other.v[2];
        return *this;
    }
#ifdef PHYSIC_VECTOR_OPERATORS_CALLED // Retail calls the shared copies in some functions.
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    vector3d operator*(T scale) const;
#else
    vector3d operator+(const vector3d &other) const 
    {
        vector3d result(*this);
        result += other;
        return result;
    }
    vector3d operator-(const vector3d &other) const { return vector3d(v[0] - other.v[0], v[1] - other.v[1], v[2] - other.v[2]); }
    vector3d operator*(T scale) const { return vector3d(v[0] * scale, v[1] * scale, v[2] * scale); }
#endif
    vector3d operator/(T scale) const;
#ifdef PHYSIC_CROSS_PRODUCT_CALLED
    vector3d crossProduct(const vector3d &other) const;
#else
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(v[1] * other.v[2] - v[2] * other.v[1], v[2] * other.v[0] - v[0] * other.v[2], v[0] * other.v[1] - v[1] * other.v[0]);
    }
#endif
    void set(T x, T y, T z)
    {
        v[0] = x;
        v[1] = y;
        v[2] = z;
    }
    bool operator==(const vector3d &other) const { return v[0] == other.v[0] && v[1] == other.v[1] && v[2] == other.v[2]; }
    T getLengthSQ() const { return v[0] * v[0] + v[1] * v[1] + v[2] * v[2]; }
    T dotProduct(const vector3d &other) const { return v[0] * other.v[0] + v[1] * other.v[1] + v[2] * other.v[2]; }
#ifdef PHYSIC_DISTANCE_INLINED
    T getDistanceFromSQ(const vector3d &other) const { return vector3d(v[0] - other.v[0], v[1] - other.v[1], v[2] - other.v[2]).getLengthSQ(); }
#else
    T getDistanceFromSQ(const vector3d &other) const;
#endif
    vector3d &normalize();

    T v[3];
};
#else
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
#ifdef PHYSIC_VECTOR_OPERATORS_CALLED // Retail calls the shared copies in some functions.
    vector3d operator+(const vector3d &other) const;
    vector3d operator-(const vector3d &other) const;
    vector3d operator*(T scale) const;
#else
    vector3d operator+(const vector3d &other) const 
    {
        vector3d result(*this);
        result += other;
        return result;
    }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
#endif
    vector3d operator/(T scale) const;
#ifdef PHYSIC_CROSS_PRODUCT_CALLED
    vector3d crossProduct(const vector3d &other) const;
#else
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(Y * other.Z - Z * other.Y, Z * other.X - X * other.Z, X * other.Y - Y * other.X);
    }
#endif
    void set(T x, T y, T z)
    {
        X = x;
        Y = y;
        Z = z;
    }
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
#ifdef PHYSIC_DISTANCE_INLINED
    T getDistanceFromSQ(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ(); }
#else
    T getDistanceFromSQ(const vector3d &other) const;
#endif
    vector3d &normalize();

    T X, Y, Z;
};
#endif

template <class T> class plane3d {
public:
    vector3d<T> Normal;
    T D;
};

template <class T> class aabbox3d {
public:
    aabbox3d() {}
    aabbox3d(const aabbox3d &other) : MinEdge(other.MinEdge), MaxEdge(other.MaxEdge) {}
    aabbox3d &operator=(const aabbox3d &other)
    {
        MinEdge = other.MinEdge;
        MaxEdge = other.MaxEdge;
        return *this;
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

template <class T> class line3d {
public:
    line3d(T xa, T ya, T za, T xb, T yb, T zb) : start(xa, ya, za), end(xb, yb, zb) {}
    line3d(const vector3d<T> &start, const vector3d<T> &end) : start(start), end(end) {}

    vector3d<T> start;
    vector3d<T> end;
};
} // namespace core

namespace scene {
class ISceneNode;

// Circular intrusive list; each node links through the member behind its vtable pointer.
struct ChildLink {
    ChildLink *next;
    ChildLink *previous;
};

class ISceneNode {
public:
    class ChildIterator {
    public:
        explicit ChildIterator(ChildLink *link) : link(link) {}
        ISceneNode *operator*() const
        {
            return link ? reinterpret_cast<ISceneNode *>(reinterpret_cast<char *>(link) - offsetof(ISceneNodeView, link)) : 0;
        }
        ChildIterator &operator++()
        {
            link = link->next;
            return *this;
        }
        bool operator!=(const ChildIterator &other) const { return link != other.link; }

    private:
        struct ISceneNodeView {
            void *vtable;
            ChildLink link;
        };
        ChildLink *link;
    };

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual int getID() const;

    ChildIterator childrenBegin() { return ChildIterator(children.next); }
    ChildIterator childrenEnd() { return ChildIterator(&children); }

private:
    ChildLink link;
    unsigned char unknown_member_0c[208];
    ChildLink children; // 0xdc
};
} // namespace scene
} // namespace glitch

typedef glitch::core::vector3d<float> vector3df;
typedef glitch::core::aabbox3d<float> aabbox3df;
typedef glitch::core::plane3d<float> plane3df;

struct HeightmapVertex {
    short x;
    short y;
    short z;
};

// Travel directions of a road triangle. The names of the four values are not known.
struct WrongWay {
    unsigned char unknown_0 : 2;
    unsigned char firstLaneCount : 2;
    unsigned char direction : 2;
    unsigned char secondLaneCount : 2;
    unsigned char unknown_1;
};

struct NeighborsFlag {
    unsigned short unknown_0 : 1;
    unsigned short unknown_1 : 1;
    unsigned short unknown_2 : 1;
    unsigned short unknown_3 : 2;
    unsigned short hasCollision : 1;
    unsigned short lastUsed : 10;
};

struct Neighbor;
typedef Neighbor HeightmapTriangle;
struct HeightmapLayer;
struct HeightmapSegment;

// Names one triangle of the height map. All bits set means no triangle.
class TriangleUID {
public:
    TriangleUID() : m_value(-1) {}
    TriangleUID(const TriangleUID &other) : m_value(other.m_value) {}
    // CreateStaticCollisions needs the triangle before the segment.
    TriangleUID(int segment, int layer, int triangle)
    {
        m_unknown_00 = 1;
        m_layer = layer;
        m_triangle = triangle;
        m_segment = segment;
    }
    TriangleUID &operator=(const TriangleUID &other)
    {
        m_value = other.m_value;
        return *this;
    }

    bool isIntersection() const;
    const WrongWay &getWrongWay() const;
    vector3df getHeightmapPosition(int corner) const;
    void getHeightmapPositions(vector3df &a, vector3df &b, vector3df &c) const;

    NeighborsFlag *getNeighborsFlag() const;

    int getValue() const { return m_value; }
    bool isValid() const { return m_value != -1; }
    bool isUnknown_00() const { return m_unknown_00; }
    bool operator==(const TriangleUID &other) const
    {
        return m_segment == other.m_segment && m_layer == other.m_layer && m_triangle == other.m_triangle;
    }
    int getLayerIndex() const { return m_layer; }
    int getSegmentIndex() const { return m_segment; }
    int getTriangleIndex() const { return m_triangle; }
    const HeightmapSegment &getSegment() const;
    const HeightmapLayer &getLayer() const;
    const HeightmapTriangle &getTriangle() const;
    NeighborsFlag *getFlags() const;

// Public because ComputeShortestPath compares the parts itself.
    union {
        int m_value;
        struct {
            unsigned short m_unknown_00 : 1;
            unsigned short m_triangle : 15;
            unsigned short m_layer : 3;
            unsigned short m_segment : 13;
        };
    };
};

// A triangle of the height map. The name comes from the vector members of retail.
struct Neighbor {
    TriangleUID neighbors[3];
    unsigned short vertices[3];
    WrongWay wrongWay;
    int neighborsFlag;
    int firstCornerNeighbor; // names inferred: the triangles that share a corner with this one
    unsigned short cornerNeighborCount;

    int getNeighborLayer(int index) const { return neighbors[index].getLayerIndex(); }
};

struct HeightmapLayer {
    std::vector<HeightmapTriangle, GameAllocator<HeightmapTriangle> > triangles;
    unsigned char unknown_0c[12];
    bool hasIntersections;
};

struct HeightmapSegment {
    unsigned char materials[8]; // the first one belongs to the main layer, the second one to crossings
    std::vector<HeightmapLayer, GameAllocator<HeightmapLayer> > layers;
    HeightmapVertex *vertices;
    int unknown_18[3];
};

struct PhysicMgr {
    unsigned char unknown_00[12];
    std::vector<HeightmapSegment, GameAllocator<HeightmapSegment> > segments;
    unsigned char unknown_18[8];
    TriangleUID *cornerNeighbors; // 0x20
    unsigned char unknown_24[8];
    NeighborsFlag *neighborsFlags;
};

extern PhysicMgr gPhysicMgr;

inline const HeightmapSegment &TriangleUID::getSegment() const { return gPhysicMgr.segments[m_segment]; }
inline const HeightmapLayer &TriangleUID::getLayer() const { return getSegment().layers[m_layer]; }
inline const HeightmapTriangle &TriangleUID::getTriangle() const { return getLayer().triangles[m_triangle]; }
inline NeighborsFlag *TriangleUID::getFlags() const { return &gPhysicMgr.neighborsFlags[getTriangle().neighborsFlag]; }

// A node of the path search; the names of the members after the triangle are inferred.
struct AStarNode {
    TriangleUID triangle;
    AStarNode *parent;
    float cost; // the way so far and the estimate of the rest
    float pathCost;
    unsigned short edge; // index of the neighbour that led here
    unsigned short depth;
    unsigned short turns;

    AStarNode(TriangleUID triangle, AStarNode *parent, float pathCost, float estimate, int edge, int depth,
              int turns)
        : triangle(triangle), parent(parent), cost(pathCost + estimate), pathCost(pathCost), edge(edge), depth(depth),
          turns(turns)
    {
    }
    explicit AStarNode(const TriangleUID &triangle) : triangle(triangle) {}
    AStarNode(const AStarNode &other)
        : triangle(other.triangle), parent(other.parent), cost(other.cost), pathCost(other.pathCost),
          edge(other.edge), depth(other.depth), turns(other.turns)
    {
    }
    bool operator==(const AStarNode &other) const { return triangle == other.triangle; }
};
typedef std::list<AStarNode, GameAllocator<AStarNode> > AStarList;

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

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    void Set(float newX, float newY)
    {
        x = newX;
        y = newY;
    }

    float x, y;
};

class Character;
class LevelObject;

struct Box2DUserInfo {
    Box2DUserInfo() : object(0), minimumHeight(0.0f), maximumHeight(0.0f), unknown_0c(0), unknown_10(0) {}

    Character *object;
    float minimumHeight;
    float maximumHeight;
    int unknown_0c;
    int unknown_10;
};

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearVelocity.Set(0.0f, 0.0f);
        angularVelocity = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        awake = true;
        fixedRotation = false;
        bullet = false;
        type = 0;
        active = true;
        inertiaScale = 1.0f;
        unknown_34.Set(0.0f, 0.0f);
    }

    int type;
    b2Vec2 position;
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool awake;
    bool fixedRotation;
    bool bullet;
    bool active;
    void *userData;
    float inertiaScale;
    b2Vec2 unknown_34; // not part of the public Box2D release
};

class b2Shape {
public:
    b2Shape() { m_type = -1; }
    virtual ~b2Shape() {}

    int m_type;
    float m_radius;
};

class b2PolygonShape : public b2Shape {
public:
    enum { MAXIMUM_VERTICES = 6 };

    b2PolygonShape()
    {
        m_type = 1;
        m_radius = 0.01f;
        m_vertexCount = 0;
        m_centroid.Set(0.0f, 0.0f);
    }
    virtual ~b2PolygonShape() {}
    virtual b2Shape *Clone() const;
    void Set(const b2Vec2 *vertices, int count, const float *heights);

    b2Vec2 m_centroid;
    b2Vec2 m_vertices[MAXIMUM_VERTICES];
    b2Vec2 m_normals[MAXIMUM_VERTICES];
    int m_vertexCount;
};

struct b2FixtureDef {
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        categoryBits = 1;
        maskBits = 0xffff;
        groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef() {}

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

class b2Fixture;
class b2ContactListener;
class b2ContactFilter;
class b2DestructionListener;

class b2Body {
public:
    b2Fixture *CreateFixture(const b2FixtureDef *definition);
    b2Body *GetNext() { return m_next; }
    Box2DUserInfo *GetUserData() { return m_userData; }

    unsigned char unknown_00[116];
    b2Body *m_next;
    unsigned char unknown_78[44];
    Box2DUserInfo *m_userData;
};

class b2World {
public:
    b2World(const b2Vec2 &gravity, bool allowSleep);
    ~b2World();
    void SetContactListener(b2ContactListener *listener);
    void SetContactFilter(b2ContactFilter *filter);
    void SetDestructionListener(b2DestructionListener *listener);
    void SetNonStaticBodyStart(b2Body *body);
    b2Body *CreateBody(const b2BodyDef *definition);
    void DestroyBody(b2Body *body);

    void SetWarmStarting(bool value) { m_warmStarting = value; }
    void SetContinuousPhysics(bool value) { m_continuousPhysics = value; }
    b2Body *GetBodyList() { return m_bodyList; }
    int GetBodyCount() const { return m_bodyCount; }

private:
    unsigned char unknown_00[0x19228];
    b2Body *m_bodyList;
    unsigned char unknown_1922c[4];
    int m_bodyCount;
    unsigned char unknown_19234[32];
    bool m_warmStarting; // 0x19254
    bool m_continuousPhysics;
    unsigned char unknown_19256[10];
};

void DestroyBody(b2World *world, b2Body *&body, bool deleteUserData);

class CollisionMesh {
public:
    const aabbox3df &getAABB() const;
    bool intersectLine(const glitch::core::line3d<float> &line, float &distance, vector3df &point,
                       vector3df *normal) const;
};

class Vehicle {
public:
    unsigned char unknown_00[156];
    void *collision;
    CollisionMesh collisionMesh; // 0xa0
};

class DestructibleInfo {
public:
    void Init();
    void Deinit();

    unsigned char unknown_00[364];
};

extern DestructibleInfo gDestructibles[10];
extern bool s_PoolID[100];
extern aabbox3df s_aabb;
extern float gCollisionInstancingRadius;
extern unsigned short s_currentUsed;

typedef std::vector<TriangleUID, GameAllocator<TriangleUID> > TriangleList;
extern TriangleList s_newTriangles;
extern TriangleList s_oldTriangles;

class PhysicInfo {
public:
    enum { BODY_COUNT = 120 };

    PhysicInfo();
    ~PhysicInfo();
    void Reset(b2World *world);
    void FindHeightWithCar(Character *character);

    TriangleUID triangle;
    vector3df vertex0;
    vector3df vertex1;
    vector3df vertex2;
    vector3df normal;
    bool active; // 0x34
    vector3df position;
    vector3df lastPosition;
    unsigned short pathEdge; // 0x50
    TriangleUID pathTriangle;
    unsigned short lane; // 0x58
    unsigned short laneCount;
    bool enteringIntersection;
    vector3df unknown_60;
    TriangleUID unknown_6c;
    b2Body *bodies[BODY_COUNT]; // 0x70
    bool onGround;              // 0x250
    bool wasOnGround;
    float maxHeight;
    vector3df planeNormal;
    float unknown_264;
};

class TriangleBodyMap;
struct SpawnPointInfo;

class PhysicAttributes {
public:
    enum { POOL_SIZE = 100 };

    PhysicAttributes(int count, b2Body *body, bool pooled);
    ~PhysicAttributes();

    void Init(const vector3df &position, float height);
    float GetHeight(const vector3df &position, float height, int index, float margin);
    float GetHeight(int index, const vector3df &position, bool crossing, bool exact);
    float GetHeightForTriangleUID(int index, TriangleUID triangle, PhysicInfo *info, const vector3df &position,
                                  bool crossing);
    float SetHeightAttributes(const vector3df &position, PhysicInfo &info, float height, int &material);
    float GetHeightFrom(int source, float height, const vector3df &position, int index);
    float GetWaterHeight(const vector3df &position);
    void ResetPhysicInfo();
    void ResetPlaneGrounds();
    glitch::scene::ISceneNode *GetSceneNodeFromID(glitch::scene::ISceneNode *node, int id);
    AStarNode FindLowerCostNode(std::list<AStarNode, GameAllocator<AStarNode> > &nodes,
                                std::_List_iterator<AStarNode> *lowest);
    float AStarHeuristic(vector3df from, vector3df to);
#ifdef PHYSIC_LIBRARY_LIST
    bool ComputeShortestPath(int info, int mode, const vector3df *start, LevelObject *startObject,
                             TriangleUID *startTriangle, const vector3df *goal, LevelObject *goalObject,
                             TriangleUID *goalTriangle, bool unknown, bool ignoreLanes, int maximum);
    AStarList::reverse_iterator RunAStar(AStarList &open, AStarList &closed, TriangleUID &start, TriangleUID &goal,
                                         vector3df target, int mode, bool ignoreLanes, bool leaveRoad, int maximum);
#endif
    vector3df GetPathPos(int index, vector3df position, bool useLane);
    bool GetPathPosTriangle(int index, TriangleUID &triangle);
    bool UpdateCurrentLane();
    void Update(int elapsed, aabbox3df box);
    void SetPhysicInfo(const PhysicAttributes &other, int source, int target);
    void SetIsOnGround(int index, bool value);
    int GetPhysicInfoCount();

    static TriangleUID GetTriangleFromPos(const vector3df &position, float &height);
    static int FindMaterialID(TriangleUID triangle);
    static vector3df GetTriCenter(TriangleUID triangle);
    static vector3df GetRandomDestination(unsigned short lane, TriangleUID &triangle);
    static vector3df GetRandomDestination(unsigned short material, TriangleUID &triangle, const vector3df &origin,
                                          float minimum, float maximum, bool quick);
    static bool SegmentsIntersect(const vector3df &a, const vector3df &b, const vector3df &c, const vector3df &d);
    static NeighborsFlag *GetNeighborsFlag(int segment, int layer, int triangle);
    static b2Body *CreateFixtureForTri(vector3df &a, vector3df &b, vector3df &c, vector3df &d);
    static bool CreateCollisionForTri(TriangleUID triangle);
    static void DeleteCollisionForTri(TriangleUID triangle);
    static void CreateStaticCollisions();
    static void UpdateStaticCollisions();
    static void StartIntersectionTimer();
    static void InitWorld();
    static void CleanWorld();
    static float getCarHeight(const vector3df &position, float height, Vehicle *vehicle, float maxHeight);
    bool TraverseKDTree(KDTreeNode *node, float from, float to);
    bool IntersectSegmentWithHeightMap(const vector3df &start, const vector3df &direction, vector3df *point,
                                       vector3df *normal, bool testHeightmap);
    // The edge version returns 0 without a hit and 1 with one, and 2 when no triangle follows.
    bool IntersectSegmentWithHeightMap(PhysicInfo &info, const plane3df &plane, const vector3df &start,
                                       const vector3df &end, vector3df *point, vector3df *normal);
    int IntersectSegmentWithTriEdge(TriangleUID triangle, PhysicInfo &info, const plane3df &plane,
                                    const vector3df &start, const vector3df &end, vector3df *point, vector3df *normal);
    static void FillPointsFromZone(int type, int category, const aabbox3df &zone,
                                   std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > &points);
    static void QueryAABBKdTree(KDTreeNode *node);
    static bool IntersectRayCapping(const vector3df &origin, const vector3df &direction, b2PolygonShape *shape,
                                    Box2DUserInfo *info, float *distance, vector3df *point, vector3df *normal);
    static bool IntersectRayTriangle(const vector3df &origin, const vector3df &direction, const vector3df &v0,
                                     const vector3df &v1, const vector3df &v2, float *distance, vector3df *point);
    static void Clean();

    static b2World *s_world;
    static TriangleBodyMap s_triCollisionMap; // The bodies of every solid triangle.
    static b2Body *s_groundBody;
    static b2ContactListener s_contactListener;
    static b2ContactFilter s_contactFilter;
    static b2DestructionListener s_destructionListener;
    static float s_waterDt;
    static KDTreeNode *s_KDTree;
    static TriangleUID *s_kdTreeTriangles;

    int m_poolId;
    b2Body *m_body;
    float m_waterLevel; // 0x08
    float m_minHeight;
    float m_maxHeight;
    vector3df m_up; // 0x14
    std::vector<unsigned char, GameAllocator<unsigned char> > unknown_20;
    bool unknown_2c;
    TriangleList m_path;                                                 // 0x30
    std::vector<unsigned char, GameAllocator<unsigned char> > m_pathDirections; // 0x3c
    vector3df m_pathTarget;                                              // 0x48
    TriangleUID m_pathTargetTriangle;
    int m_pathLength; // 0x58
    int m_pathIndex;
    float unknown_60;
    bool unknown_64;
    bool unknown_65;
    bool unknown_66;
    float unknown_68;
    float unknown_6c;
    float unknown_70;
    float unknown_74;
    vector3df unknown_78;
    bool unknown_84;
    bool unknown_85;
    int unknown_88;
    int unknown_8c;
    bool unknown_90;
    bool unknown_91;
    PhysicInfo *m_infos; // 0x94
    int m_infoCount;
    int m_timer; // 0x9c
};

#endif
