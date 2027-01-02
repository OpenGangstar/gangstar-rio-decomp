#ifndef CSTREAMTEXTURE_H
#define CSTREAMTEXTURE_H

// Partial layouts. CStreamTexture.cpp declares the forms of the containers that its own functions need.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

typedef unsigned int size_t;

void *operator new(size_t size);
void operator delete(void *memory);
inline void *operator new(size_t, void *place) throw() { return place; }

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
    // The conversion of the library; a test through it gives other branch predictions than a test of get().
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }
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
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}

class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    int setAlphaTexture(const boost::intrusive_ptr<ITexture> &texture, int unknown);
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

// The body of intrusive_ptr_release(), where retail inlined it; the name is inferred. "used" keeps the original body out of
// line, which decides how the branches of the expanded copies are predicted.
__attribute__((used)) inline void releaseMaterial(const CMaterial *material)
{
    if (material->referenceCount == 2)
        material->removeFromRootSceneNode();
    if (atomicDecrement(&material->referenceCount, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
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
    bool operator==(const MaterialSlot &other) const
    {
        return material.get() == other.material.get() && parameter == other.parameter;
    }

    MaterialPointer material;
    unsigned char parameter;
};

struct ListNode {
    void hook(ListNode *position); // not named in retail
    void unhook();                 // not named in retail

    ListNode *next;
    ListNode *previous;
};

// The part of libstdc++'s list that this file uses. As in the library, the base class owns the nodes and keeps the end
// node in a structure of its own; ~CStreamTexture() depends on this.
template <class T> struct ListNodeOf : ListNode {
    ListNodeOf(const T &value) : data(value) {}
    T data;
};

template <class T> class ListBase {
protected:
    typedef ListNodeOf<T> Node;
    struct Impl {
        ListNode node;
    };

    ~ListBase() { destroyNodes(); }
    void destroyNodes()
    {
#ifdef LIST_LOCAL_END // only the unfinished CStreamTexture::updateMaterials needs this form
        Node *const end = static_cast<Node *>(&this->impl.node);
        Node *node = static_cast<Node *>(this->impl.node.next);
        while (node != end) {
#else
        Node *node = static_cast<Node *>(this->impl.node.next);
        while (node != &this->impl.node) {
#endif
            Node *current = node;
            node = static_cast<Node *>(node->next);
            destroy(&current->data);
            putNode(current);
        }
    }
    void destroy(T *data)
    {
        if (data->material.px)
            releaseMaterial(data->material.px);
    }
    void putNode(Node *node) { ::operator delete(node); }

    Impl impl;
};

template <class T> class List : protected ListBase<T> {
    typedef typename ListBase<T>::Node Node;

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

        ListNode *node;
    };

    void clear()
    {
        this->destroyNodes();
        this->impl.node.next = &this->impl.node;
        this->impl.node.previous = &this->impl.node;
    }
    size_t size() const
    {
        return distance(const_cast<List *>(this)->begin(), const_cast<List *>(this)->end());
    }
    static int distance(iterator first, iterator last)
    {
#ifdef LIST_LOCAL_END
        size_t count = 0;
#else
        int count = 0;
#endif
        while (first != last) {
            ++first;
            ++count;
        }
        return count;
    }
    iterator begin() { return iterator(this->impl.node.next); }
    iterator end() { return iterator(&this->impl.node); }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(::operator new(sizeof(Node)));
        if (T *slot = static_cast<T *>(static_cast<void *>(&node->data))) {
            slot->material.px = value.material.px;
            if (slot->material.px)
                glitch::intrusive_ptr_add_ref(slot->material.px);
            slot->parameter = value.parameter;
        }
        node->hook(&this->impl.node);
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
                // The value may be part of the list, so its own node goes last.
                if (&*first != &value) {
                    Node *node = static_cast<Node *>(first.node);
                    node->unhook();
                    if (node->data.material.px)
                        releaseMaterial(node->data.material.px);
                    ::operator delete(node);
                } else {
                    extra = first;
                }
            }
            first = next;
        }
        if (extra != last) {
            Node *node = static_cast<Node *>(extra.node);
            node->unhook();
            if (node->data.material.px)
#ifdef LIST_RELEASE_IN_LINE // retail expands this call in CStreamTexture::updateMaterials
                releaseMaterial(node->data.material.px);
#else
                intrusive_ptr_release(node->data.material.px);
#endif
            ::operator delete(node);
        }
    }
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
    ~GameAllocator() throw() {} // written, as in the library; it shapes the blocks of CStreamTexture::loadHighResMipmaps
};

void throwLengthError(const char *message) __asm__("_ZSt20__throw_length_errorPKc") __attribute__((noreturn));

namespace std {
template <class T> struct char_traits {
    static size_t length(const T *text) { return __builtin_strlen(text); }
};

// The part of libstdc++'s shared string that these files use. The functions without a body are the ones retail calls.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *_M_grab(const Allocator &first, const Allocator &second);
        void _M_dispose(const Allocator &allocator);
        void setLengthAndSharable(size_t newLength)
        {
            references = 0;
            length = newLength;
            reinterpret_cast<T *>(this + 1)[newLength] = T();
        }

        static size_t _S_empty_rep_storage[];
        size_t length;
        size_t capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<T *>(&_Rep::_S_empty_rep() + 1)) {}
    explicit basic_string(const Allocator &) : data(reinterpret_cast<T *>(&_Rep::_S_empty_rep() + 1)) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    // Retail has a separate copy of this constructor. "used" keeps one, which decides the stack slots of the allocators.
    __attribute__((used)) basic_string(const basic_string &other) : data(other.copy(Allocator())) {}
    T *copy(const Allocator &first) const { return rep()->_M_grab(Allocator(), first); }
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    basic_string &operator=(const basic_string &other);
    size_t size() const { return rep()->length; }
    const T *c_str() const { return data; }
    void reserve(size_t count);
    basic_string &append(const basic_string &other);
    basic_string &append(const T *text, size_t count)
    {
        if (count) {
            if (0x3ffffffc - size() < count)
                throwLengthError("basic_string::append");
            const size_t newLength = count + size();
            const _Rep *const own = rep();
            if (newLength > own->capacity || own->references > 0) {
                if (isDisjunct(text)) {
                    reserve(newLength);
                } else {
                    const size_t offset = text - data;
                    reserve(newLength);
                    text = data + offset;
                }
            }
            _M_copy(data + size(), text, count);
            rep()->setLengthAndSharable(newLength);
        }
        return *this;
    }

private:
    static void _M_copy(T *target, const T *source, size_t count);
    bool isDisjunct(const T *text) const
    {
        if (text < data || data + size() < text)
            return true;
        return false;
    }
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};

template <class T, class Traits, class Allocator>
__attribute__((used)) inline basic_string<T, Traits, Allocator> operator+(const T *left, const basic_string<T, Traits, Allocator> &right)
{
    const size_t length = Traits::length(left);
    Allocator allocator;
    basic_string<T, Traits, Allocator> result(allocator);
    result.reserve(length + right.size());
    result.append(left, length);
    result.append(right);
    return result;
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    bool HasMaterialReference(glitch::video::CMaterial *material);

    unsigned char unknown_000[216];
    unsigned long long memoryUsage; // the name is inferred
};

class CStreamTexture {
public:
    ~CStreamTexture();
    void attachMaterial(MaterialPointer material, unsigned char parameter);
    TexturePointer getLowResTexture();
    TexturePointer getHighResTexture();
    void updateLowResTexture(int index);
    void updateAlphaTexture(int index);
    bool update();
    void updateMaterials(TexturePointer &texture);
    void cleanAlphaTexture();
    bool loadHighResMipmaps(bool unknown);
    void loadHighResTextureFromStream();
    TexturePointer getTextureFromStream(MemoryMappedFileRead &file, const String &name, const String &suffix, int level,
                                        bool unknown);

private:
    // The low resolution texture before the one at the index; there are four.
    static int previous(int index) { return index == 0 ? 3 : index - 1; } // the name is inferred

    MemoryMappedFileRead files[6];
    glf::Mutex mutex;
    String texturePath;
    String unknown_07c;
    unsigned short unknown_080;
    int state; // the name is inferred
    unsigned char unknown_088[8];
    unsigned int memorySize; // the name is inferred
    unsigned char currentIndex; // the name is inferred
    bool unknown_095;
    unsigned char unknown_096[2];
    TexturePointer lowResTexture;
    TexturePointer highResTexture;
    TexturePointer alphaTexture;
    TextureVector lowResTextures;
    List<MaterialSlot> materials;
    unsigned char unknown_0b8[20];
    bool hasLowResTextures; // the name is inferred
};

#endif
