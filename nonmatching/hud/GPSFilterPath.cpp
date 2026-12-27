// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=970
// The two parameters are fitted: retail inlines only some of the calls, and this limit gives the closest set. With the
// plain flags GCC inlines every call and the function has 4,136 bytes.
//
// GPS::_filterPath does not match yet: 3,520 bytes, retail 3,604. 555 of the 901 instructions agree when registers are
// ignored, and the code is exact only up to 0x8. Known differences:
// - retail divides the byte size of the path by 12 and compares the count with 1, GCC folds this to a comparison of the
//   byte size with 23 here. Taking the count from the path for the copy too (no second size()) removes the fold, but
//   then GCC keeps the test for an empty allocation that retail does not have
// - retail calls erase() in the loop that merges points and inlines it in the two tests before the loop, ours does the
//   opposite
// Tried: explicit instances of size(), erase(), the copy constructor and getDistanceFromSQ() (only the last one helps),
// limits from 850 to 1,100, and loops with and without the final "continue", which moves the loop bodies out of line
// as in retail.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

inline void *operator new(__SIZE_TYPE__, void *place) throw() { return place; }

template <typename T>
class GameAllocator {
};

// The parts of the libstdc++ vector that this file uses.
namespace __gnu_cxx {

template <typename Pointer, typename Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(const int &count) const { return __normal_iterator(current + count); }
    __normal_iterator operator-(const int &count) const { return __normal_iterator(current - count); }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <typename Pointer, typename Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() != b.base();
}

template <typename Pointer, typename Container>
inline int operator-(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() - b.base();
}

}

namespace std {

template <typename T>
inline void swap(T &a, T &b)
{
    T old = a;
    a = b;
    b = old;
}

template <typename T>
inline T *__copy_m(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count) {
        *result = *first;
        ++first;
        ++result;
    }
    return result;
}

template <typename Pointer, typename Container>
inline __gnu_cxx::__normal_iterator<Pointer, Container> copy(__gnu_cxx::__normal_iterator<Pointer, Container> first,
                                                             __gnu_cxx::__normal_iterator<Pointer, Container> last,
                                                             __gnu_cxx::__normal_iterator<Pointer, Container> result)
{
    return __gnu_cxx::__normal_iterator<Pointer, Container>(std::__copy_m(first.base(), last.base(), result.base()));
}

template <typename InputIterator, typename T>
inline T *__uninitialized_copy_a(InputIterator first, InputIterator last, T *result)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        ::new (static_cast<void *>(&*current)) T(*first);
    return current;
}

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector(const vector &other) : first(0), last(0), storage_end(0)
    {
        const unsigned int count = other.size();
        first = _M_allocate(count);
        last = first;
        storage_end = first + count;
        last = std::__uninitialized_copy_a(other.begin(), other.end(), first);
    }
    ~vector()
    {
        if (first != 0)
            CustomFree(first, 0);
    }

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    const_iterator begin() const { return const_iterator(first); }
    const_iterator end() const { return const_iterator(last); }
    unsigned int size() const { return last - first; }
    bool empty() const { return first == last; }
    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }
    void push_back(const T &value);
    iterator erase(iterator position)
    {
        if (position + 1 != end())
            std::copy(position + 1, end(), position);
        --last;
        return position;
    }
    iterator erase(iterator from, iterator to)
    {
        if (to != end())
            std::copy(to, end(), from);
        _M_erase_at_end(from.base() + (end() - to));
        return from;
    }
    void swap(vector &other)
    {
        std::swap(first, other.first);
        std::swap(last, other.last);
        std::swap(storage_end, other.storage_end);
    }

private:
    T *_M_allocate(unsigned int count) { return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0; }
    void _M_erase_at_end(T *position) { last = position; }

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
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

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
    T getDistanceFromSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    vector3d &normalize()
    {
        const T length = getLengthSQ();
        if (length != 0)
            *this *= 1 / sqrtf(length);
        return *this;
    }
    T getDistanceFrom(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength(); }

    T X, Y, Z;
};

template <typename T>
class line3d {
public:
    line3d(const vector3d<T> &a, const vector3d<T> &b) : start(a), end(b) {}
    T getLength() const { return start.getDistanceFrom(end); }
    vector3d<T> getClosestPoint(vector3d<T> point) const
    {
        vector3d<T> direction = end - start;
        const T length = direction.getLength();
        if (length != 0) {
            direction *= 1 / length;
            const T distance = (point - start).dot(direction);
            if (distance < 0)
                return start;
            if (distance <= length)
                return start + direction * distance;
        }
        return end;
    }

    vector3d<T> start, end;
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
};

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown_08[16];
    core::dimension2d<int> size;
};

class CVertexStreams {
public:
    ~CVertexStreams();
    void drop() const
    {
        if (!__sync_sub_and_fetch(&references, 1)) {
            this->~CVertexStreams();
            operator delete(const_cast<CVertexStreams *>(this));
        }
    }

private:
    mutable int references;
};

inline void intrusive_ptr_add_ref(const CVertexStreams *streams);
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

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

class PhysicAttributes {
public:
    unsigned char unknown_00[0x58];
    int unknown_58;
};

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
    int unknown_40;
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

template float Vector3::getDistanceFromSQ(const Vector3 &) const;

namespace {

// The name is inferred. Parallel lines count as crossing.
inline bool segmentsCross(const Vector3 &a, const Vector3 &b, const Vector3 &c, const Vector3 &d)
{
    const float denominator = (d.Y - c.Y) * (b.X - a.X) - (d.X - c.X) * (b.Y - a.Y);
    if (denominator == 0)
        return true;
    const float along_first = ((d.X - c.X) * (a.Y - c.Y) - (d.Y - c.Y) * (a.X - c.X)) / denominator;
    const float along_second = ((b.X - a.X) * (a.Y - c.Y) - (b.Y - a.Y) * (a.X - c.X)) / denominator;
    return along_first <= 1 && along_first >= 0 && along_second <= 1 && along_second >= 0;
}

}

// Simplifies a path: merges points that are close together, removes sharp turns, cuts the detours at both ends and
// the loops, and starts the path at the point closest to the position.
void GPS::_filterPath(const Vector3 &position, PointList &path)
{
    int count = path.size();
    if (count > 1) {
        PointList points(path);
        count = points.size();
        bool changed;
        do {
            changed = false;
            if (count > 2) {
                if (points[0].getDistanceFromSQ(points[1]) < 300.0f * 300.0f) {
                    points.erase(points.begin() + 1);
                    --count;
                    changed = true;
                }
                if (points[count - 1].getDistanceFromSQ(points[count - 2]) < 300.0f * 300.0f) {
                    points.erase(points.begin() + (count - 2));
                    --count;
                    changed = true;
                }
            }
            for (int i = 0; i < count - 1; ++i) {
                if (!(points[i].getDistanceFromSQ(points[i + 1]) < 300.0f * 300.0f))
                    continue;
                const Vector3 middle = (points[i] + points[i + 1]) * 0.5f;
                points.erase(points.begin() + i);
                points[i] = middle;
                --count;
                changed = true;
                continue;
            }
        } while (changed);

        changed = true;
        while (count > 2 && changed) {
            changed = false;
            for (int i = 1; i < count - 1 && count > 2; ++i) {
                Vector3 next = points[i + 1] - points[i];
                next.normalize();
                Vector3 previous = points[i - 1] - points[i];
                previous.normalize();
                if (previous.dot(next) > 0.5f) {
                    points.erase(points.begin() + i);
                    --count;
                    changed = true;
                }
                continue;
            }
        }

        Vector3 closest;
        float best = points[0].getDistanceFromSQ(points[count - 1]);
        if (count > 2) {
            int index = -1;
            bool passed = false;
            float previous = 0;
            for (int i = 0; i < count - 1; ++i) {
                const Vector3 point = glitch::core::line3d<float>(points[i], points[i + 1]).getClosestPoint(points[0]);
                const float distance = point.getDistanceFromSQ(points[0]);
                if (!passed && distance < previous && previous > 1000.0f * 1000.0f)
                    passed = true;
                if (passed && distance < best && distance < 300.0f * 300.0f) {
                    best = distance;
                    index = i;
                    closest = point;
                }
                previous = distance;
            }
            if (index != -1 && index < count - 2) {
                points.erase(points.begin(), points.begin() + index);
                if (closest.getDistanceFromSQ(points[0]) < 300.0f * 300.0f)
                    points.erase(points.begin());
                points[0] = closest;
            }
        }

        count = points.size();
        best = points[0].getDistanceFromSQ(points[count - 1]);
        if (count > 2) {
            int index = -1;
            bool passed = false;
            float previous = 0;
            for (int i = count - 2; i >= 0; --i) {
                const Vector3 point
                    = glitch::core::line3d<float>(points[i], points[i + 1]).getClosestPoint(points[count - 1]);
                const float distance = point.getDistanceFromSQ(points[count - 1]);
                if (!passed && distance < previous && previous > 1000.0f * 1000.0f)
                    passed = true;
                if (passed && distance < best && distance < 300.0f * 300.0f) {
                    best = distance;
                    index = i;
                    closest = point;
                }
                previous = distance;
            }
            if (index > 1 && index < count) {
                points.erase(points.begin() + index + 1, points.begin() + count - 1);
                if (closest.getDistanceFromSQ(points[points.size() - 1]) < 300.0f * 300.0f)
                    points.erase(points.end() - 1);
                points.push_back(closest);
            }
        }

        count = points.size();
        for (int i = 0; i < count - 1; ++i) {
            if (points[i] == points[i + 1]) {
                points.erase(points.begin() + i);
                --count;
            }
        }

        Vector3 start;
        unsigned int start_index = 0;
        _getClosestPointFrom(position, points, start, start_index);
        if (start_index != 0)
            points.erase(points.begin(), points.begin() + start_index - 1);
        points[0] = start;

        count = points.size();
        bool cut = false;
        for (int i = 0; i < count - 1 && !cut; ++i) {
            for (int j = count - 2; j > 0 && j > i + 1 && !cut; --j) {
                if ((points[i].getDistanceFromSQ(points[j]) < 1500.0f * 1500.0f
                     || segmentsCross(points[i], points[i + 1], points[j], points[j + 1]))
                    && i < j) {
                    points.erase(points.begin() + i + 1, points.begin() + j);
                    cut = true;
                }
            }
        }
        path.swap(points);
    }
}
