// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// CGameFactory::createMaterial, apart from CGameFactory.cpp because it needs the containers below. The names of
// the members are inferred; the containers follow the layout of the GNU library.

typedef __SIZE_TYPE__ size_t;

extern "C" int memcmp(const void *left, const void *right, size_t size);
void GlitchFree(void *memory);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

namespace glitch {
int atomicAdd(volatile int *value, int amount);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    SAllocator() {}
    SAllocator(const SAllocator &) {}
    ~SAllocator() {}
};
}

class IReferenceCountedBase {
public:
    mutable int references;
};
void intrusive_ptr_add_ref(const IReferenceCountedBase *object);
}

namespace std {
template <class Char> struct char_traits {};

template <class Char, class Traits, class Alloc> class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        void _M_dispose(const Alloc &allocator);
        // The body of _M_dispose for the one place where retail expands it.
        void expandedDispose(const Alloc &)
        {
            if (__builtin_expect(&empty() != this, false))
                if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                    GlitchFree(this);
        }
        Char *_M_grab(const Alloc &first, const Alloc &second);
    };

public:
    static const size_t npos = size_t(-1);

    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { rep()->_M_dispose(this->get_allocator()); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const Char *text) { return assign(text, __builtin_strlen(text)); }
    // `used` delays the expansion, which gives retail's order of the stack temporaries.
    // Stand-in for callers elsewhere in the retail file: without used CGameFactory::createMaterial does not match.
    __attribute__((used)) basic_string &assign(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Alloc allocator = this->get_allocator();
            Char *const copied = other.rep()->_M_grab(allocator, other.get_allocator());
            rep()->expandedDispose(allocator);
            data = copied;
        }
        return *this;
    }
    basic_string &assign(const Char *text, size_t count);
    size_t find(const Char *text) const;
    bool empty() const { return size() == 0; }
    size_t size() const { return rep()->length; }
    int compare(const basic_string &other) const
    {
        const size_t length = size();
        const size_t otherLength = other.size();
        const size_t common = otherLength < length ? otherLength : length;
        int result = memcmp(data, other.data, common);
        if (!result)
            result = static_cast<int>(length - otherLength);
        return result;
    }
    Alloc get_allocator() const { return Alloc(); }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <class T> struct less {
    bool operator()(const T &left, const T &right) const;
};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

template <class Key, class Value> class map {
    struct Node : _Rb_tree_node_base {
        Key key;
        Value value;
    };

public:
    struct iterator {
        explicit iterator(_Rb_tree_node_base *position) : node(position) {}
        bool operator==(const iterator &other) const { return node == other.node; }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _Rb_tree_node_base *node;
    };

    iterator end() { return iterator(&header); }
    iterator find(const Key &key)
    {
        iterator position = lower_bound(static_cast<Node *>(header.parent), static_cast<Node *>(&header), key);
        return position == end() || compare(key, static_cast<Node *>(position.node)->key) ? end() : position;
    }
    Value &operator[](const Key &key);

private:
    iterator lower_bound(Node *node, Node *result, const Key &key)
    {
        while (node != 0) {
            if (!(node->key.compare(key) < 0)) {
                result = node;
                node = static_cast<Node *>(node->left);
            } else {
                node = static_cast<Node *>(node->right);
            }
        }
        return iterator(result);
    }

    less<Key> compare;
    _Rb_tree_node_base header;
    size_t count;
};
}

typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    GlitchString;

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    mutable int references;
};

namespace video {
class IVideoDriver;

enum E_SHADER_PARAMETER_TYPE {
    ESPT_TEXTURE = 2,
    ESPT_COLOR_5 = 5,
    ESPT_COLOR_6 = 6,
    ESPT_FLOAT_12 = 12
};

struct SColor {
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

class ITexture : public IReferenceCounted {
public:
    const GlitchString &getName() const { return name; }

private:
    GlitchString name;
};

inline void intrusive_ptr_add_ref(const ITexture *object) { atomicAdd(&object->references, 1); }

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
    unsigned char getTechniqueID(const char *name) const;
};

class CMaterial;
void intrusive_ptr_release(const CMaterial *object);
}
}

namespace boost {
template <class Condition, class T> struct enable_if {
    typedef T type;
};

template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : object(0) {}
    intrusive_ptr(T *other) : object(other)
    {
        if (object)
            intrusive_ptr_add_ref(object);
    }
    intrusive_ptr(const intrusive_ptr &other);
    ~intrusive_ptr();
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *const old = object;
        object = other.object;
        other.object = old;
    }
    T *operator->() const;
    T *get() const { return object; }
    operator bool() const { return object != 0; }

private:
    T *object;
};
}

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;

namespace video {
namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameterCvt(unsigned short id, unsigned int index, const T &value);
};
}

class CMaterial : public IReferenceCountedBase,
                  public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    const boost::intrusive_ptr<CMaterialRenderer> &getMaterialRenderer() const { return renderer; }
    void setTechnique(unsigned char value) { technique = value; }

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};
}
}

namespace boost {
template <> inline intrusive_ptr<glitch::video::CMaterial>::intrusive_ptr(const intrusive_ptr &other)
    : object(other.object)
{
    if (object)
        glitch::atomicAdd(&object->references, 1);
}
template <> inline intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr()
{
    if (object)
        glitch::video::intrusive_ptr_release(object);
}
}

namespace glitch {
namespace collada {
class CColladaDatabase;
class CRootSceneNode;

struct SImage {
    unsigned char unknown_00[12];
    video::ITexture *texture;
};

struct SSampler {
    SImage *image;
};

struct SMaterialParameter {
    bool isSampler() const { return type == 13 && *value; }

    unsigned char unknown_00[8];
    int type;
    unsigned char unknown_0c[8];
    SSampler **value;
};

struct SMaterial {
    unsigned char unknown_00[16];
    int parameterCount;
    SMaterialParameter *parameters;
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
    boost::intrusive_ptr<video::CMaterial> createMaterial(const CColladaDatabase &database, video::IVideoDriver *driver,
                                                          SMaterial *material, CRootSceneNode *root);
};
}
}

typedef boost::intrusive_ptr<glitch::video::CMaterial> MaterialPointer;
typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;

class CGameFactory : public glitch::collada::CColladaFactory {
public:
    MaterialPointer createMaterial(const glitch::collada::CColladaDatabase &database,
                                   glitch::video::IVideoDriver *driver, glitch::collada::SMaterial *material,
                                   glitch::collada::CRootSceneNode *root);
};

extern std::map<GlitchString, MaterialPointer> mapTexMat;
extern bool gUseDynamicLights;

// Unnamed in retail. The first is mapTexMat[name], the second the constructor of the pointer.
MaterialPointer &getSharedMaterial(const GlitchString &name);
TexturePointer makeTexturePointer(glitch::video::ITexture *texture);

template <class T>
inline void setParamIfPresent(MaterialPointer &material, glitch::video::E_SHADER_PARAMETER_TYPE type, T value)
{
    const unsigned short id = material->getMaterialRenderer()->getParameterID(type, 0, false);
    if (id != 0xffff)
        material->setParameterCvt(id, 0, value);
}
template <>
void setParamIfPresent(MaterialPointer &material, glitch::video::E_SHADER_PARAMETER_TYPE type,
                       glitch::video::SColor value);

// Materials are shared by the name of their texture.
MaterialPointer CGameFactory::createMaterial(const glitch::collada::CColladaDatabase &database,
                                             glitch::video::IVideoDriver *driver,
                                             glitch::collada::SMaterial *source, glitch::collada::CRootSceneNode *root)
{
    GlitchString name("*NOTEX*");
    const char *transparentNames[] = {"alphablend", "gloweffects", "water"};
    for (int i = 0; i < source->parameterCount; ++i) {
        const glitch::collada::SMaterialParameter &parameter = source->parameters[i];
        if (parameter.type == 13 && *parameter.value) {
            TexturePointer texture((*parameter.value)->image->texture);
            if (texture) {
                name = texture.get()->getName();
                if (!name.empty())
                    continue;
                name = "*NOTEX*";
            }
        }
    }
    if (mapTexMat.find(name) != mapTexMat.end())
        return getSharedMaterial(name);

    MaterialPointer material = glitch::collada::CColladaFactory::createMaterial(database, driver, source, root);
    bool isTransparent = false;
    for (int i = 0; i < source->parameterCount; ++i) {
        const glitch::collada::SMaterialParameter &parameter = source->parameters[i];
        if (parameter.type == 13 && *parameter.value) {
            const TexturePointer texture = makeTexturePointer((*parameter.value)->image->texture);
            if (texture) {
                const GlitchString &textureName = texture.get()->getName();
                for (int j = 0; j < 3; ++j) {
                    if (textureName.find(transparentNames[j]) != GlitchString::npos) {
                        isTransparent = true;
                        break;
                    }
                }
            }
            if (!isTransparent) {
                setParamIfPresent(material, glitch::video::ESPT_TEXTURE, texture);
                setParamIfPresent(material, glitch::video::ESPT_COLOR_6, glitch::video::SColor(255, 255, 255, 255));
                setParamIfPresent(material, glitch::video::ESPT_COLOR_5, glitch::video::SColor(255, 255, 255, 255));
                setParamIfPresent(material, glitch::video::ESPT_FLOAT_12, 0.5f);
            }
        }
    }
    if (gUseDynamicLights && !isTransparent) {
        const unsigned char technique = material->getMaterialRenderer()->getTechniqueID("fog & lighting");
        if (technique != 0xff)
            material->setTechnique(technique);
    }
    getSharedMaterial(name) = material;
    return MaterialPointer(material.get());
}
