// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {

void atomicAdd(int *value, int amount); // not named in retail

class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

template <class T> inline void intrusive_ptr_add_ref(const T *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
};
}

}

namespace boost {

template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};

}

// Connects a mesh of a cinematic with its marker. Members without a known use are named after their offset.
struct CineMeshMapping {
    // Written out, because retail holds a copy of the implicit constructor.
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) CineMeshMapping(const CineMeshMapping &other)
        : node(other.node), unknown_04(other.unknown_04), unknown_08(other.unknown_08), unknown_0c(other.unknown_0c),
          unknown_10(other.unknown_10), unknown_14(other.unknown_14), unknown_18(other.unknown_18),
          unknown_19(other.unknown_19)
    {
    }

    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
    int unknown_04;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    bool unknown_18;
    bool unknown_19;
};
