// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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

template <typename Iterator, typename T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    while (first != last && !(*first == value))
        ++first;
    return first;
}

template <typename T>
inline void constructItem(T *place, const T &value) { new (place) T(value); }

template <typename T>
inline void destroyItem(T *item) { item->~T(); }

template <typename T>
class list {
public:
    typedef _List_iterator<T> iterator;

    list() { reset(); }
    ~list() { release(); }

    iterator begin() { return iterator(header.next); }
    iterator end() { return iterator(&header); }
    T &front() { return *begin(); }

    void push_back(const T &value) { insertNode(end(), value); }
    void push_front(const T &value) { insertNode(begin(), value); }
    void pop_front() { eraseNode(begin()); }
    void pop_back() { eraseNode(iterator(header.previous)); }
    void erase(iterator position) { eraseNode(position); }
    void clear()
    {
        release();
        reset();
    }

    void remove(const T &value)
    {
        iterator first = begin();
        iterator last = end();
        iterator extra = last;
        while (first != last) {
            iterator next = first;
            ++next;
            if (*first == value) {
                if (&*first != &value)
                    eraseInline(first);
                else
                    extra = first;
            }
            first = next;
        }
        if (extra != last)
            eraseNode(extra);
    }

private:
    typedef _List_node<T> Node;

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
            destroyItem(&node->data);
            operator delete(node);
        }
    }
    void insertNode(iterator position, const T &value)
    {
        Node *node = static_cast<Node *>(operator new(sizeof(Node)));
        constructItem(&node->data, value);
        node->hook(position.node);
    }
    void eraseNode(iterator position)
    {
        position.node->unhook();
        Node *node = static_cast<Node *>(position.node);
        node->data.~T();
        operator delete(node);
    }

    void eraseInline(iterator position)
    {
        position.node->unhook();
        Node *node = static_cast<Node *>(position.node);
        destroyItem(&node->data);
        operator delete(node);
    }

    _List_node_base header;
};

template <typename T, typename Alloc>
class vector : private Alloc {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    typedef T *iterator;
    iterator begin() { return start; }
    iterator end() { return finish; }
    void clear() { finish = start; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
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
inline void releaseMaterial(const CMaterial *material)
{
    if (material->getReferences() == 2)
        material->removeFromRootSceneNode();
    material->drop();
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
            intrusive_ptr_release(px);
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

namespace std {

template <>
inline void constructItem(MaterialPointer *place, const MaterialPointer &value)
{
    new (place) MaterialPointer(value, MaterialPointer::CallAddRef());
}

template <>
inline void destroyItem(MaterialPointer *item)
{
    if (item->get())
        glitch::video::releaseMaterial(item->get());
}

}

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

CStreamTextureManager *CStreamTextureManager::Get()
{
    static CStreamTextureManager instance;
    return &instance;
}

void CStreamTextureManager::AddMaterialReference(const MaterialPointer &material)
{
    if (std::find(materials.begin(), materials.end(), material) == materials.end())
        materials.push_back(material);
}

void CStreamTextureManager::RemoveMaterialReference(const MaterialPointer &material)
{
    MaterialList::iterator it = std::find(materials.begin(), materials.end(), material);
    if (it != materials.end())
        materials.erase(it);
}

bool CStreamTextureManager::HasMaterialReference(CMaterial *material)
{
    for (MaterialList::iterator it = materials.begin(); it != materials.end(); ++it) {
        if (material == (*it).get())
            return true;
    }
    return false;
}

void CStreamTextureManager::AddHighResTexturesToLoad(CStreamTexture &texture, const MaterialPointer &material,
                                                     unsigned char slot)
{
    highResMutex.Lock();
    texture.attachMaterial(material, slot);
    AddMaterialReference(material);
    if (std::find(texturesToLoad.begin(), texturesToLoad.end(), &texture) == texturesToLoad.end())
        texturesToLoad.push_back(&texture);
    ++texture.users;
    highResMutex.Unlock();
}

void CStreamTextureManager::AddHighResTexturesToReload(CStreamTexture &texture)
{
    highResMutex.Lock();
    if (std::find(texturesToReload.begin(), texturesToReload.end(), &texture) == texturesToReload.end())
        texturesToReload.push_back(&texture);
    highResMutex.Unlock();
}

void CStreamTextureManager::AddHighResTexturesToUnload(CStreamTexture &texture, const MaterialPointer &material,
                                                       unsigned char slot)
{
    highResMutex.Lock();
    texture.attachMaterial(material, slot);
    RemoveMaterialReference(material);
    if (texture.users == 1) {
        if (std::find(texturesToUnload.begin(), texturesToUnload.end(), &texture) == texturesToUnload.end())
            texturesToUnload.push_back(&texture);
    }
    if (texture.users != 0)
        --texture.users;
    highResMutex.Unlock();
}

void CStreamTextureManager::RemoveHighResTexturesToLoad()
{
    highResMutex.Lock();
    texturesToLoad.pop_front();
    highResMutex.Unlock();
}

// Retail also takes the entry from the list of textures to load.
void CStreamTextureManager::RemoveHighResTexturesToUnload()
{
    highResMutex.Lock();
    texturesToLoad.pop_front();
    highResMutex.Unlock();
}

void CStreamTextureManager::RemoveHighResTexturesToReload()
{
    highResMutex.Lock();
    texturesToReload.pop_front();
    highResMutex.Unlock();
}

void CStreamTextureManager::AddUpdatedTextures(CStreamTexture &texture)
{
    updatedMutex.Lock();
    updatedTextures.push_back(&texture);
    updatedMutex.Unlock();
}

void CStreamTextureManager::RemoveUpdatedTextures()
{
    updatedMutex.Lock();
    updatedTextures.pop_back();
    updatedMutex.Unlock();
}

int CStreamTextureManager::GetAdditionalMipMapSkip() { return 0; }
