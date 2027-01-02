// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=1140
// The two parameters are fitted: retail inlines only some of the calls, and this limit gives the closest set. With the
// plain flags GCC inlines every call and the function is about 500 bytes too long.
//
// GPS::_filterPath does not match yet: 3,640 bytes, retail 3,604. 797 of the 901 instructions agree when registers are
// ignored, 616 are exact. Sections by retail offset:
//   0x000-0x114 copy of the path                        exact
//   0x114-0x2d4 merge points, both ends                 exact except the order of two blocks at 0x118 and 0x14c
//   0x2d4-0x36c release of the copy, merge loop         same code, retail has the release first
//   0x36c-0x5cc sharp turns, detour at the start        exact except registers r7-r10 and s19 at the top
//   0x5cc-0x7b8 detour at the end                       exact except branch targets
//   0x7b8-0x84c end of the detour                       different: getDistanceFromSQ() is a call in retail
//   0x84c-0x988 equal neighbours, closest point         exact
//   0x988-0xb3c loops (cuts)                            same shape, other registers
//   0xb3c-0xc7c sharp turn, body                        same shape, other registers
//   0xc7c-0xd24 crossing test                           same shape, 0xf0 bytes later
//   0xd24-0xe14 cold parts                              same shape, other registers
//
// The block order in the first loop depends on branch probabilities. GCC rotates the outer loop as in retail only if
// "count > 2" is more frequent than the body of the merge loop. Here the probabilities are 29% for both; retail needs
// about 34-47% for "count > 2", or less than 22% for the body. With points.front() in the first test it is 50%, and
// GCC does not rotate. The erase() priorities point the same way.
// Tried for this: while and do-while loops, "continue" at the end, a second condition in the merge loop, inverted
// tests and jumps over the first block.
// Round 12: nested tests in crosses() instead of early returns give the same code; vector operators built on -= and +=
// give 3,548 bytes. With all GPS functions in one file, this crosses() and this getClosestPoint(), and a growth
// limit after the corner calls of _createGeometry(), it has 3,728 bytes.
// Round 13: with the real headers of libstdc++ 4.4.3 in place of the vector below it has 4,524 bytes, because the fitted
// limit then expands other calls. No section work was done on that form.
// Round 14. Section 0x114-0x2d4, three attempts (searches of 30 to 44 forms): helpers with an early return for the merge
// and for both ends, also expanded late and with the limit fitted again, and forms of "count > 2" and of the merge loop.
// None changes the first difference (+0x40) without breaking other sections; without the "continue" the frame differs.
// Section 0x7b8-0x84c, two attempts: with *(points.end() - 1) as the argument getDistanceFromSQ() stays a call and the
// size is 3,604, but retail does compute size() - 1 and far fewer instructions agree, so this is not the source. Forms
// with size() - 1 expand the call at every limit that also expands the erase() calls as retail does.
// Round 15, one attempt on section 0x114-0x2d4 (26 forms): a single __builtin_expect on any of the tests of the first
// loop, either way, with and without the trailing "continue". None settles the section: 3,480 to 3,712 bytes, and most
// of them change the frame.
// Round 17, four attempts (searches of 46 to 48 forms). Retail's file keeps both forms of erase() and std::copy() of the
// point list out of line (0x452a78, 0x452af0 and 0x453bc4). Explicit instances of them change which calls the fitted limit
// expands: 3,412 to 3,672 bytes near the limit, and more instructions differ than without them (771 lines of the
// comparison against 565). The merge step as a late helper with an early return, and four other forms of the merge
// loop's limit, each with the limit fitted again, do not settle the first section either.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

inline void *operator new(__SIZE_TYPE__, void *place) throw() { return place; }

typedef __SIZE_TYPE__ size_t;

template <class T>
class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}

    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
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

template <class InputIterator, class T, class Alloc>
inline T *__uninitialized_copy_a(InputIterator first, InputIterator last, T *result, Alloc &allocator)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class Iterator, class Alloc>
inline void _Destroy(Iterator first, Iterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;

        _Vector_impl(const Alloc &allocator) : Alloc(allocator), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&this->_M_impl); }
    const Alloc &_M_get_Tp_allocator() const { return *static_cast<const Alloc *>(&this->_M_impl); }

    _Vector_base(size_t count, const Alloc &allocator) : _M_impl(allocator)
    {
        this->_M_impl._M_start = this->_M_allocate(count);
        this->_M_impl._M_finish = this->_M_impl._M_start;
        this->_M_impl._M_end_of_storage = this->_M_impl._M_start + count;
    }
    ~_Vector_base()
    {
        _M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
    }

    T *_M_allocate(size_t count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, size_t count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <class T, class Alloc>
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;

public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector(const vector &other) : _Base(other.size(), other._M_get_Tp_allocator())
    {
        this->_M_impl._M_finish = std::__uninitialized_copy_a(other.begin(), other.end(), this->_M_impl._M_start,
                                                              this->_M_get_Tp_allocator());
    }
    ~vector() { std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator()); }

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    const_iterator begin() const { return const_iterator(this->_M_impl._M_start); }
    const_iterator end() const { return const_iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    T &front() { return *begin(); }
    T &back() { return *(end() - 1); }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    const T &operator[](size_t index) const { return *(this->_M_impl._M_start + index); }
    void push_back(const T &value);
    iterator erase(iterator position)
    {
        if (position + 1 != end())
            std::copy(position + 1, end(), position);
        --this->_M_impl._M_finish;
        this->_M_impl.destroy(this->_M_impl._M_finish);
        return position;
    }
    iterator erase(iterator from, iterator to)
    {
        if (to != end())
            std::copy(to, end(), from);
        _M_erase_at_end(from.base() + (end() - to));
        return from;
    }
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_impl._M_finish = position;
    }
    void swap(vector &other)
    {
        std::swap(this->_M_impl._M_start, other._M_impl._M_start);
        std::swap(this->_M_impl._M_finish, other._M_impl._M_finish);
        std::swap(this->_M_impl._M_end_of_storage, other._M_impl._M_end_of_storage);
    }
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
    vector3d &operator/=(T divisor)
    {
        const T factor = 1 / divisor;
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
        const vector3d<T> offset = point - start;
        vector3d<T> direction(end.X - start.X, end.Y - start.Y, end.Z - start.Z);
        const T length = direction.getLength();
        if (length == 0)
            return end;
        direction = direction * (1 / length);
        const T distance = offset.dot(direction);
        if (distance < 0)
            return start;
        if (!(distance > length))
            return vector3d<T>(start.X + direction.X * distance, start.Y + direction.Y * distance,
                               start.Z + direction.Z * distance);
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
template float Vector3::getLength() const;
template Vector3 Vector3::operator+(const Vector3 &) const;
template Vector3 Vector3::operator-(const Vector3 &) const;
template Vector3 Vector3::operator*(float) const;

namespace lines {

// The names are inferred. Parallel lines count as crossing. The explicit instance keeps GCC from inlining crosses()
// before it predicts the branches: the call then makes the test in front of it unlikely to reach it, as in retail.
template <typename T>
struct Line2 {
    Line2(const Vector3 &a, const Vector3 &b) : startX(a.X), startY(a.Y), endX(b.X), endY(b.Y) {}
    bool crosses(const Line2 &o) const
    {
        const T denominator = (o.endY - o.startY) * (endX - startX) - (o.endX - o.startX) * (endY - startY);
        if (denominator == 0)
            return true;
        const T a = ((o.endX - o.startX) * (startY - o.startY) - (o.endY - o.startY) * (startX - o.startX)) / denominator;
        if (!(a <= 1) || a < 0)
            return false;
        const T b = ((endX - startX) * (startY - o.startY) - (endY - startY) * (startX - o.startX)) / denominator;
        if (!(b <= 1) || b < 0)
            return false;
        return true;
    }

    T startX, startY, endX, endY;
};
template bool Line2<float>::crosses(const Line2<float> &) const;

}

typedef lines::Line2<float> Line;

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
                    points.erase(points.begin() + count - 2);
                    --count;
                    changed = true;
                }
            }
            for (int i = 0; i < count - 1; ++i) {
                if (points[i].getDistanceFromSQ(points[i + 1]) < 300.0f * 300.0f) {
                    const Vector3 middle = (points[i] + points[i + 1]) * 0.5f;
                    points.erase(points.begin() + i);
                    points[i] = middle;
                    --count;
                    changed = true;
                }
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

        float best = points[0].getDistanceFromSQ(points[count - 1]);
        Vector3 closest;
        if (count > 2) {
            int index = -1;
            bool passed = false;
            float previous = 0;
            for (int i = 0; i < count - 1; ++i) {
                const glitch::core::line3d<float> line(points[i], points[i + 1]);
                const Vector3 point = line.getClosestPoint(points[0]);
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
                const glitch::core::line3d<float> line(points[i], points[i + 1]);
                const Vector3 point = line.getClosestPoint(points[count - 1]);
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
        count = points.size();
        points[0] = start;
        bool cut = false;
        for (int i = 0; i < count - 1 && !cut; ++i) {
            const Vector3 &p = points[i];
            const Vector3 &q = points[i + 1];
            for (int j = count - 2; j > 0 && j > i + 1 && !cut; --j) {
                const Line a(p, q);
                const Line b(points[j], points[j + 1]);
                if (p.getDistanceFromSQ(points[j]) < 1500.0f * 1500.0f || a.crosses(b)) {
                    if (i < j) {
                        points.erase(points.begin() + i + 1, points.begin() + j);
                        cut = true;
                    }
                }
            }
        }
        path.swap(points);
    }
}
