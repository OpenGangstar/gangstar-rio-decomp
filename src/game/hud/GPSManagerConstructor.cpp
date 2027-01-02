// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The constructor of GPSManager alone, because the material and scene node
// views that it needs differ from those of GPSManager.cpp.
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
void operator delete(void *memory) throw();

inline void *operator new(__SIZE_TYPE__ size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/HUD/Elements/GPS.cpp"

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *const pointer = px;
        px = other.px;
        other.px = pointer;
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

class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete(); // name inferred

    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace core {

template<class T> class vector2d {
public:
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}

    T X;
    T Y;
};

template<class T> class vector3d;

template<class T> class rect {
public:
    rect() {}

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

}

namespace video {

class IVideoDriver;

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    unsigned char r, g, b, a;
};

class CMaterialRenderer {
public:
    ~CMaterialRenderer();
    unsigned char getTechniqueID(const char *name) const;

    int references;
};

inline void intrusive_ptr_release(CMaterialRenderer *renderer)
{
    if (__sync_sub_and_fetch(&renderer->references, 1) == 0)
    {
        renderer->~CMaterialRenderer();
        operator delete(renderer);
    }
}

class CMaterial {
public:
    ~CMaterial();
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer> &renderer,
                                                    const char *name, unsigned char unknown);
    void removeFromRootSceneNode() const;
    void setTechnique(unsigned char id) { technique = id; }

    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            this->~CMaterial();
            operator delete(const_cast<CMaterial *>(this));
        }
    }

    mutable int references;

private:
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char technique;
};

void intrusive_ptr_add_ref(const CMaterialRenderer *renderer);
inline void intrusive_ptr_add_ref(const CMaterial *material) { __sync_add_and_fetch(&material->references, 1); }

// The original file releases materials in several functions, so GCC inlines this one only after it has predicted the
// branches. The attribute gives the same order with a single caller.
// Stand-in for callers elsewhere in the retail file: without used GPSManager::GPSManager has 828 bytes in place of 844.
__attribute__((used)) inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    material->drop();
}

}

namespace collada {

class CColladaFactory;

class CRootSceneNode : public virtual IReferenceCounted {
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *path, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer>
    constructEffect(video::IVideoDriver *driver, const char *name,
                    const boost::intrusive_ptr<CRootSceneNode> &root) const;

private:
    unsigned char unknown_00[20];
};

}

}

// Stand-ins for instances elsewhere in the retail code: without them GPSManager::GPSManager and 1 more do not match.
extern template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
extern template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;

glitch::video::IVideoDriver *GetVideoDriver();

template<class T> class GameAllocator;

namespace std {

template<class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector();

private:
    T *first;
    T *last;
    T *limit;
};

}

typedef glitch::core::vector3d<float> Vector3;

class Map;

class GPS {
public:
    GPS();
    void setColor(const glitch::video::SColor &color);

private:
    unsigned char unknown_00[224];
};

class GPSManager {
public:
    GPSManager();

private:
    GPS *missionGPS;
    GPS *manualGPS;
    Map *map;
    int unknown_0c;
    glitch::core::vector2d<float> center;   // The names of these members come from
    glitch::core::vector2d<float> position; // their use in GPSManager::drawGPS.
    glitch::core::vector2d<float> scale;
    float angle;
    bool useScissor;
    glitch::core::rect<int> scissor;
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    std::vector<Vector3, GameAllocator<Vector3> > missionDestinations;
};

GPSManager::GPSManager()
    : missionGPS(0), manualGPS(0), unknown_0c(0), scale(1.0f, 1.0f), useScissor(false)
{
    missionGPS = new (SOURCE_FILE, 1236, 1) GPS();
    manualGPS = new (SOURCE_FILE, 1237, 1) GPS();
    const glitch::video::SColor manualColor(255, 0, 255, 55);
    const glitch::video::SColor missionColor(255, 30, 180, 255);
    missionGPS->setColor(missionColor);
    manualGPS->setColor(manualColor);

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    glitch::collada::CColladaDatabase effects("./CustomNonTextured.bdae", 0);
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer = effects.constructEffect(
        driver, "Custom Non Textured Blend No Depth", boost::intrusive_ptr<glitch::collada::CRootSceneNode>());
    material = glitch::video::CMaterial::allocate(renderer, 0, 0);
    material->setTechnique(renderer->getTechniqueID("default"));
}
