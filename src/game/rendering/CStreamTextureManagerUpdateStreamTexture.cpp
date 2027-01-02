// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// CStreamTextureManager::UpdateStreamTexture, apart from the other functions of the class because it needs the library's string layers.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
void operator delete(void *memory) throw();
inline void *operator new(size_t, void *place) throw() { return place; }
void throwLengthError(const char *message) __attribute__((noreturn));
void throwLogicError(const char *message) __attribute__((noreturn));
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);
// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace std {

template <class T>
inline bool isNullPointer(T *pointer)
{
    return pointer == 0;
}

template <class C> struct char_traits {
    static void assign(C &to, const C &from) { to = from; }
    static bool eq(const C &left, const C &right) { return left == right; }
    static int compare(const C *left, const C *right, size_t count) { return __builtin_memcmp(left, right, count); }
    static size_t length(const C *text) { return __builtin_strlen(text); }
    static C *copy(C *to, const C *from, size_t count)
    {
        return static_cast<C *>(__builtin_memcpy(to, from, count));
    }
};

struct input_iterator_tag {};
struct forward_iterator_tag : input_iterator_tag {};
struct random_access_iterator_tag : forward_iterator_tag {};
struct false_type {};

template <class Iterator>
inline ptrdiff_t distanceOf(Iterator first, Iterator last, random_access_iterator_tag)
{
    return last - first;
}

template <class Iterator>
inline ptrdiff_t distance(Iterator first, Iterator last)
{
    return distanceOf(first, last, random_access_iterator_tag());
}

// The functions and the calls between them follow libstdc++ 4.4.3: fewer layers number the temporaries in another way
// and change the order of the instructions before the loop.
template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep_base {
        size_t length;
        size_t capacity;
        int references;
    };

    struct _Rep : _Rep_base {
        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - sizeof(_Rep_base)) / sizeof(C) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        void setSharable() { this->references = 0; }
        void setLengthAndSharable(size_t count)
        {
            this->setSharable();
            this->length = count;
            Traits::assign(this->characters()[count], C());
        }
        C *characters() throw() { return reinterpret_cast<C *>(this + 1); }

        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &allocator)
        {
            if (capacity > MAX_SIZE)
                throwLengthError("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeader = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            const size_t adjusted = size + mallocHeader;
            if (adjusted > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjusted % pageSize;
                capacity += extra / sizeof(C);
                if (capacity > MAX_SIZE)
                    capacity = MAX_SIZE;
                size = (capacity + 1) * sizeof(C) + sizeof(_Rep);
            }
            void *place = GameAllocator<char>(allocator).allocate(size);
            _Rep *rep = new (place) _Rep;
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (exchangeAndAdd(&this->references, -1) <= 0)
                    _M_destroy(allocator);
        }
        void _M_destroy(const Allocator &allocator) throw()
        {
            const size_t size = sizeof(_Rep_base) + (this->capacity + 1) * sizeof(C);
            GameAllocator<char>(allocator).deallocate(reinterpret_cast<char *>(this), size);
        }
    };

    // The library derives the pointer to the text from the allocator.
    struct _Alloc_hider : Allocator {
        _Alloc_hider(C *data, const Allocator &allocator) : Allocator(allocator), data(data) {}
        C *data;
    };

public:
    static const size_t npos = static_cast<size_t>(-1);

    basic_string(const C *text, const Allocator &allocator = Allocator())
        : plus(_S_construct(text, text ? text + Traits::length(text) : text + npos, allocator), allocator)
    {
    }
    ~basic_string() { _M_rep()->_M_dispose(this->get_allocator()); }
    size_t size() const { return _M_rep()->length; }
    size_t find(const C *text, size_t position, size_t count) const
    {
        const size_t length = size();
        const C *const data = _M_data();
        if (count == 0)
            return position <= length ? position : npos;
        if (count <= length) {
            // Fitted: the int limit keeps its low number among GCC's names, which decides the operands of the compare.
            const int last = length - count;
            while (position <= static_cast<size_t>(last)) {
                const size_t next = position + 1;
                if (Traits::eq(data[position], text[0]) && Traits::compare(data + next, text + 1, count - 1) == 0)
                    return position;
                position = next;
            }
        }
        return npos;
    }
    size_t find(const C *text, size_t position = 0) const { return find(text, position, Traits::length(text)); }
    Allocator get_allocator() const { return plus; }

private:
    C *_M_data() const { return plus.data; }
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(_M_data())[-1]; }
    static _Rep &_S_empty_rep() { return _Rep::_S_empty_rep(); }

    // Stand-in: "used" stands for the other string functions of the retail unit that call this one. GCC then expands it late, which gives the order of
    // the two branches.
    __attribute__((used)) static void _M_copy(C *to, const C *from, size_t count)
    {
        if (count == 1)
            Traits::assign(*to, *from);
        else
            Traits::copy(to, from, count);
    }
    static void _S_copy_chars(C *to, const C *first, const C *last) { _M_copy(to, first, last - first); }

    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator)
    {
        return _S_construct_aux(first, last, allocator, false_type());
    }
    template <class Iterator>
    static C *_S_construct_aux(Iterator first, Iterator last, const Allocator &allocator, false_type)
    {
        return _S_construct(first, last, allocator, random_access_iterator_tag());
    }
    template <class Iterator>
    static bool isEmpty(Iterator first, Iterator last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return true;
        return false;
    }
    template <class Iterator>
    static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator, forward_iterator_tag)
    {
        // Fitted: "first == last" repeats a part of isEmpty(). GCC removes it, but it lowers the estimate for this block.
        if (first == last && isEmpty(first, last, allocator))
            return _S_empty_rep().characters();
        // Fitted: the library compares the two pointers here, "first != last". For a null text the constructor passes text + npos as the
        // end, so the distance is -1 and the question is the same. GCC removes the test, but it lowers the estimate for the error.
        if (__builtin_expect(isNullPointer(first) && distance(first, last) < 0, 0))
            throwLogicError("basic_string::_S_construct NULL not valid");
        const size_t length = static_cast<size_t>(distance(first, last));
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        _S_copy_chars(rep->characters(), first, last);
        rep->setLengthAndSharable(length);
        return rep->characters();
    }

    _Alloc_hider plus;
};

}

namespace __gnu_cxx {
template <typename Pointer, typename Container>
class __normal_iterator {
public:
    __normal_iterator() : current(Pointer()) {}
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(**(Pointer *)0) &operator*() const { return *current; }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <typename P, typename C>
inline bool operator!=(const __normal_iterator<P, C> &left, const __normal_iterator<P, C> &right)
{
    return left.base() != right.base();
}
}

namespace std {
template <typename Iterator, typename Predicate>
Iterator find_if(Iterator first, Iterator last, Predicate predicate);

struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;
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
    bool operator!=(const _List_iterator &other) const { return node != other.node; }

    _List_node_base *node;
};

template <typename T>
class list {
public:
    typedef _List_iterator<T> iterator;

    iterator begin() { return iterator(header.next); }
    iterator end() { return iterator(&header); }

private:
    _List_node_base header;
};

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace glf {
class Mutex {
public:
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

namespace video {
class ITexture;
class CMaterial;
void intrusive_ptr_add_ref(const ITexture *texture);
void intrusive_ptr_add_ref(const CMaterial *material);
void intrusive_ptr_release(const ITexture *texture);
void intrusive_ptr_release(const CMaterial *material);
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;
// Stand-in: without this explicit instance the inliner works in another order.
template size_t std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::find(const char *, size_t) const;

// std::string::find() for a complete text and position 0. Unnamed in retail (0x4a1844); the name is inferred.
size_t findText(const String &string, const char *text);

namespace boost {
template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    // Stand-in: "used" makes GCC expand it late, as with the release of a texture.
    __attribute__((used)) void reset()
    {
        T *const previous = px;
        px = 0;
        if (previous)
            intrusive_ptr_release(previous);
    }

private:
    T *px;
};

// Retail calls this one.
template <>
intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();

template <bool Condition, class T = void>
struct enable_if_c {
    typedef T type;
};
template <class T>
struct enable_if_c<false, T> {
};
template <class Condition, class T = void>
struct enable_if : enable_if_c<Condition::value, T> {
};
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

template <class T>
class ISharedMemoryBlockHeader {
};

namespace video {
class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    void removeFromTextureManager() const;

    unsigned char unknown_08[0x34 - 0x08];
    unsigned short id; // In the texture manager.
    unsigned char unknown_36[0x50 - 0x36];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 }; // Name of the value inferred.

class CTextureManager {
public:
    const char *getTextureFileName(unsigned short id) const;
};

class IVideoDriver {
public:
    CTextureManager *getTextureManager() const { return textureManager; }

private:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short start, bool unknown) const;
};

namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    getParameter(unsigned short id, unsigned int index, T &value) const;
};
}

class CMaterial : public IReferenceCountedBase,
                  public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short start, bool unknown) const
    {
        return renderer->getParameterID(type, start, unknown);
    }

    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

inline void intrusive_ptr_add_ref(const ITexture *texture) { raiseReferences(texture, 1); }
inline void intrusive_ptr_add_ref(const CMaterial *material) { raiseReferences(material, 1); }

// Stand-in: "used" makes GCC expand it late, so that it is still a call when the frequencies are estimated.
__attribute__((used)) inline void intrusive_ptr_release(const ITexture *texture)
{
    if (lowerReferences(texture, 1) == 0) {
        delete texture;
    } else if (texture->references == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
    }
}

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0) {
        // Unlike a delete expression, this has no null test. The branch order in retail shows that.
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}
}
}

typedef boost::intrusive_ptr<glitch::video::CMaterial> MaterialPointer;
// Stand-in, as with the instance of find() above.
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;
typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;

glitch::video::IVideoDriver *GetVideoDriver();

class CStreamTexture;

// Finds the streamed texture of a low resolution texture.
struct correspondTo {
    explicit correspondTo(const glitch::video::ITexture *texture) : texture(texture) {}

    const glitch::video::ITexture *texture;
};

class CStreamTextureManager {
public:
    enum Action { ACTION_LOAD, ACTION_UNLOAD }; // Names inferred.

    void updateTexture(const String &name, const TexturePointer &texture, const MaterialPointer &material,
        unsigned char parameter, int action);
    void UpdateStreamTexture(const MaterialPointer &material, int action);
    void AddHighResTexturesToLoad(CStreamTexture &texture, const MaterialPointer &material, unsigned char parameter);
    void AddHighResTexturesToUnload(CStreamTexture &texture, const MaterialPointer &material, unsigned char parameter);

private:
    typedef std::list<CStreamTexture *> TextureList;
    typedef std::list<MaterialPointer> MaterialList;
    typedef std::vector<CStreamTexture *, GameAllocator<CStreamTexture *> > TextureVector;

    bool loading;
    unsigned char lightmap;
    float lightmapAlpha; // Name inferred.
    int unknown_08;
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

// Only these kinds of textures are streamed. Name inferred.
inline bool isStreamed(const String &name)
{
    if (name.find("atlas") == String::npos && findText(name, "night") == String::npos
            && findText(name, "lightmap") == String::npos && findText(name, "reflection") == String::npos)
        return false;
    return true;
}

// Holds a lock until the end of the scope.
class MutexLock {
public:
    explicit MutexLock(glf::Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
    ~MutexLock() { mutex.Unlock(); }

private:
    glf::Mutex &mutex;
};

// Requests or releases the detailed form of one texture. Stand-in: "used" makes GCC expand it late. Name inferred.
__attribute__((used)) inline void CStreamTextureManager::updateTexture(const String &name, const TexturePointer &texture,
    const MaterialPointer &material, unsigned char parameter, int action)
{
    if (!isStreamed(name))
        return;
    // Its place in front of the lock decides the stack slot of the lock's address.
    TextureVector::iterator found;
    MutexLock lock(texturesMutex);
    found = std::find_if(textures.begin(), textures.end(), correspondTo(texture.get()));
    if (!(found != textures.end()))
        return;
    switch (action) {
    case ACTION_LOAD:
        AddHighResTexturesToLoad(**found, material, parameter);
        break;
    case ACTION_UNLOAD:
        AddHighResTexturesToUnload(**found, material, parameter);
        break;
    }
}

// Finds the next texture of the material; 255 says that there is none. Stand-in: "used" makes GCC expand it late. Name inferred.
__attribute__((used)) static inline unsigned char findNext(const MaterialPointer &material, unsigned char parameter, TexturePointer &texture)
{
    if (parameter == 255)
        return parameter;
    bool more = true;
    while (more && !texture.get()) {
        parameter = material->getParameterID(glitch::video::ESPT_TEXTURE, parameter + 1, true);
        more = parameter != 255;
        if (more)
            material->getParameter(parameter, 0, texture);
        else
            texture.reset();
    }
    return parameter;
}

// Requests or releases the detailed form of every texture of the material that is streamed.
void CStreamTextureManager::UpdateStreamTexture(const MaterialPointer &material, int action)
{
    TexturePointer texture;
    unsigned char parameter = material->getParameterID(glitch::video::ESPT_TEXTURE, 0, true);
    material->getParameter(parameter, 0, texture);
    while (texture.get()) {
        const unsigned short id = texture->id;
        const String name(GetVideoDriver()->getTextureManager()->getTextureFileName(id));
        updateTexture(name, texture, material, parameter, action);
        texture.reset();
        parameter = findNext(material, parameter, texture);
    }
}
