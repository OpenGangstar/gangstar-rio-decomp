// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/world/SceneNodeManager.cpp. In Rio
// a mutex guards the pool and the nodes hold counted references.
typedef unsigned int size_t;

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int flags);
void CustomFree(void *memory, int flags);

inline void *operator new(size_t, void *place) throw() { return place; }
inline void *operator new(size_t size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[48];
};
}

namespace glitch {
class IReferenceCountedBase {
public:
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

private:
    mutable int referenceCount;
};

class IReferenceCounted : public IReferenceCountedBase {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual unsigned int getRealTime() const;
};

namespace scene {
class ISceneNode : virtual public IReferenceCounted {
public:
    virtual void unknown_00();
};
}

namespace collada {
class CColladaFactory;
}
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
    T *get() const { return px; }

private:
    T *px;
};
}

template <class T> class GameAllocator {
public:
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { new (place) T(value); }
    void destroy(T *place) { place->~T(); }
};

namespace std {
// The part of libstdc++'s vector that this file uses. The iterator class and the loops that destroy nothing are as in
// the library: GCC's choice of the calls to inline, and so its branch predictions, depend on them.
template <class T, class Allocator> class vector {
public:
    size_t size() const { return last - first; }
    class iterator { // __normal_iterator
    public:
        explicit iterator(T *const &position) : position(position) {}
        iterator operator+(const int &count) const { return iterator(position + count); }
        T *const &base() const { return position; }

    private:
        T *position;
    };
    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    T &operator[](size_t index) { return first[index]; }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            eraseAtEnd((begin() + count).base());
        else
            insert(end().base(), count - size(), value);
    }

public:
    void insert(T *position, size_t count, const T &value) { _M_fill_insert(position, count, value); }
    void eraseAtEnd(T *position)
    {
        Allocator allocator;
        destroy(position, last, allocator);
        last = position;
    }
    static void destroy(T *from, T *to, Allocator &allocator)
    {
        for (; from != to; ++from)
            allocator.destroy(from);
    }
    size_t _M_check_len(size_t count, const char *message) const;
    static T *uninitializedCopy(T *from, T *to, T *result, Allocator &allocator)
    {
        for (; from != to; ++from, ++result)
            allocator.construct(result, *from);
        return result;
    }
    static void uninitializedFill(T *place, size_t count, const T &value, Allocator &allocator)
    {
        for (; count > 0; --count, ++place)
            allocator.construct(place, value);
    }
    static void fill(T *from, T *to, const T &value)
    {
        const T copy = value;
        for (; from != to; ++from)
            *from = copy;
    }
    static T *copyBackward(T *from, T *to, T *result)
    {
        const int count = to - from;
        if (count)
            __builtin_memmove(result - count, from, count * sizeof(T));
        return result - count;
    }
    // As in libstdc++'s vector.tcc.
    void _M_fill_insert(T *position, size_t count, const T &value)
    {
        if (count != 0) {
            Allocator allocator;
            if (size_t(limit - last) >= count) {
                T copy = value;
                const size_t after = last - position;
                T *oldLast = last;
                if (after > count) {
                    uninitializedCopy(last - count, last, last, allocator);
                    last += count;
                    copyBackward(position, oldLast - count, oldLast);
                    fill(position, position + count, copy);
                } else {
                    uninitializedFill(last, count - after, copy, allocator);
                    last += count - after;
                    uninitializedCopy(position, oldLast, last, allocator);
                    last += after;
                    fill(position, oldLast, copy);
                }
            } else {
                const size_t length = _M_check_len(count, "vector::_M_fill_insert");
                const size_t before = position - first;
                T *newFirst = length != 0 ? allocator.allocate(length) : 0;
                uninitializedFill(newFirst + before, count, value, allocator);
                T *newLast = uninitializedCopy(first, position, newFirst, allocator);
                newLast += count;
                newLast = uninitializedCopy(position, last, newLast, allocator);
                if (first)
                    allocator.deallocate(first, limit - first);
                first = newFirst;
                last = newLast;
                limit = newFirst + length;
            }
        }
    }

    T *first;
    T *last;
    T *limit;
};
}

namespace std { template <class T> inline void swap(T &a, T &b) { T c = a; a = b; b = c; } }
typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePtr;

struct Device {
    unsigned char unknown_00[28];
    glitch::ITimer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

typedef void (*RemoveCallback)(void *context, glitch::scene::ISceneNode *node, int flags, void **parameters);

SceneNodePtr ConstructScene(const char *fileName, bool unknown, glitch::collada::CColladaFactory *factory);

class Node {
public:
    Node(glitch::scene::ISceneNode *sceneNode)
        : active(true), sceneNode(sceneNode), parameters(0),
          releaseTime(Application::GetInstance()->device->timer->getRealTime()), detachPending(false), onRemove(0)
    {
    }

    bool active;
    SceneNodePtr sceneNode;
    void **parameters;
    unsigned int releaseTime;
    bool detachPending; // the node still has to leave the scene
    RemoveCallback onRemove;
};

class MutexLock { // the name is inferred
public:
    MutexLock(glf::Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
    ~MutexLock() { mutex.Unlock(); }

private:
    glf::Mutex &mutex;
};

class Pool {
public:
    void extend(int newSize);

private:
    const char *fileName;
    glitch::collada::CColladaFactory *factory;
    int unknown_08;
    unsigned int releaseTime;
    int usedCount; // these nodes are at the end of the vector
    int count;
    std::vector<Node *, GameAllocator<Node *> > nodes;
    glf::Mutex mutex;
};

template boost::intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();
void Pool::extend(int newSize)
{
    MutexLock lock(mutex);
    if (newSize - count > 0) {
        int oldSize = nodes.size();
        if (newSize <= oldSize) {
            count = newSize;
        } else {
            releaseTime = Application::GetInstance()->device->timer->getRealTime();
            while (count < newSize) {
                mutex.Unlock();
                SceneNodePtr sceneNode = ConstructScene(fileName, true, factory).get();
                mutex.Lock();
                nodes.resize(count + 1, 0);
                Node *node = new (
                    "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/World/SceneNodeManager.cpp", 369, 1)
                    Node(sceneNode.get());
                nodes[count++] = node;
            }
            for (int i = 0; i < usedCount; ++i) {
                Node *swap = nodes[oldSize - 1 - i];
                nodes[oldSize - 1 - i] = nodes[count - 1 - i];
                nodes[count - 1 - i] = swap;
            }
        }
    }
}
