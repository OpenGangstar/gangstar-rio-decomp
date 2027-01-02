// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

void CustomFree(void *pointer, int hint);

template <typename T>
class GameAllocator {
};

// The parts of the libstdc++ vector that this file uses.
namespace __gnu_cxx {

template <typename Pointer, typename Container>
class __normal_iterator {
public:
    __normal_iterator() {}
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) operator*() const { return *current; }
    Pointer operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(int count) const { return __normal_iterator(current + count); }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <typename Pointer, typename Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() != b.base();
}

}

namespace std {

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    ~vector()
    {
        if (first != 0)
            CustomFree(first, 0);
    }

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    unsigned int size() const { return last - first; }
    const T &operator[](unsigned int index) const { return first[index]; }
    bool empty() const { return first == last; }
    T &operator[](unsigned int index) { return first[index]; }
    void clear() { last = first; }
    void push_back(const T &value);
    iterator erase(iterator from, iterator to);

private:
    T *first;
    T *last;
    T *storage_end;
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {

template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    bool operator==(const vector3d &other) const { return X == other.X && Y == other.Y && Z == other.Z; }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    bool operator!=(const vector3d &other) const { return X != other.X || Y != other.Y || Z != other.Z; }
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    vector3d &operator*=(T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T dot(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }
    T getDistanceFromSQ(const vector3d &other) const;

    T X, Y, Z;
};

template <typename T>
struct dimension2d {
    T Width, Height;
};

template <typename T>
struct rect {
    T getWidth() const { return right - left; }
    T getHeight() const { return bottom - top; }

    T left, top, right, bottom;
};

}

namespace video {

struct SColor {
    unsigned int color;
};

class IBuffer : public IReferenceCounted {
public:
    virtual void setData(unsigned int size, const void *data, bool ownsData);

    // The names of the flags are inferred.
    void setChanged()
    {
        if (usage != 4) {
            const unsigned char changed = (flags & 0x10) ? 0 : 4;
            if (data)
                flags |= changed | 2;
            else
                flags |= changed;
        }
    }

private:
    void *data;
    unsigned char unknown_0c[13];
    unsigned char usage;
    unsigned char flags;
};

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown_08[16];
    core::dimension2d<int> size;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    void grab() const { __sync_add_and_fetch(&references, 1); }
    void drop() const
    {
        if (!__sync_sub_and_fetch(&references, 1)) {
            this->~CVertexStreams();
            operator delete(const_cast<CVertexStreams *>(this));
        }
    }

    void setVertexCount(unsigned int count) { vertex_count = count; }

private:
    mutable int references;
    unsigned int unknown_04;
    unsigned int vertex_count;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams) { streams->grab(); }
inline void intrusive_ptr_release(const CVertexStreams *streams)
{
    streams->drop();
}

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
    template <typename U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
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
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    operator bool() const { return px != 0; }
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

class IDriverBinding : public IReferenceCounted {
};

// The index range that a call draws.
struct SPrimitiveStream {
    SPrimitiveStream(const boost::intrusive_ptr<IBuffer> &indices, unsigned int offset, unsigned int count,
                     unsigned int minimum, unsigned int vertices, unsigned short index_type, unsigned short type)
        : indices(indices), offset(offset), count(count), minimum(minimum), vertices(vertices), index_type(index_type), type(type)
    {
    }

    boost::intrusive_ptr<IBuffer> indices;
    unsigned int offset;
    unsigned int count;
    unsigned int minimum;
    unsigned int vertices;
    unsigned short index_type;
    unsigned short type;
};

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
    virtual void draw(const boost::intrusive_ptr<const CVertexStreams> &streams, const SPrimitiveStream &primitives,
                      unsigned int unknown, const boost::intrusive_ptr<IDriverBinding> &binding = boost::intrusive_ptr<IDriverBinding>());
};

}
}

glitch::video::IVideoDriver *GetVideoDriver();

namespace boost {

// This places the assertion of the streams in front of those of the buffers, as in retail.
// Stand-in for uses elsewhere in the retail file: without it GPS::drawGPS does not match.
template glitch::video::CVertexStreams *intrusive_ptr<glitch::video::CVertexStreams>::operator->() const;

}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

class PhysicAttributes;

// Partial layout of the map that the GPS draws on.
class Map {
public:
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    unsigned char unknown_04[44];
    glitch::core::rect<float> bounds;
};

class GPS {
public:
    ~GPS();
    bool setDestination(const Vector3 &position, Map *map);
    void update(bool forced);
    void disableGPS();
    void clean();
    bool isGPSEnabled() const;
    void setWidth(float width);
    void setColor(const glitch::video::SColor &color);
    void show(bool forced);
    void hide(bool forced);
    float getPathLength();
    void drawGPS();

private:
    void _retrievePath(const Vector3 &position, PointList &path, bool unknown);
    void _filterPath(const Vector3 &position, PointList &path);
    void _createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices);
    void _computeNewPath(const Vector3 &position);
    void _attachToPath(const Vector3 &position);
    void _updatePath(const Vector3 &position, bool &changed);
    Vector3 _getMapCoordinates(const Vector3 &position);
    void _getClosestPointFrom(const Vector3 &position, const PointList &path, Vector3 &closest, unsigned int &index);
    void _updatePhysicAttributes();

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

// Sends the visible part of the path to the video driver.
void GPS::drawGPS()
{
    if (path.size() <= 1)
        return;
    if (!visible)
        return;
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    const unsigned int vertices = positions.size();
    const unsigned int first = first_quad * 27;
    const unsigned int count = indices.size();
    position_buffer->setData(vertices * sizeof(Vector3), &positions[0], false);
    position_buffer->setChanged();
    color_buffer->setData(vertices * sizeof(glitch::video::SColor), &colors[0], false);
    color_buffer->setChanged();
    index_buffer->setData(count * sizeof(unsigned short), &indices[first], false);
    index_buffer->setChanged();
    streams->setVertexCount(vertices);
    const boost::intrusive_ptr<const glitch::video::CVertexStreams> source(streams);
    const glitch::video::SPrimitiveStream primitives(index_buffer, 0, count, 0, vertices, 1, 6);
    driver->draw(source, primitives, 0);
}
