// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The destructor, apart from CStreamTextureManager.cpp because it needs containers with base classes.
// Partial layouts; members named unknown_ and most other member names are inferred.
// The list follows libstdc++, whose two link functions are unnamed in retail.
#include <stddef.h>

void CustomFree(void *memory, int unknown);
void operator delete(void *memory) throw();
void *operator new(size_t size);
inline void *operator new(size_t, void *place) throw() { return place; }

extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace std {

template <typename T>
class allocator {
};

struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position) throw();
    void unhook() throw();
};

template <typename T>
struct _List_node : _List_node_base {
    T data;
};

template <typename T>
struct _List_iterator {
    explicit _List_iterator(_List_node_base *node) : node(node) {}
    T &operator*() const { return static_cast<_List_node<T> *>(node)->data; }
    _List_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const _List_iterator &other) const { return node == other.node; }
    bool operator!=(const _List_iterator &other) const { return node != other.node; }

    _List_node_base *node;
};

template <typename T>
class _List_base {
protected:
    typedef _List_node<T> Node;

    _List_base() { reset(); }
    ~_List_base()
    {
        // The same loop as release(); retail's comparison shows the conversion of the end.
        Node *current = static_cast<Node *>(header.next);
        while (current != static_cast<Node *>(&header)) {
            Node *node = current;
            current = static_cast<Node *>(current->next);
            node->data.~T();
            operator delete(node);
        }
    }
    void reset()
    {
        header.next = &header;
        header.previous = &header;
    }
    void release()
    {
        Node *current = static_cast<Node *>(header.next);
        while (current != &header) {
            Node *node = current;
            current = static_cast<Node *>(current->next);
            node->data.~T();
            operator delete(node);
        }
    }

    _List_node_base header;
};

template <typename T>
class list : protected _List_base<T> {
    typedef typename _List_base<T>::Node Node;
    using _List_base<T>::header;
    using _List_base<T>::release;
    using _List_base<T>::reset;

public:
    typedef _List_iterator<T> iterator;

    iterator begin() { return iterator(header.next); }
    iterator end() { return iterator(&header); }
    T &front() { return *begin(); }

    void clear()
    {
        release();
        reset();
    }
};

template <typename Pointer, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(**(Pointer *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <typename P, typename C>
inline bool operator!=(const __normal_iterator<P, C> &a, const __normal_iterator<P, C> &b)
{
    return a.base() != b.base();
}

template <typename T, typename Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : start(0), finish(0), endOfStorage(0) {}
        T *start;
        T *finish;
        T *endOfStorage;
    };
    ~_Vector_base()
    {
        if (impl.start)
            CustomFree(impl.start, 0);
    }
    _Vector_impl impl;
};

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
    using _Vector_base<T, Alloc>::impl;

public:
    typedef __normal_iterator<T *, vector> iterator;
    ~vector() {}
    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
    unsigned int size() const { return impl.finish - impl.start; }
    bool empty() const { return impl.start == impl.finish; }
    T &operator[](unsigned int i) { return impl.start[i]; }
    void clear() { impl.finish = impl.start; }
};

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

namespace glf {
class Mutex {
public:
    Mutex();
    ~Mutex();
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[0x30];
};

// Holds a mutex while it exists. Name inferred.
class ScopedLock {
public:
    ScopedLock(Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
    ~ScopedLock() { mutex.Unlock(); }

private:
    Mutex &mutex;
};
}

namespace glitch {

class IReferenceCountedBase {
public:
    int references;
};

// Unnamed in retail: change a counter and return its new value.
int raiseReferences(const IReferenceCountedBase *object, int amount);
int lowerReferences(const IReferenceCountedBase *object, int amount);

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);

namespace video {

class CMaterial : public IReferenceCountedBase {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;
    int getReferences() const { return references; }
    bool drop() const
    {
        if (lowerReferences(this, 1) == 0) {
            delete this;
            return true;
        }
        return false;
    }
};

void intrusive_ptr_release(const CMaterial *material);

// Retail inlines the counter changes in some places and calls the two functions above in others.
template <typename Material>
inline void releaseMaterial(const Material *material)
{
    if (material->getReferences() == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0) {
        material->~Material();
        operator delete(const_cast<Material *>(material));
    }
}

}
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            raiseReferences(px, 1);
    }
    struct CallAddRef {};
    intrusive_ptr(const intrusive_ptr &other, CallAddRef) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            releaseMaterial(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};

template <typename T>
inline bool operator==(const intrusive_ptr<T> &left, const intrusive_ptr<T> &right)
{
    return left.get() == right.get();
}

}

using glitch::video::CMaterial;
typedef boost::intrusive_ptr<CMaterial> MaterialPointer;
// Delays the inlining of the release until after that of the destructor, as in retail.
extern template void glitch::video::releaseMaterial(const CMaterial *);

class CStreamTexture {
public:
    ~CStreamTexture();
    void attachMaterial(MaterialPointer material, unsigned char slot);

    unsigned char unknown_00[0x80];
    unsigned short users; // Meaning inferred.
};

class CStreamTextureManager {
public:
    CStreamTextureManager();
    ~CStreamTextureManager();
    static CStreamTextureManager *Get();

    void CleanUpMaterialReferences();
    void AddMaterialReference(const MaterialPointer &material);
    void RemoveMaterialReference(const MaterialPointer &material);
    bool HasMaterialReference(CMaterial *material);
    void AddHighResTexturesToLoad(CStreamTexture &texture, const MaterialPointer &material, unsigned char slot);
    void AddHighResTexturesToReload(CStreamTexture &texture);
    void AddHighResTexturesToUnload(CStreamTexture &texture, const MaterialPointer &material, unsigned char slot);
    void RemoveHighResTexturesToLoad();
    void RemoveHighResTexturesToUnload();
    void RemoveHighResTexturesToReload();
    void AddUpdatedTextures(CStreamTexture &texture);
    void RemoveUpdatedTextures();
    void clearAll();
    int GetAdditionalMipMapSkip();

private:
    typedef std::list<CStreamTexture *> TextureList;
    typedef std::list<MaterialPointer> MaterialList;
    typedef std::vector<CStreamTexture *, GameAllocator<CStreamTexture *> > TextureVector;

    int unknown_00[3];
    glf::Mutex highResMutex;
    TextureList texturesToLoad;
    TextureList texturesToUnload;
    TextureList texturesToReload;
    glf::Mutex updatedMutex;
    TextureList updatedTextures;
    MaterialList materials;
    glf::Mutex texturesMutex;
    TextureVector textures;
};

CStreamTextureManager::~CStreamTextureManager()
{
    for (TextureVector::iterator it = textures.begin(); it != textures.end(); ++it)
        delete *it;
    textures.clear();
}
