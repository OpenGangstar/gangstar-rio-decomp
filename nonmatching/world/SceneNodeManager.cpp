// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: reclaimGarbage: 988 bytes, retail 952. Retail calls intrusive_ptr_release(const IReferenceCounted *), and intrusive_ptr<ISceneNode>::operator-> for remove() in the destructor of Node only; GCC inlines that operator here. Tried: explicit instantiations of operator->, vector::size and the destructor in all combinations, and limits for the growth of the unit. tearDown and report now match in src/game/world/SceneNodeManager.cpp.
// The other functions here also exist in src/game and match.
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/world/SceneNodeManager.cpp.
// Library templates are declared with the parts used here; the glitch and
// LevelObject views are partial, with unknown slots after the retail vtables.
extern "C" unsigned int strlen(const char *text);
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void *CustomAlloc(unsigned int size, const char *file, int line, int flags);
void CustomFree(void *memory, int flags);
void GlitchFree(void *memory);
void operator delete(void *memory);
void operator delete[](void *memory);

template <class T> class GameAllocator {
public:
    static void deallocate(void *memory) { CustomFree(memory, 0); }
    static void destroy(T *object) { object->~T(); }
};

namespace glf {
class Mutex {
public:
    ~Mutex();
    void Lock();
    bool TryLock();
    void Unlock();

private:
    unsigned char unknown_00[48];
};

class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    static void deallocate(void *memory) { GlitchFree(memory); }
};
}

class IReferenceCounted {
public:
    IReferenceCounted();
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&referenceCount, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }

private:
    mutable int referenceCount;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *object = 0) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(T *object)
    {
        intrusive_ptr(object).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};
}

namespace __gnu_cxx {
int exchangeAndAdd(int *counter, int value); // __exchange_and_add; not named in retail
}

namespace std {
template <class T> struct char_traits;

// The reference-counted string, as far as it is used here.
template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (__gnu_cxx::exchangeAndAdd(&references, -1) <= 0)
                    Allocator::deallocate(this);
            }
        }
    };

    basic_string(const T *source, const Allocator &allocator = Allocator());
    ~basic_string() { _M_rep()->_M_dispose(Allocator()); }
    const T *c_str() const { return text; }

private:
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(text)[-1]; }

    T *text;
};

template <class T, class Allocator> class vector {
public:
    struct iterator {
        explicit iterator(T *current) : current(current) {}
        T &operator*() const { return *current; }
        iterator operator++(int) { return iterator(current++); }
        bool operator!=(const iterator &other) const { return base() != other.base(); }
        T *const &base() const { return current; }

        T *current;
    };

    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector()
    {
        if (_M_start)
            CustomFree(_M_start, 0);
    }
    unsigned int size() const { return _M_finish - _M_start; }
    T &operator[](unsigned int index) { return _M_start[index]; }
    const T &operator[](unsigned int index) const { return _M_start[index]; }
    iterator begin() { return iterator(_M_start); }
    iterator end() { return iterator(_M_finish); }
    struct const_iterator {
        explicit const_iterator(const T *current) : current(current) {}
        const T &operator*() const { return *current; }
        const_iterator operator++(int) { return const_iterator(current++); }
        bool operator!=(const const_iterator &other) const { return current != other.current; }

        const T *current;
    };
    const_iterator begin() const { return const_iterator(_M_start); }
    const_iterator end() const { return const_iterator(_M_finish); }
    void clear() { _M_erase_at_end(_M_start); }
    void pop_back() { --_M_finish; }

private:
    // The loop does nothing for pointers, but libstdc++ has it for every allocator that is not std::allocator, and it
    // changes the order of the operands of the loops around it.
    void _M_erase_at_end(T *position)
    {
        for (T *element = position; element != _M_finish; ++element)
            Allocator::destroy(element);
        _M_finish = position;
    }

    T *_M_start;
    T *_M_finish;
    T *_M_end_of_storage;
};

template <class First, class Second> struct pair {
    First first;
    Second second;
};
template <class Pair> struct _Select1st;
template <class T> struct less {};
template <class T> class allocator {};

struct _Rb_tree_node_base {
    int _M_color;
    _Rb_tree_node_base *_M_parent;
    _Rb_tree_node_base *_M_left;
    _Rb_tree_node_base *_M_right;
};
template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;
};

template <class Key, class Value, class KeyOfValue, class Compare, class Allocator = allocator<Value> >
class _Rb_tree {
public:
    typedef _Rb_tree_node<Value> Node;

    _Rb_tree() : _M_impl() {}
    ~_Rb_tree() { _M_erase(_M_begin()); }
    void clear()
    {
        _M_erase(_M_begin());
        _M_impl._M_header._M_left = &_M_impl._M_header;
        _M_impl._M_header._M_parent = 0;
        _M_impl._M_header._M_right = &_M_impl._M_header;
        _M_impl._M_node_count = 0;
    }
    struct const_iterator {
        explicit const_iterator(const Node *node) : _M_node(node) {}
        const Value *operator->() const { return &static_cast<const Node *>(_M_node)->_M_value_field; }
        bool operator==(const const_iterator &other) const { return _M_node == other._M_node; }

        const _Rb_tree_node_base *_M_node;
    };

    const_iterator find(const Key &key) const
    {
        const_iterator position = _M_lower_bound(_M_begin(), _M_end(), key);
        return position == end() || key < position->first ? end() : position;
    }
    const_iterator end() const { return const_iterator(_M_end()); }

private:
    struct _Rb_tree_impl {
        _Rb_tree_impl() : _M_header(), _M_node_count(0)
        {
            _M_header._M_color = 0;
            _M_header._M_parent = 0;
            _M_header._M_left = &_M_header;
            _M_header._M_right = &_M_header;
        }

        Compare _M_key_compare;
        _Rb_tree_node_base _M_header;
        unsigned int _M_node_count;
    };

    Node *_M_begin() { return static_cast<Node *>(_M_impl._M_header._M_parent); }
    const Node *_M_begin() const { return static_cast<const Node *>(_M_impl._M_header._M_parent); }
    const Node *_M_end() const { return static_cast<const Node *>(&_M_impl._M_header); }
    const_iterator _M_lower_bound(const Node *node, const Node *result, const Key &key) const
    {
        while (node != 0) {
            if (!(node->_M_value_field.first < key)) {
                result = node;
                node = static_cast<const Node *>(node->_M_left);
            } else {
                node = static_cast<const Node *>(node->_M_right);
            }
        }
        return const_iterator(result);
    }
    void _M_erase(Node *node);

    _Rb_tree_impl _M_impl;
};
}

typedef std::pair<const int, int> PoolIndexValue;
typedef std::_Rb_tree<int, PoolIndexValue, std::_Select1st<PoolIndexValue>, std::less<int> > PoolIndex;

namespace glitch {
class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual unsigned int getRealTime() const = 0;
};

namespace scene {
class ISceneNode : virtual public IReferenceCounted {
public:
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
    virtual void setVisible(bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void remove();

    unsigned char unknownData_04[248];
    void *gameData;
};
}

namespace io {
typedef std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > FilePath;

class IFileSystem : public IReferenceCounted {
public:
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
    virtual FilePath getAbsolutePath(const FilePath &path) const = 0;
};
}

namespace collada {
class CColladaFactory;
}
}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePtr;

struct Device {
    unsigned char unknown_00[28];
    glitch::ITimer *timer;
    unsigned char unknown_20[12];
    boost::intrusive_ptr<glitch::io::IFileSystem> fileSystem;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

typedef void (*RemoveCallback)(void *context, glitch::scene::ISceneNode *node, int flags, void **parameters);

class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual RemoveCallback setupSceneNode(int poolID, glitch::scene::ISceneNode *node, int count,
                                          void **parameters);
};

void dropAllInOne(const SceneNodePtr &node);

class Node {
public:
    ~Node()
    {
        if (sceneNode) {
            if (onRemove)
                onRemove(0, sceneNode.get(), 0, parameters);
            sceneNode->setVisible(false);
            sceneNode->remove();
            dropAllInOne(sceneNode);
            sceneNode = 0;
        }
        if (parameters) {
            delete[] reinterpret_cast<char *>(parameters);
            parameters = 0;
        }
    }
    void setupUnmanaged(int parameterCount);

    bool active;
    SceneNodePtr sceneNode;
    void **parameters;
    unsigned int releaseTime;
    bool detachPending; // the node still has to leave the scene
    RemoveCallback onRemove;
};

typedef std::vector<Node *, GameAllocator<Node *> > NodeList;

class Pool {
public:
    ~Pool()
    {
        for (NodeList::iterator node = nodes.begin(); node != nodes.end();)
            delete *node++;
        nodes.clear();
    }

    std::basic_string<char, std::char_traits<char>, GameAllocator<char> > fileName;
    glitch::collada::CColladaFactory *factory;
    int unknown_08;
    unsigned int releaseTime;
    int usedCount; // these nodes are at the end of the vector
    int minimum;
    NodeList nodes;
    glf::Mutex mutex;
};

typedef std::vector<Pool *, GameAllocator<Pool *> > PoolList;
// Retail keeps this copy for the callers that do not inline it. Its presence also changes the code of drop.
template unsigned int std::vector<Pool *, GameAllocator<Pool *> >::size() const;

class MutexLock {
public:
    MutexLock(glf::Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
    ~MutexLock() { mutex.Unlock(); }

private:
    glf::Mutex &mutex;
};

// File-local in retail.
extern __attribute__((visibility("hidden"))) glf::Mutex sceneNodeManagerMutex;

class SceneNodeManager {
public:
    SceneNodeManager();
    ~SceneNodeManager();

    static SceneNodeManager *getInstance();
    void setup();
    void update(int elapsed);
    void tearDown();
    int getPoolID(int key) const;
    int getPoolID(const char *path) const;
    unsigned int crc(const char *name) const;
    bool manage(int poolID, LevelObject *owner, int count);
    bool drop(int poolID, glitch::scene::ISceneNode *sceneNode);
    void reclaimGarbage(bool force);
    void report() const;

private:
    PoolIndex poolIndex;
    PoolList pools;
    unsigned int crcTable[256];
    int updateTimeRemaining;
    int updateInterval;
};

unsigned int crcReflect(unsigned int value, char bits);

SceneNodeManager::SceneNodeManager()
{
    updateInterval = 1000;
    updateTimeRemaining = 1000;
    for (unsigned int index = 0; index < 256; ++index) {
        crcTable[index] = crcReflect(index, 8) << 24;
        for (int bit = 0; bit < 8; ++bit)
            crcTable[index] = (crcTable[index] << 1) ^ ((crcTable[index] & 0x80000000u) ? 0x04c11db7u : 0);
        crcTable[index] = crcReflect(crcTable[index], 32);
    }
}

SceneNodeManager::~SceneNodeManager()
{
    tearDown();
}

SceneNodeManager *SceneNodeManager::getInstance()
{
    static SceneNodeManager sceneNodeManager;
    return &sceneNodeManager;
}

// The CRC-32 of a name, or 0 for an empty one.
// CRC-32 with the table built by the constructor; 0 for an empty name.
unsigned int SceneNodeManager::crc(const char *name) const
{
    const int length = strlen(name);
    const unsigned char *text = reinterpret_cast<const unsigned char *>(name);
    if (length <= 0)
        return 0;
    unsigned int value = 0xffffffff;
    for (int i = 0; i < length; ++i)
        value = (value >> 8) ^ crcTable[(value & 0xff) ^ *text++];
    value = ~value;
    return value;
}

void SceneNodeManager::setup()
{
}

void SceneNodeManager::update(int elapsed)
{
    if (updateInterval > 0) {
        updateTimeRemaining -= elapsed;
        if (updateTimeRemaining < 0) {
            updateTimeRemaining = updateInterval;
            reclaimGarbage(false);
        }
    }
}

// Deletes every pool and forgets the pool ids.
void SceneNodeManager::tearDown()
{
    MutexLock lock(sceneNodeManagerMutex);
    for (PoolList::iterator pool = pools.begin(); pool != pools.end();)
        delete *pool++;
    pools.clear();
    poolIndex.clear();
}

int SceneNodeManager::getPoolID(const char *path) const
{
    boost::intrusive_ptr<glitch::io::IFileSystem> fileSystem = Application::GetInstance()->device->fileSystem;
    int key = crc(fileSystem->getAbsolutePath(path).c_str());
    return getPoolID(key);
}

int SceneNodeManager::getPoolID(int key) const
{
    PoolIndex::const_iterator result = poolIndex.find(key);
    return result == poolIndex.end() ? -1 : result->second;
}

bool SceneNodeManager::manage(int poolID, LevelObject *owner, int count)
{
    MutexLock lock(sceneNodeManagerMutex);
    if (poolID < 0 || static_cast<unsigned int>(poolID) >= pools.size() || !owner)
        return false;
    if (count > 0) {
        Pool *pool = pools[poolID];
        MutexLock poolLock(pool->mutex);
        const int size = pool->nodes.size();
        for (int i = 0; i < size; ++i) {
            if (!pool->nodes[i]->parameters) {
                pool->nodes[i]->setupUnmanaged(count);
                Node *node = pool->nodes[i];
                node->onRemove = owner->setupSceneNode(poolID, node->sceneNode.get(), count, node->parameters);
            }
        }
    }
    return true;
}

// Returns a scene node to its pool. The nodes in use are at the end of the
// vector.
bool SceneNodeManager::drop(int poolID, glitch::scene::ISceneNode *sceneNode)
{
    MutexLock lock(sceneNodeManagerMutex);
    if (!sceneNode || poolID < 0 || static_cast<unsigned int>(poolID) >= pools.size())
        return false;
    Pool *pool = pools[poolID];
    MutexLock poolLock(pool->mutex);
    const int size = pool->nodes.size();
    for (int i = size - 1; pool->usedCount != 0 && i >= size - pool->usedCount; --i) {
        Node *node = pool->nodes[i];
        if (node && node->sceneNode.get() == sceneNode) {
            sceneNode->setVisible(false);
            node->detachPending = true;
            node->active = true;
            pool->releaseTime = node->releaseTime = Application::GetInstance()->device->timer->getRealTime();
            if (sceneNode->gameData)
                pool->releaseTime = node->releaseTime = 0;
            if (i != size - pool->usedCount) {
                pool->nodes[i] = pool->nodes[size - pool->usedCount];
                pool->nodes[size - pool->usedCount] = node;
            }
            --pool->usedCount;
            return true;
        }
    }
    return false;
}

// Takes released nodes out of the scene, then deletes the ones that have been
// unused for a second from every pool that has grown past its minimum.
void SceneNodeManager::reclaimGarbage(bool force)
{
    MutexLock lock(sceneNodeManagerMutex);
    const unsigned int now = Application::GetInstance()->device->timer->getRealTime();
    for (unsigned int index = 0; index < pools.size(); ++index) {
        Pool *pool = pools[index];
        if (!pool->mutex.TryLock())
            continue;
        int size = pool->nodes.size();
        for (int i = 0; i < size; ++i) {
            Node *node = pool->nodes[i];
            if (node && node->detachPending) {
                if (node->active)
                    node->sceneNode->remove();
                node->detachPending = false;
            }
        }
        if (size > pool->minimum && (now - pool->releaseTime > 1000 || force)) {
            for (int i = 0; i < size; ++i) {
                Node *node = pool->nodes[i];
                if (!node->active || size <= pool->minimum)
                    break;
                if (now - node->releaseTime > 1000) {
                    delete node;
                    pool->nodes[i] = pool->nodes[size - (pool->usedCount + 1)];
                    pool->nodes[size - (pool->usedCount + 1)] = pool->nodes[size - 1];
                    --size;
                    pool->nodes.pop_back();
                    --i;
                }
            }
        }
        pool->mutex.Unlock();
    }
}

void SceneNodeManager::report() const
{
    MutexLock lock(sceneNodeManagerMutex);
    int poolCount = 0;
    int nodeTotal = 0;
    int idle = 0;
    int usage = 0;
    int minimumTotal = 0;
    glf::Console::Println("+-- SceneNodeManager Report - BEGIN --------------------------------------------\n");
    glf::Console::Println("| Pool    Nodes   Minimum Usage   Idle    Mesh\n");
    PoolList::const_iterator it = pools.begin();
    const unsigned int now = Application::GetInstance()->device->timer->getRealTime();
    while (it != pools.end()) {
        const Pool *pool = *it++;
        int used = 0;
        for (NodeList::const_iterator node = pool->nodes.begin(); node != pool->nodes.end();) {
            if (!(*node++)->active)
                ++used;
        }
        const int nodes = pool->nodes.size();
        nodeTotal += nodes;
        minimumTotal += pool->minimum;
        int poolUsage = 0;
        if (nodes) {
            usage += used;
            poolUsage = used * 100 / pool->nodes.size();
        }
        int poolIdle = 0;
        if (pool->usedCount < nodes) {
            poolIdle = (now - pool->releaseTime) / 1000;
            idle += poolIdle;
        }
        glf::Console::Println("| %04d    %04d    %04d    %3d%%    %3ds    %s\n", poolCount, nodes, pool->minimum,
                              poolUsage, poolIdle, pool->fileName.c_str());
        ++poolCount;
    }
    if (nodeTotal > 0) {
        usage = usage * 100 / nodeTotal;
        idle /= nodeTotal;
    } else {
        usage = 0;
    }
    glf::Console::Println("+---- TOTALS -------------------------------------------------------------------\n");
    glf::Console::Println("| Pools   Nodes   Minimum Usage   IdleAVG\n");
    glf::Console::Println("| %04d    %04d    %04d    %3d%%    %3ds\n", poolCount, nodeTotal, minimumTotal, usage, idle);
    glf::Console::Println("+-- SceneNodeManager Report - END ----------------------------------------------\n\n");
}
