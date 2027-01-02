// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: the instructions agree up to the order of the first stores. Retail keeps the address of the GOT in r1
// and stores it later, and it puts the block of ACTION_UNLOAD before the three searches after "atlas".
// The explicit instances matter: without them the inliner works earlier and the cold blocks have another order.
// 1,456 bytes, retail 1,452. Tried: constructor forms with and without isNullPointer(), all sets of the two explicit
// instances, "if" for the switch, other search loops, the four tests in the function itself, and other loop exits.
// Round 9: read again, no new form. The slots of the material action, the "tlas" text and the mutex address are also
// exchanged on the stack.
// Round 11, four attempts: "used" on the general find(), on both find() members, and a local copy of the text pointer in
// find() with and without "used". All stay at 1,456 bytes; retail's "cmp last, position" in the search loop remains open.
// Round 12, 6 attempts, in scratch copies with the original <string> header; the code below is unchanged. 0x4a1844 is no
// function of the source: GCC makes it itself as "find.clone.0", the copy of find(text, position) for position 0. That needs
// four times name.find("...") in isStreamed() and no explicit instance of find(). 1: header alone, 1,224 bytes.
// 2: constructor, _S_construct and _S_create inline, 1,456. 3: name.find() for all texts, 1,636. 4: unit limit 530, so that
// only the first search is expanded, 1,468. 5: without the explicit instance, 1,456: retail's calls, with the clone.
// 6: isStreamed() as a static function without "inline", the same.
// Still different: the operands of the compare in the search, the block of ACTION_UNLOAD, and in retail the offset of the
// empty string representation is spilled to the stack where it has a register here.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
void operator delete(void *memory) throw();
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);
// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template <class T>
class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

// The parts of libstdc++ 4.4.3 that this file uses.
namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits {
    static bool eq(const T &left, const T &right) { return left == right; }
    static int compare(const T *left, const T *right, size_t count) { return __builtin_memcmp(left, right, count); }
};

template <class T, class Traits, class Allocator>
class basic_string {
public:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - 3 * sizeof(size_t)) / sizeof(T) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *text() { return reinterpret_cast<T *>(this + 1); }
        void setSharable() { references = 0; }
        void setLengthAndSharable(size_t size)
        {
            setSharable();
            length = size;
            text()[size] = 0;
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
        {
            if (capacity > MAX_SIZE)
                __throw_length_error("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeaderSize = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            const size_t adjustedSize = size + mallocHeaderSize;
            if (adjustedSize > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjustedSize % pageSize;
                capacity += extra / sizeof(T);
                if (capacity > MAX_SIZE)
                    capacity = MAX_SIZE;
                size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            }
            _Rep *rep = static_cast<_Rep *>(CustomAlloc(size));
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        void _M_destroy() throw() { CustomFree(this, 0); }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator())
        : data(construct(text, text ? text + __builtin_strlen(text) : text + size_t(-1), allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    size_t size() const { return rep()->length; }
    // The search of the general form, where retail inlined it.
    size_t find(const T *text, size_t position, size_t count) const
    {
        const size_t length = size();
        if (count == 0)
            return position <= length ? position : npos;
        if (count <= length)
            for (; position <= length - count; ++position)
                if (Traits::eq(data[position], text[0])
                    && Traits::compare(data + position + 1, text + 1, count - 1) == 0)
                    return position;
        return npos;
    }

    size_t find(const T *text, size_t position = 0) const { return find(text, position, __builtin_strlen(text)); }

    static const size_t npos = static_cast<size_t>(-1);

private:
    static T *construct(const T *first, const T *last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return _Rep::empty().text();
        if (__builtin_expect(first == 0 && first != last, false))
            __throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        copy(rep->text(), first, length);
        rep->setLengthAndSharable(length);
        return rep->text();
    }
    static void copy(T *destination, const T *source, size_t count)
    {
        if (count != 1)
            __builtin_memcpy(destination, source, count);
        else
            *destination = *source;
    }
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

}

namespace __gnu_cxx {
template <typename Pointer, typename Container>
class __normal_iterator {
public:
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
template size_t std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::find(const char *, size_t) const;
template std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::basic_string(const char *, const GameAllocator<char> &);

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
    void reset()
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

inline void intrusive_ptr_release(const ITexture *texture)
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
    return name.find("atlas") != String::npos || findText(name, "night") != String::npos
            || findText(name, "lightmap") != String::npos || findText(name, "reflection") != String::npos;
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
        if (isStreamed(name)) {
            texturesMutex.Lock();
            TextureVector::iterator found =
                std::find_if(textures.begin(), textures.end(), correspondTo(texture.get()));
            if (found != textures.end()) {
                switch (action) {
                case ACTION_LOAD:
                    AddHighResTexturesToLoad(**found, material, parameter);
                    break;
                case ACTION_UNLOAD:
                    AddHighResTexturesToUnload(**found, material, parameter);
                    break;
                }
            }
            texturesMutex.Unlock();
        }
        texture.reset();
        if (parameter != 255) while (parameter != 255 && !texture.get()) {
            parameter = material->getParameterID(glitch::video::ESPT_TEXTURE, parameter + 1, true);
            if (parameter == 255)
                texture.reset();
            else
                material->getParameter(parameter, 0, texture);
        }
    }
}
