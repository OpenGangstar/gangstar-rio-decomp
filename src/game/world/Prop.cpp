// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace std {
template <class C> struct char_traits;

// Only the empty state and the assignment are used here.
template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
    };

public:
    basic_string() : data(reinterpret_cast<C *>(_Rep::_S_empty_rep_storage + 3)) {}
    ~basic_string();
    basic_string &operator=(const C *text);

private:
    C *data;
};
}

template <class T> class GameAllocator;
typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
// Unnamed in the retail symbol table.
extern void atomicAdd(int *value, int amount);
extern int atomicSubtract(int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    int references;
};

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
};
}

inline void intrusive_ptr_release(IReferenceCounted *object)
{
    if (__builtin_expect(!atomicSubtract(&object->references, 1), false)) {
        object->onDelete();
        delete object;
    }
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            glitch::atomicAdd(reinterpret_cast<int *>(static_cast<glitch::IReferenceCounted *>(px)) + 1, 1);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }

private:
    void swap(intrusive_ptr &other)
    {
        T *const object = px;
        px = other.px;
        other.px = object;
    }

    T *px;
};
}

class Prop {
public:
    Prop(const boost::intrusive_ptr<glitch::scene::ISceneNode> &node, const char *name, const char *bone);

private:
    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
    GameString unknown_04;
    GameString unknown_08;
};

Prop::Prop(const boost::intrusive_ptr<glitch::scene::ISceneNode> &sceneNode, const char *first, const char *second)
{
    node = sceneNode;
    unknown_04 = first;
    unknown_08 = second;
}
