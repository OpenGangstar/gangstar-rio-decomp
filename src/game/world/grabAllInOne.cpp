// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {
namespace scene {
class ISceneNode;
void intrusive_ptr_release(const ISceneNode *node);  // namespace uncertain; the name is needed for the lookup
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other);
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePointer;

// Overloads that fill in the default arguments; the meaning of the flags is unknown.
SceneNodePointer grabAllInOne(const char *name, bool unknown, bool unknown2);
SceneNodePointer grabAllInOne(const char *name, bool unknown);

SceneNodePointer grabAllInOne(const char *name) { return grabAllInOne(name, true); }

SceneNodePointer grabAllInOne(const char *name, bool unknown) { return grabAllInOne(name, unknown, false); }
