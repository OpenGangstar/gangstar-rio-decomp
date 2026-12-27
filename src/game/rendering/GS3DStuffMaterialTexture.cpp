// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// GS3DStuff::ChangeMaterialTexture with a texture pointer, after gangstar-mv-decomp,
// src/game/rendering/GS3DStuff.cpp. The class views are partial.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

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
struct enable_if : public enable_if_c<Condition::value, T> {
};
}

namespace glitch {
class IReferenceCountedBase {
public:
    int references;
};
void intrusive_ptr_add_ref(const IReferenceCountedBase *object);

template <class T>
class ISharedMemoryBlockHeader {
};

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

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
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}

class ITextureBase {
public:
    virtual ~ITextureBase();
};

class ITexture : public ITextureBase, public IReferenceCountedBase {
};

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
};

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};
}
}

// The other functions of the retail unit have copies of these members too. Without them GCC expands the assertions in
// another order and exchanges two registers.
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial >::operator->() const;
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer >::operator->() const;
template boost::intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(glitch::video::ITexture *);

class GS3DStuff {
public:
    static void ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      glitch::video::ITexture *texture);
};

// Gives the texture parameter of a material a new value.
void GS3DStuff::ChangeMaterialTexture(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                      glitch::video::ITexture *texture)
{
    const unsigned short id = material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false);
    if (id != 0xffff) {
        boost::intrusive_ptr<glitch::video::ITexture> reference(texture);
        material->setParameter(id, 0, reference);
    }
}
