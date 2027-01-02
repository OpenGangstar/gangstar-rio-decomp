// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ExplosiveCar::Load (0x4fd558, 3056 bytes): same size; 2 of 764 words differ, first at +0x6a8.
// The second push_back loop compares the size with the index in retail (cmp r3, r6; bls) and the index with the
// size here (cmp r6, r3; bcs). Everything outside that loop condition is exact.
//
// Cause, from the tree dumps:
// - The second dominator pass puts the SSA name with the lower number first in a comparison.
// - An int index that is cast to unsigned gets its compared name in the induction variable pass (ivopts). That pass
//   handles the last loop of the function first and an inner loop before its outer loop, and it takes the name that
//   was released last. Here that is the highest numbered index of the loop that copies the elements before the
//   position: 501 in the first push_back loop (its size has 527) and 592 in the second (its size has 618).
// - Retail needs a name above 618 in the second loop. Only the PHI names of that copy loop can be that high. The
//   pass that copies loop headers (ch) gives them out from the list of released names, so they depend on how many
//   names all earlier passes released, also in code that leaves no instructions.
//
// Attempts before round 11 (seven): one index shared by both loops, swapped operands, all 16 choices of int and
// unsigned for the four loops, five forms of the library's growth code, "used" on members of the vector.
// Round 11 (five, by hand): the destroy loop of the library; copy_backward as a memmove, which makes the first loop
// right with an int index; both; the list of the library with its iterators and allocators, which also puts the two
// loads before the third loop right, so that all four loops now have a plain int index; the full chain of helpers
// behind copy_backward and uninitialized_move (same bytes). Real list iterators for getAnimators() as well change the
// layout of the last part (3076 bytes or so), and were not followed further. The attempts are used up.
//
// Round 12, two attempts. An explicit instance of vector<ISceneNode *>::size(), which retail has at 0x3f74bc, leaves all
// numbers as they are (501 and 527, 592 and 618). One push_back() for all calls, with explicit instances of push_back() and
// size() and "--param inline-unit-growth=0 --param large-unit-insns=800" (830 works too, 770 and 870 do not), also gives
// 3,056 bytes with the same 2 words. So the two kinds of calls follow from the inlining limit, and appendInline() is only
// a stand-in for it.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *pointer, int pool);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace glitch { namespace memory {
enum E_MEMORY_HINT { HINT_NONE };
} }

namespace boost {
template <class T> class intrusive_ptr;
}

inline void *operator new(unsigned int, void *memory) throw() { return memory; }
void *CustomAlloc(unsigned int size);

// The parts of the library containers that this file uses, laid out like libstdc++ 4.4.3.
template <class T> class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}

    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};

namespace __gnu_cxx {
template <class Pointer, class Container> class __normal_iterator {
public:
    typedef __PTRDIFF_TYPE__ difference_type;

    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }

private:
    Pointer current;
};

// Retail calls this one out of line.
template <class Pointer, class Container>
typename __normal_iterator<Pointer, Container>::difference_type
operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right);
}

namespace std {
template <class InputIterator, class T, class Alloc>
inline T *__uninitialized_copy_a(InputIterator first, InputIterator last, T *result, Alloc &allocator)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class T> inline T *copy_backward(T *first, T *last, T *result)
{
    const int count = last - first;
    __builtin_memmove(result - count, first, sizeof(T) * count);
    return result - count;
}

template <class Iterator, class Alloc> inline void _Destroy(Iterator first, Iterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class T, class Alloc> struct _Vector_base {
    struct _Vector_impl : Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&this->_M_impl); }
    T *_M_allocate(unsigned int count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, unsigned int count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Alloc> class vector : protected _Vector_base<T, Alloc> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    unsigned int size() const { return static_cast<unsigned int>(this->_M_impl._M_finish - this->_M_impl._M_start); }
    T &operator[](unsigned int index) { return *(this->_M_impl._M_start + index); }
    void push_back(const T &value);

    // The compiler expanded push_back for the results of SceneNodeManager::grab only.
    void appendInline(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    unsigned int _M_check_len(unsigned int count, const char *message) const;
    void _M_insert_aux(iterator position, const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
            ++this->_M_impl._M_finish;
            T copy = value;
            std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
            *position = copy;
        } else {
            const unsigned int length = _M_check_len(1u, "vector::_M_insert_aux");
            const unsigned int before = position - begin();
            T *newStart(this->_M_allocate(length));
            T *newFinish(newStart);
            this->_M_impl.construct(newStart + before, value);
            newFinish = 0;
            newFinish = std::__uninitialized_copy_a(this->_M_impl._M_start, position.base(), newStart,
                                                    this->_M_get_Tp_allocator());
            ++newFinish;
            newFinish = std::__uninitialized_copy_a(position.base(), this->_M_impl._M_finish, newFinish,
                                                    this->_M_get_Tp_allocator());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = newStart;
            this->_M_impl._M_finish = newFinish;
            this->_M_impl._M_end_of_storage = newStart + length;
        }
    }
};
}

// The list as in libstdc++ 4.4.3, with its iterators and base class. Its copy constructor and destructor are expanded
// in the retail function.
namespace std {
struct _List_node_base {
    _List_node_base *_M_next;
    _List_node_base *_M_prev;
    // File-local clone at 0xc3b420 of the library function.
    void hook(_List_node_base *position);
};

template <class T> struct _List_node : public _List_node_base {
    T _M_data;
};

template <class T> struct _List_iterator {
    _List_iterator() : _M_node() {}
    explicit _List_iterator(_List_node_base *node) : _M_node(node) {}
    T &operator*() const { return static_cast<_List_node<T> *>(_M_node)->_M_data; }

    _List_node_base *_M_node;
};

template <class T> struct _List_const_iterator {
    _List_const_iterator() : _M_node() {}
    explicit _List_const_iterator(const _List_node_base *node) : _M_node(node) {}
    const T &operator*() const { return static_cast<const _List_node<T> *>(_M_node)->_M_data; }
    _List_const_iterator &operator++()
    {
        _M_node = _M_node->_M_next;
        return *this;
    }
    bool operator!=(const _List_const_iterator &other) const { return _M_node != other._M_node; }

    const _List_node_base *_M_node;
};
}

void *GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint);
void GlitchFree(void *memory);

namespace glitch { namespace core {
template <class T> class SAllocator {
public:
    SAllocator() {}
    SAllocator(const SAllocator &) {}
    template <class U> SAllocator(const SAllocator<U> &) {}
    ~SAllocator() {}
    T *allocate(unsigned int count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), memory::HINT_NONE)); }
    void deallocate(T *memory, unsigned int) { GlitchFree(memory); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};
} }

template <class T> class NodeList {
public:
    typedef std::_List_node<T> Node;
    typedef glitch::core::SAllocator<Node> NodeAllocator;
    typedef glitch::core::SAllocator<T> Allocator;
    typedef std::_List_iterator<T> iterator;
    typedef std::_List_const_iterator<T> const_iterator;

    NodeList(const NodeList &other) : impl(static_cast<const NodeAllocator &>(other.impl))
    {
        init();
        _M_initialize_dispatch(other.begin(), other.end());
    }
    ~NodeList() { _M_clear(); }

    iterator begin() { return iterator(impl._M_node._M_next); }
    iterator end() { return iterator(&impl._M_node); }
    const_iterator begin() const { return const_iterator(impl._M_node._M_next); }
    const_iterator end() const { return const_iterator(&impl._M_node); }
    bool empty() const { return impl._M_node._M_next == &impl._M_node; }
    T &front() { return *begin(); }
    void push_back(const T &value) { _M_insert(end(), value); }

private:
    struct Impl : public NodeAllocator {
        Impl(const NodeAllocator &allocator) : NodeAllocator(allocator), _M_node() {}
        std::_List_node_base _M_node;
    };

    void init()
    {
        impl._M_node._M_next = &impl._M_node;
        impl._M_node._M_prev = &impl._M_node;
    }
    template <class Iterator> void _M_initialize_dispatch(Iterator first, Iterator last)
    {
        for (; first != last; ++first)
            push_back(*first);
    }
    Node *_M_get_node() { return impl.NodeAllocator::allocate(1); }
    void _M_put_node(Node *node) { impl.NodeAllocator::deallocate(node, 1); }
    Allocator _M_get_Tp_allocator() const { return Allocator(impl); }
    Node *_M_create_node(const T &value)
    {
        Node *node = _M_get_node();
        _M_get_Tp_allocator().construct(&node->_M_data, value);
        return node;
    }
    void _M_insert(iterator position, const T &value)
    {
        Node *node = _M_create_node(value);
        node->hook(position._M_node);
    }
    void _M_clear()
    {
        Node *current = static_cast<Node *>(impl._M_node._M_next);
        while (current != &impl._M_node) {
            Node *node = current;
            current = static_cast<Node *>(current->_M_next);
            _M_get_Tp_allocator().destroy(&node->_M_data);
            _M_put_node(node);
        }
    }

    Impl impl;
};

class CCarMorphingMesh;

namespace glitch {
// File-local clones at 0x386c40 and 0x386c78; the names are invented.
void atomicAdd(int *value, int amount);
int atomicSubtract(int *value, int amount);

// The retail code adds the offset of the counter while it converts to the virtual base, so the
// counter is a base class of its own here.
class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void finalize();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->finalize();
            delete this;
        }
    }
};
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {
template <class T> class CMatrix4 {
public:
    CMatrix4() : isDefinitelyIdentity(false) { makeIdentity(); }
    CMatrix4 &makeIdentity();
    void setTranslation(T x, T y, T z)
    {
        M[12] = x;
        M[13] = y;
        M[14] = z;
        isDefinitelyIdentity = false;
    }

private:
    T M[16];
    bool isDefinitelyIdentity;
};
}

namespace scene {
class ISceneNode;

// The result of a search. It has the layout of boost::intrusive_ptr<ISceneNode>; the compiler expanded the release
// for the arguments of addChild and calls intrusive_ptr_release for these results.
class FoundNode {
public:
    ~FoundNode();
    ISceneNode *get() const { return node; }
    operator const boost::intrusive_ptr<ISceneNode> &() const
    {
        return *reinterpret_cast<const boost::intrusive_ptr<ISceneNode> *>(this);
    }

private:
    ISceneNode *node;
};

struct AnimatorList;
class ISceneNode : virtual public IReferenceCounted {
public:
    // The names of the slots are unknown.
    virtual void unknown_000();
    virtual void unknown_004();
    virtual ~ISceneNode();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void setVisible(bool visible);
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    AnimatorList &getAnimators() const;
    FoundNode getSceneNodeFromUID(const char *name);
    void setRelativeTransformation(const core::CMatrix4<float> &transformation);

    unsigned char unknown_field_004[328];
    NodeList<CCarMorphingMesh *> morphingMeshes;  // name inferred
};

inline FoundNode::~FoundNode()
{
    if (node)
        intrusive_ptr_release(node);
}
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            px->drop();
    }
    intrusive_ptr &operator=(const intrusive_ptr &other);
    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace vox {
class EmitterHandle {
public:
    ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    unsigned char unknown_00[40];
};
}

namespace glitch { namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : x(x), y(y), z(z) {}
    vector3d(const vector3d &other) : x(other.x), y(other.y), z(other.z) {}
    vector3d() {}
    vector3d operator+(const vector3d &other) const { vector3d t; t.x = x + other.x; t.y = y + other.y; t.z = z + other.z; return t; }
    vector3d operator-(const vector3d &other) const { vector3d t; t.x = x - other.x; t.y = y - other.y; t.z = z - other.z; return t; }
    vector3d operator*(T factor) const { vector3d t; t.x = x * factor; t.y = y * factor; t.z = z * factor; return t; }

    T x;
    T y;
    T z;
};
} }

class CCarMorphingMesh {
public:
    float getFrontWeight();
    void setFrontWeight(float weight);
    void addFrontWeight(float weight);
};

// Controls the switch between the intact and the destroyed model. Names inferred.
class ObjectAnimator {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void setTime(float time);
    virtual void unknown_014();
    virtual void setAnimation(const char *name);
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void setLoop(bool loop);
    virtual void unknown_048();
    virtual void setSpeed(float speed);

    unsigned char unknown_04[12];
    float start;
    float end;
};

namespace glitch { namespace scene {
// The retail assertion text names this class. Its slots are otherwise unknown.
class ISceneNodeAnimator {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual ObjectAnimator *const &getTimeline();
};

struct AnimatorList {
    struct Node {
        Node *next;
        Node *previous;
        boost::intrusive_ptr<ISceneNodeAnimator> value;
    };
    bool empty() const { return first == reinterpret_cast<const Node *>(this); }
    boost::intrusive_ptr<ISceneNodeAnimator> &front() { return first->value; }

    Node *first;
    Node *last;
};
} }

class Explosion {
public:
    static void drawExplosion(int type, const glitch::core::vector3d<float> &position, glitch::core::vector3d<float> direction, bool unknown);
    static void loadExplosion(int type);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager *getInstance();
    glitch::scene::ISceneNode *grab(int pool, LevelObject *object, int unknown_1, void ***unknown_2, bool unknown_3);
};
extern int gSmoke00PoolId;
extern int gFirePoolId;

class SoundManager {
public:
    static SoundManager *getInstance();
    // File-local clone at 0x51d268 of a play function; its name and the meaning of the flags are unknown.
    vox::EmitterHandle playAt(const char *name, const glitch::core::vector3d<float> &position, bool unknown_1, bool unknown_2, float unknown_3);
    void stop(vox::EmitterHandle &emitter, float fadeTime);
    void resetEmitterHandle(vox::EmitterHandle &emitter);
    void setSourcePos(vox::EmitterHandle &emitter, const glitch::core::vector3d<float> &position);
    bool isSoundPlaying(vox::EmitterHandle &emitter);
};

struct Rtti;
class LevelObject;

class DataStream;

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(reinterpret_cast<T *>(_Rep::_S_empty_rep_storage) + 12) {}

private:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
    };

    T *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Structs {
class GameObjectBasic {
public:
    GameObjectBasic() : unknown_0c(0), unknown_10(0), unknown_14(0) {}
    ~GameObjectBasic();

private:
    int unknown_00;
    GameString name;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    int unknown_18[4];
    GameString unknown_28;
    int unknown_2c;
    GameString unknown_30;
    GameString unknown_34;
    int unknown_38[11];
};

class GameObject : public GameObjectBasic {
public:
    void Read(DataStream &stream);

private:
    int unknown_64[5];
};

class TrainCar : public GameObject {
};

class ExplosiveCar : public TrainCar {
public:
    int explosionType;  // name inferred
};
}


typedef std::vector<glitch::scene::ISceneNode *, GameAllocator<glitch::scene::ISceneNode *> > NodeVector;

class CollisionMesh {
public:
    ~CollisionMesh();

private:
    unsigned char unknown_00[60];
};

class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class IEventTarget {
public:
    virtual void notify(int event, LevelObject *source);
};

// The object classes are partial; the slots follow the retail virtual table.
class LevelObject : public ILevelObject, public IEventTarget {
public:
    LevelObject(bool unknown);
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void notify(int event, LevelObject *source);
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void WarmUp();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual glitch::core::vector3d<float> getPosition() const;
    virtual void unknown_070();
    virtual void unknown_074();
    virtual glitch::core::vector3d<float> getDirection() const;
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual void unknown_090();
    virtual void unknown_094();
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void unknown_0c4();
    virtual void init();
    virtual void clean();
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual bool onSetLod(unsigned char level);
    virtual void unknown_0f4();
    virtual void unknown_0f8();
    virtual void unknown_0fc();
    virtual void unknown_100();

    bool isEnabled() const;
    bool hasNodePool() const;

protected:
    unsigned char unknown_08[28];
    boost::intrusive_ptr<glitch::scene::ISceneNode> modelNode;  // name inferred
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknown_2c[72];
};

class GameObject : public LevelObject {
public:
    enum Event { EVENT_DESTROYED = 4 };  // name inferred

    GameObject(bool unknown);
    virtual ~GameObject();
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual float unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void OnEvent(Event event, void *source);
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void show();
    virtual void hide();
    virtual void repair(bool force);
    virtual void unknown_140();
    virtual void tagForKill(bool tag, bool moveAway);
    virtual void unknown_148();
    virtual void unknown_14c();

protected:
    CollisionMesh collisionMesh;
    int unknown_b0;
    int unknown_b4;  // Cleared by repair(); bit 16 marks a car tagged for a mission kill.
    int health;
    int unknown_bc;
    int maximumHealth;
    unsigned char unknown_c4[40];
    bool destroyed;
    unsigned char unknown_f0[16];
    ObjectAnimator *animator;
    LevelObject *attacker;
};

class TrainCar : public GameObject {
public:
    TrainCar(bool unknown);
    void Load(const Structs::TrainCar &data);
    virtual void enable();
    virtual void init();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();

private:
    unsigned char unknown_108[16];

protected:
    float halfLength;  // name inferred

private:
    unsigned char unknown_11c[60];
};

class ExplosiveCar : public TrainCar {
public:
    ExplosiveCar(bool unknown);
    virtual ~ExplosiveCar();
    virtual const Rtti *GetRtti() const;
    virtual void OnEvent(Event event, void *source);
    virtual void init();
    virtual void enable();
    virtual void repair(bool force);
    virtual void tagForKill(bool tag, bool moveAway);
    virtual bool applyDamage(int type, int amount, LevelObject *source, int unknown);
    virtual bool onSetLod(unsigned char level);
    virtual void _handleDestruction(int unknown);

    static ExplosiveCar *New(bool unknown);
    static ExplosiveCar *NewAndLoad(DataStream &stream, bool unknown);
    static ExplosiveCar *NewAndLoad(const Structs::ExplosiveCar &data, bool unknown);
    void Load(const Structs::ExplosiveCar &data);


private:
    boost::intrusive_ptr<glitch::scene::ISceneNode> effectNode;  // name inferred
    CCarMorphingMesh *morphingMesh;
    vox::EmitterHandle fireEmitter;
    bool firePlaying;   // name inferred
    int explosionType;  // name inferred
    NodeVector burningNodes;   // names inferred
    NodeVector destroyedNodes;
    NodeVector burningParents;
    NodeVector unknown_1b4;
    NodeVector destroyedParents;
    int unknown_1cc;
};

// The explicit instance delays the inlining of this member; GCC then expects the assertions in the loops
// to fail more often than the loops end, which decides where it puts the loops.
template glitch::scene::ISceneNodeAnimator *boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator>::operator->() const;

void ExplosiveCar::Load(const Structs::ExplosiveCar &data)
{
    TrainCar::Load(data);
    if (!hasNodePool()) {
        glitch::scene::ISceneNode *root = modelNode.get();
        NodeList<CCarMorphingMesh *> meshes = root->morphingMeshes;
        if (!meshes.empty())
            morphingMesh = meshes.front();

        SceneNodeManager *manager = SceneNodeManager::getInstance();
        burningParents.push_back(root->getSceneNodeFromUID("dummy_p_smoke_00_-node").get());
        burningParents.push_back(root->getSceneNodeFromUID("dummy_p_smoke_01-node").get());
        burningParents.push_back(root->getSceneNodeFromUID("dummy_p_smoke_02-node").get());
        burningParents.push_back(root->getSceneNodeFromUID("dummy_p_smoke_03-node").get());
        burningParents.push_back(root->getSceneNodeFromUID("dummy_p_smoke_04-node").get());
        unknown_1b4.push_back(root->getSceneNodeFromUID("dummy_x_p_smoke_00_-node").get());
        unknown_1b4.push_back(root->getSceneNodeFromUID("dummy_x_p_smoke_01-node").get());
        unknown_1b4.push_back(root->getSceneNodeFromUID("dummy_x_p_smoke_02-node").get());
        destroyedParents.push_back(root->getSceneNodeFromUID("dummy_x_p_fire_00-node").get());
        destroyedParents.push_back(root->getSceneNodeFromUID("dummy_x_p_fire_01-node").get());

        for (int i = 0; static_cast<unsigned int>(i) < burningParents.size(); ++i)
            burningNodes.appendInline(manager->grab(gSmoke00PoolId, 0, 0, 0, true));
        for (int i = 0; static_cast<unsigned int>(i) < destroyedParents.size(); ++i)
            destroyedNodes.appendInline(manager->grab(gFirePoolId, 0, 0, 0, true));

        for (int i = 0; static_cast<unsigned int>(i) < burningParents.size(); ++i) {
            burningNodes[i]->setVisible(false);
            ObjectAnimator *timeline = burningNodes[i]->getAnimators().first->value->getTimeline();
            if (timeline)
                timeline->setLoop(false);
            burningParents[i]->addChild(burningNodes[i]);
        }
        for (int i = 0; static_cast<unsigned int>(i) < destroyedParents.size(); ++i) {
            destroyedNodes[i]->setVisible(false);
            ObjectAnimator *timeline = destroyedNodes[i]->getAnimators().first->value->getTimeline();
            if (timeline)
                timeline->setLoop(false);
            destroyedParents[i]->addChild(destroyedNodes[i]);
        }

        animator = 0;
        glitch::scene::AnimatorList &animators = root->getAnimators();
        if (!animators.empty()) {
            animator = animators.front().get()->getTimeline();
            animator->setSpeed(0.0f);
            animator->setAnimation("switch");
            if (destroyed)
                animator->setTime(animator->end);
            else
                animator->setTime((animator->start + animator->end) * 0.5f);
        }
        effectNode = modelNode->getSceneNodeFromUID("train_body_lod1-node");
    }
    explosionType = data.explosionType;
    Explosion::loadExplosion(explosionType);
}
