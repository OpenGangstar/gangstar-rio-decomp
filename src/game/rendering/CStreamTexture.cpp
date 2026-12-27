// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

typedef unsigned int size_t;

void *operator new(size_t size);
void operator delete(void *memory);
inline void *operator new(size_t, void *place) { return place; }

// Not named in retail.
int atomicIncrement(int volatile *value, int amount);
int atomicDecrement(int volatile *value, int amount); // the count that is left

namespace glitch {
class IReferenceCountedBase {
public:
    mutable int volatile referenceCount;
};

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_add_ref(const IReferenceCountedBase *object);

// The same work, where retail inlined it; the name is inferred.
inline void addReference(const IReferenceCountedBase *object)
{
    atomicIncrement(&object->referenceCount, 1);
}

namespace video {
class ITexture;
class CMaterial;
void intrusive_ptr_release(const ITexture *texture);
void intrusive_ptr_release(const CMaterial *material);
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            glitch::addReference(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other);
    intrusive_ptr &operator=(T *other);
    void assign(const intrusive_ptr &other) // the assignment, where retail inlined it
    {
        intrusive_ptr(other).swap(*this);
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }

    T *px;
};
template <> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace boost {
template <bool Condition, class T = void> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {};
template <class Condition, class T = void> struct enable_if : enable_if_c<Condition::value, T> {};
}

namespace glitch {
template <class T> class ISharedMemoryBlockHeader {};

namespace video {
namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};
template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T &value) const;
};
}

class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    void setAlphaTexture(const boost::intrusive_ptr<ITexture> &texture, int unknown);
    void removeFromTextureManager() const;

    unsigned char unknown_08[72];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

class CMaterial : public IReferenceCountedBase, public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;
};

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (atomicDecrement(&texture->referenceCount, 1) == 0) {
        delete texture;
    } else if (texture->referenceCount == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
    }
}

// The body of intrusive_ptr_release(), where retail inlined it; the name is inferred.
inline void releaseMaterial(const CMaterial *material)
{
    if (material->referenceCount == 2)
        material->removeFromRootSceneNode();
    if (atomicDecrement(&material->referenceCount, 1) == 0)
        delete material;
}
}
}

namespace glf {
class Mutex {
public:
    ~Mutex();
    void Lock();
    void Unlock();

private:
    int unknown_00[12];
};
}

class MemoryMappedFileRead {
public:
    ~MemoryMappedFileRead();

private:
    int unknown_00[3];
};

typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;
typedef boost::intrusive_ptr<glitch::video::CMaterial> MaterialPointer;

struct MaterialSlot { // the name is inferred
    MaterialSlot(MaterialPointer material, unsigned char parameter) : material(material), parameter(parameter) {}

    MaterialPointer material;
    unsigned char parameter;
};

struct ListNode {
    void hook(ListNode *position); // not named in retail

    ListNode *next;
    ListNode *previous;
};

// The part of libstdc++'s list that this file uses.
template <class T> class List {
    struct Node : ListNode {
        Node(const T &value) : data(value) {}
        T data;
    };

public:
    class iterator {
    public:
        iterator(ListNode *node) : node(node) {}
        T &operator*() const { return static_cast<Node *>(node)->data; }
        T *operator->() const { return &static_cast<Node *>(node)->data; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }
        bool operator==(const iterator &other) const { return node == other.node; }

    private:
        ListNode *node;
    };

    ~List() { clear(); }
    iterator begin() { return iterator(head.next); }
    iterator end() { return iterator(&head); }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(::operator new(sizeof(Node)));
        if (T *slot = static_cast<T *>(static_cast<void *>(&node->data))) {
            slot->material.px = value.material.px;
            if (slot->material.px)
                glitch::intrusive_ptr_add_ref(slot->material.px);
            slot->parameter = value.parameter;
        }
        node->hook(&head);
    }

private:
    void clear()
    {
        Node *node = static_cast<Node *>(head.next);
        while (node != &head) {
            Node *current = node;
            node = static_cast<Node *>(node->next);
            if (current->data.material.px)
                releaseMaterial(current->data.material.px);
            ::operator delete(current);
        }
    }

    ListNode head;
};

// The part of libstdc++'s vector that this file uses.
struct TextureVectorBase {
    ~TextureVectorBase()
    {
        if (first)
            ::operator delete(first);
    }

    TexturePointer *first;
    TexturePointer *last;
    TexturePointer *limit;
};

class TextureVector : private TextureVectorBase {
public:
    ~TextureVector() { destroy(first, last); }
    TexturePointer &operator[](size_t index) { return first[index]; }

private:
    static void destroy(TexturePointer *from, TexturePointer *to)
    {
        for (; from != to; ++from)
            if (from->px)
                intrusive_ptr_release(from->px);
    }
};

class MutexLock { // the name is inferred
public:
    MutexLock(glf::Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
    ~MutexLock() { mutex.Unlock(); }

private:
    glf::Mutex &mutex;
};

template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        void _M_dispose(const Allocator &allocator);
        T *_M_grab(const Allocator &first, const Allocator &second);
        size_t length;
        size_t capacity;
        int references;
    };

public:
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    basic_string &operator=(const basic_string &other)
    {
        if (data != other.data) {
            const Allocator allocator;
            T *text = other.rep()->_M_grab(allocator, Allocator());
            rep()->_M_dispose(allocator);
            data = text;
        }
        return *this;
    }
    void appendText(const T *text); // not named in retail
    const T *c_str() const { return data; }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {};
typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > stringc;
}
}

class CStreamTexture {
public:
    ~CStreamTexture();
    void attachMaterial(MaterialPointer material, unsigned char parameter);
    void findTexturePath(const String &directory, const glitch::core::stringc &name);
    TexturePointer getLowResTexture();
    TexturePointer getHighResTexture();
    void updateLowResTexture(int index);
    void updateAlphaTexture(int index);
    void cleanAlphaTexture();

private:
    // The low resolution texture before the one at the index; there are four.
    static int previous(int index) { return index == 0 ? 3 : index - 1; } // the name is inferred

    MemoryMappedFileRead files[6];
    glf::Mutex mutex;
    String texturePath;
    String unknown_07c;
    unsigned char unknown_080[20];
    unsigned char currentIndex; // the name is inferred
    unsigned char unknown_095[3];
    TexturePointer lowResTexture;
    TexturePointer highResTexture;
    TexturePointer alphaTexture;
    TextureVector lowResTextures;
    List<MaterialSlot> materials;
    unsigned char unknown_0b8[20];
    bool hasLowResTextures; // the name is inferred
};

void CStreamTexture::findTexturePath(const String &directory, const glitch::core::stringc &name)
{
    texturePath = directory;
    texturePath.appendText("/");
    texturePath.appendText(name.c_str());
}

TexturePointer CStreamTexture::getLowResTexture() { return lowResTexture; }

TexturePointer CStreamTexture::getHighResTexture() { return highResTexture; }

void CStreamTexture::updateAlphaTexture(int)
{
    if (!hasLowResTextures)
        return;
    alphaTexture = highResTexture.get();
    highResTexture->setAlphaTexture(TexturePointer(alphaTexture.get()), 0);
}

void CStreamTexture::cleanAlphaTexture()
{
    alphaTexture.assign(lowResTextures[previous(currentIndex)]);
    highResTexture->setAlphaTexture(TexturePointer(alphaTexture), 0);
}
