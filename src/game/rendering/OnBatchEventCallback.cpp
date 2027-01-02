// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *memory);

namespace boost {
template <class T> class intrusive_ptr;
}

namespace glitch {
namespace video {
class CMaterial;
}

// The interface of the callback. Its name is not known.
class IBatchEventCallback {
public:
    virtual ~IBatchEventCallback() {}
    virtual void operator()(unsigned int event, const boost::intrusive_ptr<video::CMaterial> &material) = 0;
};
}

class OnBatchEventCallback : public glitch::IBatchEventCallback {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    virtual __attribute__((used)) ~OnBatchEventCallback() {}
    virtual void operator()(unsigned int event, const boost::intrusive_ptr<glitch::video::CMaterial> &material);
};
