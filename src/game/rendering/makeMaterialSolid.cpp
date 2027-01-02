// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace boost {

template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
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

class CMaterialRenderer {
public:
    // The bodies were compiled out in retail.
    void unknown_a() const {}
    void unknown_b() const {}

    int references;
};

inline void intrusive_ptr_add_ref(CMaterialRenderer *renderer)
{
    __sync_add_and_fetch(&renderer->references, 1);
}

class CMaterial {
public:
    boost::intrusive_ptr<CMaterialRenderer> getRenderer() const { return renderer; }

private:
    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

}
}

// The out-of-line copy keeps the original body here, which decides how its expansion is laid out below.
namespace boost {
// Stand-in for uses elsewhere in the retail file: without it makeMaterialSolid does not match.
template glitch::video::CMaterial *intrusive_ptr<glitch::video::CMaterial>::operator->() const;
}

void *GetVideoDriver();

void makeMaterialSolid(boost::intrusive_ptr<glitch::video::CMaterial> material)
{
    GetVideoDriver();
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer = material->getRenderer();
    renderer->unknown_a();
    renderer->unknown_b();
}
