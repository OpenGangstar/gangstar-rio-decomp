extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    int drop() const;

    int m_referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);

inline int IReferenceCounted::drop() const
{
    int remaining = m_referenceCount - 1;
    intrusive_ptr_release(this);
    return remaining;
}

namespace io {
class IReadFile : public IReferenceCounted {
};
}

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    T *px;
};

}

int closeWrapper(void *handle)
{
    boost::intrusive_ptr<glitch::io::IReadFile> file = {(glitch::io::IReadFile *)handle};
    return file->drop();
}
