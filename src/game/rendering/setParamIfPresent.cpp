// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it setParamIfPresent() has 268 bytes in place of 276.
// Adapted from gangstar-mv-decomp, src/game/rendering/CGameFactory.cpp.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace boost {
template <class T> class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

// The condition always holds for the instances used here.
template <class Condition, class T = void> struct enable_if {
    typedef T type;
};
}

namespace glitch {
template <class T> class ISharedMemoryBlockHeader {
};

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_UNKNOWN = 0 };

class SColor {
public:
    unsigned char r, g, b, a;
};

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

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
};

// Partial layout.
class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    int referenceCount;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};
}
}

template <class T>
void setParamIfPresent(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                       glitch::video::E_SHADER_PARAMETER_TYPE type, T value)
{
    unsigned short id = material->renderer->getParameterID(type, 0, false);
    if (id != 0xffff)
        material->setParameterCvt(id, 0, value);
}

template void setParamIfPresent<glitch::video::SColor>(boost::intrusive_ptr<glitch::video::CMaterial> &material,
                                                       glitch::video::E_SHADER_PARAMETER_TYPE type,
                                                       glitch::video::SColor value);
