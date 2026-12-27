// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The conversion of a buffer to its counter base in intrusive_ptr_add_ref gives setStream its retail registers.

// Unnamed in the retail symbol table: the first adds to a counter, the second takes from it and returns the rest.
extern int atomicAdd(volatile int *value, int amount);
extern int atomicSubtract(volatile int *value, int amount);
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the libstdc++ vector that this file uses.
namespace std {

template <typename T, typename Alloc>
class vector {
public:
    vector() : first(0), last(0), storage_end(0) {}
    ~vector()
    {
        if (first != 0)
            CustomFree(first, 0);
    }

private:
    T *first;
    T *last;
    T *storage_end;
};

}

namespace glitch {

class ReferenceCounter {
public:
    ReferenceCounter() : references(0) {}
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { atomicAdd(&object->references, 1); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}

    T X, Y, Z;
};

}

namespace video {

class SColor {
public:
    SColor() {}
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
    {
        r = red;
        g = green;
        b = blue;
        a = alpha;
    }

    union {
        struct {
            unsigned char r, g, b, a;
        };
        unsigned int value;
    };
};

class IBuffer : public IReferenceCounted {
};

}

}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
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
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

namespace glitch {
namespace video {

struct SVertexStreamData {
    SVertexStreamData(const boost::intrusive_ptr<IBuffer> &buffer, unsigned int offset, unsigned short type,
                      unsigned short count, unsigned short stride)
        : buffer(buffer), offset(offset), type(type), count(count), stride(stride)
    {
    }

    boost::intrusive_ptr<IBuffer> buffer;
    unsigned int offset;
    unsigned short type;
    unsigned short count;
    unsigned short stride;
};

// The names follow SVertexStreamData.
struct SVertexStream {
    boost::intrusive_ptr<IBuffer> buffer; // +0x0
    unsigned int offset;                  // +0x4
    unsigned short unknown_08;
    unsigned short type;   // +0xa
    unsigned short count;  // +0xc
    unsigned short stride; // +0xe
};

class CVertexStreams {
public:
    static boost::intrusive_ptr<CVertexStreams> allocate(unsigned char unknown, unsigned int attributes);
    ~CVertexStreams();
    void setStream(unsigned int index, const SVertexStreamData &data)
    {
        SVertexStream &stream = getStreams()[index];
        stream.buffer = data.buffer;
        stream.offset = data.offset;
        stream.type = data.type;
        stream.count = data.count;
        stream.stride = data.stride;
        updateHomogeneityInternal(false);
    }
    void grab() const { atomicAdd(&references, 1); }
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            this->~CVertexStreams();
            operator delete(const_cast<CVertexStreams *>(this));
        }
    }

private:
    void updateHomogeneityInternal(bool force);
    SVertexStream *getStreams() { return reinterpret_cast<SVertexStream *>(this + 1); }

    mutable int references;
    unsigned char unknown_04[16];
};

class CMaterialRenderer {
public:
    ~CMaterialRenderer();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            this->~CMaterialRenderer();
            operator delete(const_cast<CMaterialRenderer *>(this));
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams) { streams->grab(); }
inline void intrusive_ptr_release(const CVertexStreams *streams) { streams->drop(); }
void intrusive_ptr_add_ref(const CMaterialRenderer *renderer);
inline void intrusive_ptr_release(const CMaterialRenderer *renderer) { renderer->drop(); }

class IVideoDriver {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    // The names of the parameters are uncertain.
    virtual boost::intrusive_ptr<IBuffer> createBuffer(int kind, int usage, unsigned int size, void *data, bool owns_data);
};

}

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_00();
};

}

namespace collada {

class CColladaFactory;
class CRootSceneNode : public scene::ISceneNode {
};

class CColladaDatabase {
public:
    CColladaDatabase(const char *path, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer> constructEffect(video::IVideoDriver *driver, const char *name,
                                                                   const boost::intrusive_ptr<CRootSceneNode> &root) const;

private:
    void *unknown_00[5];
};

}

}

glitch::video::IVideoDriver *GetVideoDriver();

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

class PhysicAttributes;

class Map;

class Timer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime();
};

class Device {
public:
    unsigned char unknown_00[0x1c];
    Timer *timer;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

class GPS {
public:
    GPS();

private:
    PhysicAttributes *physics;
    Map *map;
    Vector3 destination;
    Vector3 unknown_14;
    Vector3 last_position;
    Vector3 path_position;
    bool unknown_38;
    bool enabled;
    bool visible;
    bool force_visible;
    float width;
    int first_quad;
    int unknown_44;
    glitch::video::SColor color;
    PointList path;
    PointList positions;
    ColorList colors;
    IndexList indices;
    PointList unknown_7c;
    PointList unknown_88;
    PointList unknown_94;
    PointList unknown_a0;
    PointList unknown_ac;
    boost::intrusive_ptr<glitch::video::IBuffer> position_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> color_buffer;
    boost::intrusive_ptr<glitch::video::IBuffer> index_buffer;
    boost::intrusive_ptr<glitch::video::CVertexStreams> streams;
    float update_distance_squared;
    float attach_distance_squared;
    unsigned int attach_interval;
    unsigned int next_attach_time;
    int attach_attempts;
    float arrival_distance_squared;
};

// Creates the buffers of the route and loads the effect that draws it.
GPS::GPS()
    : physics(0), unknown_38(false), enabled(false), visible(true), force_visible(true), first_quad(0),
      unknown_44(0), attach_attempts(0)
{
    width = 1.5f;
    color = glitch::video::SColor(255, 0, 0, 255);
    attach_interval = 1000;
    update_distance_squared = 600.0f * 600.0f;
    attach_distance_squared = 3500.0f * 3500.0f;
    arrival_distance_squared = 3000.0f * 3000.0f;
    next_attach_time = Application::s_application->device->timer->getTime();
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    position_buffer = driver->createBuffer(0, 4, 0, 0, true);
    color_buffer = driver->createBuffer(0, 4, 0, 0, true);
    index_buffer = driver->createBuffer(1, 4, 0, 0, true);
    streams = glitch::video::CVertexStreams::allocate(0, 0x40000);
    streams->setStream(0, glitch::video::SVertexStreamData(position_buffer, 0, 6, 3, 12));
    streams->setStream(1, glitch::video::SVertexStreamData(color_buffer, 0, 1, 4, 4));

    glitch::collada::CColladaDatabase effects("./CustomNonTextured.bdae", 0);
    const boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer = effects.constructEffect(
        driver, "Custom Non Textured Blend No Depth", boost::intrusive_ptr<glitch::collada::CRootSceneNode>());
}
