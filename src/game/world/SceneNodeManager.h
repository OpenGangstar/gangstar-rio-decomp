#ifndef RIO_WORLD_SCENE_NODE_MANAGER_H
#define RIO_WORLD_SCENE_NODE_MANAGER_H

// The declarations for SceneNodeManager::grab and SceneNodeManager::findOrCreatePool. The class views are partial;
// unknown slots follow the retail vtables, and those of LevelObject have retail names with inferred return types. The tree follows libstdc++ 4.4.3, whose hinted insertion GCC inlines.
// Define GAME_INLINE_STRING_RELEASE before including this file.
#include "../core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void GlitchFree(void *memory);

#define SCENE_NODE_MANAGER_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/World/SceneNodeManager.cpp"

inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace std {

template <class First, class Second>
struct pair {
    typedef First first_type;

    pair(const First &first, const Second &second) : first(first), second(second) {}

    First first;
    Second second;
};

template <class T>
struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class Pair>
struct _Select1st {
    const typename Pair::first_type &operator()(const Pair &value) const { return value.first; }
};

template <class T>
class allocator {
};

enum _Rb_tree_color { _S_red, _S_black };

struct _Rb_tree_node_base {
    _Rb_tree_color _M_color;
    _Rb_tree_node_base *_M_parent;
    _Rb_tree_node_base *_M_left;
    _Rb_tree_node_base *_M_right;
};

_Rb_tree_node_base *_Rb_tree_increment(_Rb_tree_node_base *node);
const _Rb_tree_node_base *_Rb_tree_increment(const _Rb_tree_node_base *node);
const _Rb_tree_node_base *_Rb_tree_decrement(const _Rb_tree_node_base *node);
template <class Value>
struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;
};

template <class Value>
struct _Rb_tree_iterator {
    explicit _Rb_tree_iterator(_Rb_tree_node_base *node) : _M_node(node) {}
    Value &operator*() const { return static_cast<_Rb_tree_node<Value> *>(_M_node)->_M_value_field; }
    Value *operator->() const { return &static_cast<_Rb_tree_node<Value> *>(_M_node)->_M_value_field; }
    _Rb_tree_iterator &operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    _Rb_tree_iterator operator++(int)
    {
        _Rb_tree_iterator previous = *this;
        _M_node = _Rb_tree_increment(_M_node);
        return previous;
    }
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _Rb_tree_iterator &other) const { return _M_node != other._M_node; }

    _Rb_tree_node_base *_M_node;
};

template <class Value>
struct _Rb_tree_const_iterator {
    explicit _Rb_tree_const_iterator(const _Rb_tree_node_base *node) : _M_node(node) {}
    _Rb_tree_const_iterator(const _Rb_tree_iterator<Value> &other) : _M_node(other._M_node) {}
    _Rb_tree_const_iterator &operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    _Rb_tree_const_iterator &operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }

    const _Rb_tree_node_base *_M_node;
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc = allocator<Value> >
class _Rb_tree {
    typedef _Rb_tree_node_base *BasePtr;
    typedef const _Rb_tree_node_base *ConstBasePtr;
    typedef _Rb_tree_node<Value> Node;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    typedef _Rb_tree_const_iterator<Value> const_iterator;

    _Rb_tree() : compare(), header(), count(0)
    {
        header._M_color = _S_red;
        header._M_parent = 0;
        header._M_left = &header;
        header._M_right = &header;
    }

    iterator begin() { return iterator(header._M_left); }
    iterator end() { return iterator(&header); }

    iterator lower_bound(const Key &key) { return lower(root(), headerNode(), key); }
    iterator find(const Key &key)
    {
        iterator position = lower(root(), headerNode(), key);
        return position == end() || Compare()(key, keyOf(position._M_node)) ? end() : position;
    }
    iterator _M_insert_(ConstBasePtr x, ConstBasePtr p, const Value &value);
    pair<iterator, bool> _M_insert_unique(const Value &value);
    // Inserts next to a hint, as the map subscript operator does.
    iterator _M_insert_unique_(const_iterator hint, const Value &value)
    {
        if (hint._M_node == headerNode()) {
            if (count > 0 && Compare()(keyOf(header._M_right), KeyOfValue()(value)))
                return _M_insert_(0, header._M_right, value);
            else
                return _M_insert_unique(value).first;
        } else if (Compare()(KeyOfValue()(value), keyOf(hint._M_node))) {
            const_iterator before = hint;
            if (hint._M_node == header._M_left)
                return _M_insert_(header._M_left, header._M_left, value);
            else if (Compare()(keyOf((--before)._M_node), KeyOfValue()(value))) {
                if (before._M_node->_M_right == 0)
                    return _M_insert_(0, before._M_node, value);
                else
                    return _M_insert_(hint._M_node, hint._M_node, value);
            } else
                return _M_insert_unique(value).first;
        } else if (Compare()(keyOf(hint._M_node), KeyOfValue()(value))) {
            const_iterator after = hint;
            if (hint._M_node == header._M_right)
                return _M_insert_(0, header._M_right, value);
            else if (Compare()(KeyOfValue()(value), keyOf((++after)._M_node))) {
                if (hint._M_node->_M_right == 0)
                    return _M_insert_(0, hint._M_node, value);
                else
                    return _M_insert_(after._M_node, after._M_node, value);
            } else
                return _M_insert_unique(value).first;
        } else
            return iterator(const_cast<BasePtr>(hint._M_node));
    }

private:
    static const Key &keyOf(ConstBasePtr node)
    {
        return KeyOfValue()(static_cast<const Node *>(node)->_M_value_field);
    }
    static Node *left(BasePtr node) { return static_cast<Node *>(node->_M_left); }
    static Node *right(BasePtr node) { return static_cast<Node *>(node->_M_right); }
    Node *headerNode() { return static_cast<Node *>(&header); }
    Node *root() { return static_cast<Node *>(header._M_parent); }

    iterator lower(Node *x, Node *y, const Key &key)
    {
        while (x != 0) {
            if (!Compare()(keyOf(x), key)) {
                y = x;
                x = left(x);
            } else
                x = right(x);
        }
        return iterator(y);
    }
    Compare compare;
    _Rb_tree_node_base header;
    size_t count;
};

template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > >
class map {
public:
    typedef pair<const Key, T> value_type;
    typedef _Rb_tree<Key, value_type, _Select1st<value_type>, Compare, Alloc> Tree;
    typedef typename Tree::iterator iterator;

    iterator end() { return tree.end(); }
    iterator insert(iterator position, const value_type &value) { return tree._M_insert_unique_(position, value); }
    T &operator[](const Key &key)
    {
        iterator position = tree.lower_bound(key);
        if (position == end() || Compare()(key, (*position).first))
            position = insert(position, value_type(key, T()));
        return (*position).second;
    }

private:
    Tree tree;
};

}

namespace glf {
enum MutexType { MUTEX_RECURSIVE = 1 }; // The name of the value is inferred.

class Mutex {
public:
    Mutex(MutexType type);
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[48];
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    template <class U>
    struct rebind {
        typedef SAllocator<U, Hint> other;
    };

    SAllocator() {}
    SAllocator(const SAllocator &) {}
    ~SAllocator() {}

    void deallocate(T *memory, size_t) { GlitchFree(memory); }
};
}

class IReferenceCountedBase {
public:
    int references;
};

// Unnamed in retail: changes a counter and returns its new value.
int raiseReferences(const IReferenceCountedBase *object, int amount);

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object) { raiseReferences(object, 1); }
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace glitch {
namespace scene {
class ISceneNode;
}
}

namespace boost {
template <class T>
class intrusive_ptr {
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
    intrusive_ptr &operator=(const intrusive_ptr &other);
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }
    T *get() const { return px; }
    // As in boost for GCC 4; the null member pointer changes how GCC estimates a test of the pointer.
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T *px;
};

// Retail calls these three for scene nodes.
template <>
intrusive_ptr<glitch::scene::ISceneNode>::intrusive_ptr(glitch::scene::ISceneNode *object);
template <>
intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
}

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
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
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
    glitch::io::IFileSystem *fileSystem;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

glitch::collada::CColladaFactory *GetFactoryFromName(const char *name);

typedef void (*RemoveCallback)(void *context, glitch::scene::ISceneNode *node, int flags, void **parameters);

class Rtti;

class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual RemoveCallback setupSceneNode(int poolID, glitch::scene::ISceneNode *node, int count,
                                          void **parameters);
};

class Node {
public:
    explicit Node(const SceneNodePtr &sceneNode)
        : active(true), sceneNode(sceneNode), parameters(0),
          releaseTime(Application::GetInstance()->device->timer->getRealTime()), detachPending(false), onRemove(0)
    {
        this->sceneNode.operator->();
    }
    void setupUnmanaged(int parameterCount);

    bool active;
    SceneNodePtr sceneNode;
    void **parameters;
    unsigned int releaseTime;
    bool detachPending; // The node still has to leave the scene.
    RemoveCallback onRemove;
};

class Pool {
public:
    Pool(const char *name, glitch::collada::CColladaFactory *defaultFactory)
        : factory(defaultFactory), unknown_08(0),
          releaseTime(Application::GetInstance()->device->timer->getRealTime()), usedCount(0), minimum(0),
          mutex(glf::MUTEX_RECURSIVE)
    {
        fileName = name;
        glitch::collada::CColladaFactory *namedFactory = GetFactoryFromName(fileName.data());
        if (namedFactory)
            factory = namedFactory;
    }
    void extend(int count);
    // The distance of the last free node from the end of the vector.
    int endOffset() const { return usedCount + 1; }

    String fileName;
    glitch::collada::CColladaFactory *factory;
    int unknown_08;
    unsigned int releaseTime;
    int usedCount; // These nodes are at the end of the vector.
    int minimum;
    std::vector<Node *> nodes;
    glf::Mutex mutex;
};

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
    int getPoolID(int key) const;
    unsigned int crc(const char *name) const;
    int findOrCreatePool(const char *path, int count, glitch::collada::CColladaFactory *factory);
    glitch::scene::ISceneNode *grab(int poolID, LevelObject *owner, int parameterCount, void ***parameters,
                                    bool addToScene);

private:
    std::map<int, int> poolIndex;
    std::vector<Pool *> pools;
};

#endif
