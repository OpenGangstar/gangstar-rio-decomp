// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// ASprite::CreateRenderer, apart from ASprite.cpp because it expands the release of its texture parameter.
void *CustomAlloc(unsigned int size, const char *file, int line, int type);
int subtractAndFetch(volatile int *value, int amount); // unnamed in retail

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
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

private:
    T *px;
};
}

namespace glitch {
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

    mutable int referenceCount;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }

namespace video {
class ITexture : public IReferenceCounted {
public:
    void removeFromTextureManager() const;

    unsigned char unknown_08[72];
    boost::intrusive_ptr<ITexture> alphaTexture; // the name is inferred
};

// The texture manager holds one reference, so the last user removes the texture there.
inline void intrusive_ptr_release(const ITexture *texture)
{
    if (subtractAndFetch(&texture->referenceCount, 1) == 0) {
        delete texture;
    } else if (texture->referenceCount == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
    }
}
}
}

class ASprite {
public:
    class Renderer {
    public:
        explicit Renderer(boost::intrusive_ptr<glitch::video::ITexture> texture);

    private:
        unsigned char unknown_00[28];
    };

    static void CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture> texture);

private:
    static Renderer *s_renderer;
};

void ASprite::CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture> texture)
{
    s_renderer = new ("../../project_vs2008/../sources/Data/ASprite/ASprite.cpp", 30, 1) Renderer(texture);
}
