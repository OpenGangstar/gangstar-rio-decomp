// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=200
// The limits stop inlining after the first ~intrusive_ptr, as in retail, where the second loop calls it.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

// Not named in retail.
int atomicAdd(int volatile *value, int amount);
int atomicSubtract(int volatile *value, int amount); // the count that is left

namespace glitch {
class IReferenceCountedBase {
public:
    virtual ~IReferenceCountedBase();

    mutable int volatile referenceCount;
};

namespace video {
enum E_TEXTURE_FILTER_TYPE {
    ETFT_LINEAR = 1,
    ETFT_LINEAR_MIPMAP_LINEAR = 5
};

class ITexture : public IReferenceCountedBase {
public:
    void setAnisotropy(float anisotropy);
    void setMagFilter(E_TEXTURE_FILTER_TYPE filter);
    void setMinFilter(E_TEXTURE_FILTER_TYPE filter);
    void removeFromTextureManager() const;
    bool hasMipmaps() const { return mipmapLevels > 1; }

    unsigned char unknownData_08[51];
    unsigned char mipmapLevels;
    unsigned char unknownData_3c[20];
    ITexture *unknown_50; // kept alive while the manager removes this texture
};

inline void intrusive_ptr_add_ref(const ITexture *texture)
{
    atomicAdd(&texture->referenceCount, 1);
}
void intrusive_ptr_release(const ITexture *texture);
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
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
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
namespace video {
// The texture manager holds one reference, so the last user removes the texture there.
inline void intrusive_ptr_release(const ITexture *texture)
{
    if (atomicSubtract(&texture->referenceCount, 1) == 0) {
        delete texture;
    } else if (texture->referenceCount == 1) {
        boost::intrusive_ptr<ITexture> keep(texture->unknown_50);
        texture->removeFromTextureManager();
    }
}

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *name, const char *alias = 0);
};

class IVideoDriver {
public:
    unsigned char unknownData_00[200];
    CTextureManager *textureManager;
};
}
}

typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePtr;

template <class T> class GameAllocator;

namespace __gnu_cxx {
template <class Iterator, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &iterator) : current(iterator) {}
    typename Container::reference operator*() const { return *current; }
    __normal_iterator operator-(const int &count) const { return __normal_iterator(current - count); }

private:
    Iterator current;
};
}

namespace std {
template <class T, class Allocator> class vector {
public:
    typedef T &reference;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator end() { return iterator(finish); }
    reference back() { return *(end() - 1); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

extern std::vector<TexturePtr, GameAllocator<TexturePtr> > gPreloadedTextures;
extern int s_useTexFormat;

glitch::video::IVideoDriver *GetVideoDriver();

// Unnamed in retail: push_back of gPreloadedTextures, which the compiler specialised for that one vector.
void appendPreloadedTexture(const TexturePtr &texture);

static const unsigned int PRELOADED_TEXTURE_COUNT = 11;
static const unsigned int PRELOADED_ATLAS_COUNT = 5;

// Loads the textures that must stay in memory for the whole game.
void PreloadTextures()
{
    glitch::video::CTextureManager *manager = GetVideoDriver()->textureManager;
    const char *names[PRELOADED_TEXTURE_COUNT] = {
        "car_body_reflection.tga",       "car_cops_texture_d.tga",
        "car_cops_texture_damage_d.tga", "car_poor_texture_d.tga",
        "car_poor_texture_damage_d.tga", "car_update_texture_d.tga",
        "car_update_texture_damage_d.tga", "car_interior_d.tga",
        "char_pedestrians.tga",          "heli_jetpack_texture.tga",
        "heli_jetpack_texture_damage_d.tga",
    };
    for (int i = 0; i < PRELOADED_TEXTURE_COUNT; ++i) {
        appendPreloadedTexture(manager->getTexture(names[i]));
        gPreloadedTextures.back()->setAnisotropy(4.0f);
        gPreloadedTextures.back()->setMagFilter(glitch::video::ETFT_LINEAR);
        gPreloadedTextures.back()->setMinFilter(gPreloadedTextures.back()->hasMipmaps()
                                                    ? glitch::video::ETFT_LINEAR_MIPMAP_LINEAR
                                                    : glitch::video::ETFT_LINEAR);
    }
    if (s_useTexFormat == 3) {
        const char *atlases[PRELOADED_ATLAS_COUNT] = {
            "copacabana_merge_atlas_alpha_atlas2_alpha.tga", "copacabana_merge_atlas_alpha_atlas3_alpha.tga",
            "downtown_00_merge_atlas_alpha_atlas2_alpha.tga", "downtown_01_merge_atlas_alpha_atlas2_alpha.tga",
            "rich_01_merged_atlas_alpha_atlas2_alpha.tga",
        };
        for (int i = 0; i < PRELOADED_ATLAS_COUNT; ++i) {
            appendPreloadedTexture(manager->getTexture(atlases[i]));
            gPreloadedTextures.back()->setAnisotropy(4.0f);
            gPreloadedTextures.back()->setMagFilter(glitch::video::ETFT_LINEAR);
            gPreloadedTextures.back()->setMinFilter(gPreloadedTextures.back()->hasMipmaps()
                                                        ? glitch::video::ETFT_LINEAR_MIPMAP_LINEAR
                                                        : glitch::video::ETFT_LINEAR);
        }
    }
}
