// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=240
// Retail reached GCC's inlining limit in the larger source file: the release of a texture is inlined in the second loop
// and called in the first. The two parameters reproduce that limit.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

void operator delete(void *memory) throw();
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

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

template <typename T>
class GameAllocator {
};

namespace glf {
class Mutex {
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

private:
    T *px;
};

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

    unsigned char unknown_08[72];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(const char *name, unsigned short start) const;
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
typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;

enum { STREAM_LOADED = 1 }; // Name inferred.

class CStreamTexture {
public:
    void updateLowResTexture(int lightmap);
    void updateAlphaTexture(int lightmap);

    unsigned char unknown_00[0x84];
    int state;
};

// Finds the streamed texture of a low resolution texture.
struct correspondTo {
    explicit correspondTo(const glitch::video::ITexture *texture) : texture(texture) {}

    const glitch::video::ITexture *texture;
};

class CStreamTextureManager {
public:
    void SetLightmapId(int id, float alpha);
    void AddHighResTexturesToReload(CStreamTexture &texture);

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

// Every known material gets the textures of the new light map.
void CStreamTextureManager::SetLightmapId(int id, float alpha)
{
    if (lightmapAlpha > 0.0f && alpha <= 0.0f) {
        for (MaterialList::iterator it = materials.begin(); it != materials.end(); ++it) {
            MaterialPointer material = *it;
            const unsigned char parameter = material->renderer->getParameterID("LightMapSampler", 0);
            TexturePointer texture;
            material->getParameter(parameter, 0, texture);
            TextureVector::iterator found =
                std::find_if(textures.begin(), textures.end(), correspondTo(texture.get()));
            if (found != textures.end() && (*found)->state == STREAM_LOADED)
                (*found)->updateAlphaTexture(lightmap);
        }
    }
    lightmapAlpha = alpha;
    if (lightmap != id) {
        lightmap = id;
        for (MaterialList::iterator it = materials.begin(); it != materials.end(); ++it) {
            MaterialPointer material = *it;
            const unsigned char parameter = material->renderer->getParameterID("LightMapSampler", 0);
            TexturePointer texture;
            material->getParameter(parameter, 0, texture);
            TextureVector::iterator found =
                std::find_if(textures.begin(), textures.end(), correspondTo(texture.get()));
            if (found != textures.end()) {
                CStreamTexture *const streamed = *found;
                streamed->updateLowResTexture(lightmap);
                if (streamed->state == STREAM_LOADED)
                    AddHighResTexturesToReload(*streamed);
            }
        }
    }
}
