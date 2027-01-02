// FLAGS: -O3 -fno-strict-aliasing --param inline-unit-growth=0 --param large-unit-insns=1559
// GPS::_filterPath: simplifies the path that the map shows. It merges points that are close together, removes sharp
// turns, cuts the path at the points closest to both ends and takes shortcuts where parts of it meet or cross. The
// vector follows libstdc++ of GCC 4.4.3.
//
// What the exact code depends on:
// - The two parameters are fitted flags, stand-ins for the size of the original file. Retail inlines only some of the
//   calls, and GCC's growth limit decides which. The tested values from 1535 to 1580 match, 1530 and 1581 do not.
//   Without either parameter the function has 4,460 bytes.
// - The explicit instances are stand-ins for the rest of the original file. They keep GCC from inlining these members
//   before the other optimizations.
// - The empty destructor of the vector is a fitted form. libstdc++ calls std::_Destroy() with the allocator there as
//   well. That loop leaves no code for this type, but with it the operands of one product at the sharp turn are
//   exchanged.
// - The copy "after" in the sharp turn loads the point as a whole before the difference.
// Each of these was removed once after the match, and every removal changes the code.
typedef __SIZE_TYPE__ size_t;
typedef __PTRDIFF_TYPE__ ptrdiff_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

inline void *operator new(size_t, void *place) throw() { return place; }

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

// The parts of libstdc++ 4.4.3 that this file uses, with the same division into inline and other functions:
// GCC's choice of the calls that it expands depends on it.
namespace __gnu_cxx {

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator &operator+=(const ptrdiff_t &count)
    {
        current += count;
        return *this;
    }
    __normal_iterator operator+(const ptrdiff_t &count) const { return __normal_iterator(current + count); }
    __normal_iterator operator-(const ptrdiff_t &count) const { return __normal_iterator(current - count); }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator==(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() == b.base();
}

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() != b.base();
}

template <class Pointer, class Container>
inline ptrdiff_t operator-(const __normal_iterator<Pointer, Container> &a, const __normal_iterator<Pointer, Container> &b)
{
    return a.base() - b.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline void swap(T &a, T &b)
{
    T old = a;
    a = b;
    b = old;
}

template <class T>
inline const T &max(const T &a, const T &b)
{
    if (a < b)
        return b;
    return a;
}

template <class T>
inline T *__niter_base(T *iterator)
{
    return iterator;
}

template <class Pointer, class Container>
inline Pointer __niter_base(__gnu_cxx::__normal_iterator<Pointer, Container> iterator)
{
    return iterator.base();
}

struct __copy_move {
    template <class From, class To>
    static To *__copy_m(From *first, From *last, To *result)
    {
        for (ptrdiff_t count = last - first; count > 0; --count) {
            *result = *first;
            ++first;
            ++result;
        }
        return result;
    }
};

template <class From, class To>
inline To *__copy_move_a(From *first, From *last, To *result)
{
    return __copy_move::__copy_m(first, last, result);
}

template <class InputIterator, class OutputIterator>
inline OutputIterator __copy_move_a2(InputIterator first, InputIterator last, OutputIterator result)
{
    return OutputIterator(std::__copy_move_a(std::__niter_base(first), std::__niter_base(last), std::__niter_base(result)));
}

template <class InputIterator, class OutputIterator>
inline OutputIterator copy(InputIterator first, InputIterator last, OutputIterator result)
{
    return std::__copy_move_a2(first, last, result);
}

template <class T>
inline T *copy_backward(T *first, T *last, T *result)
{
    for (ptrdiff_t count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template <class InputIterator, class ForwardIterator, class Alloc>
ForwardIterator __uninitialized_copy_a(InputIterator first, InputIterator last, ForwardIterator result, Alloc &allocator)
{
    ForwardIterator current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class InputIterator, class ForwardIterator, class Alloc>
inline ForwardIterator __uninitialized_move_a(InputIterator first, InputIterator last, ForwardIterator result, Alloc &allocator)
{
    return std::__uninitialized_copy_a(first, last, result, allocator);
}

template <class ForwardIterator, class Alloc>
void _Destroy(ForwardIterator first, ForwardIterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class T, class Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;

        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
        _Vector_impl(const Alloc &allocator) : Alloc(allocator), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&this->_M_impl); }
    const Alloc &_M_get_Tp_allocator() const { return *static_cast<const Alloc *>(&this->_M_impl); }

    _Vector_base() : _M_impl() {}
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

    vector() : _Base() {}
    vector(const vector &other) : _Base(other.size(), other._M_get_Tp_allocator())
    {
        this->_M_impl._M_finish = std::__uninitialized_copy_a(other.begin(), other.end(), this->_M_impl._M_start,
                                                              this->_M_get_Tp_allocator());
    }
    // Fitted: no loop over the elements here, see above.
    ~vector() {}

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    const_iterator begin() const { return const_iterator(this->_M_impl._M_start); }
    const_iterator end() const { return const_iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    size_t max_size() const { return this->_M_get_Tp_allocator().max_size(); }
    bool empty() const { return begin() == end(); }
    T &operator[](size_t index) { return *(this->_M_impl._M_start + index); }
    const T &operator[](size_t index) const { return *(this->_M_impl._M_start + index); }
    void clear() { _M_erase_at_end(this->_M_impl._M_start); }
    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    iterator erase(iterator position);
    iterator erase(iterator from, iterator to);
    void swap(vector &other)
    {
        std::swap(this->_M_impl._M_start, other._M_impl._M_start);
        std::swap(this->_M_impl._M_finish, other._M_impl._M_finish);
        std::swap(this->_M_impl._M_end_of_storage, other._M_impl._M_end_of_storage);
    }

protected:
    void _M_insert_aux(iterator position, const T &value);
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_impl._M_finish = position;
    }
};

template <class T, class Alloc>
typename vector<T, Alloc>::iterator vector<T, Alloc>::erase(iterator position)
{
    if (position + 1 != end())
        std::copy(position + 1, end(), position);
    --this->_M_impl._M_finish;
    this->_M_impl.destroy(this->_M_impl._M_finish);
    return position;
}

template <class T, class Alloc>
typename vector<T, Alloc>::iterator vector<T, Alloc>::erase(iterator from, iterator to)
{
    if (to != end())
        std::copy(to, end(), from);
    _M_erase_at_end(from.base() + (end() - to));
    return from;
}

template <class T, class Alloc>
void vector<T, Alloc>::_M_insert_aux(iterator position, const T &value)
{
    if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
        this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
        ++this->_M_impl._M_finish;
        T copy = value;
        std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
        *position = copy;
    } else {
        const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *new_start(this->_M_allocate(length));
        T *new_finish(new_start);
        this->_M_impl.construct(new_start + before, value);
        new_finish = 0;
        new_finish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), new_start,
                                                 this->_M_get_Tp_allocator());
        ++new_finish;
        new_finish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, new_finish,
                                                 this->_M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = new_start;
        this->_M_impl._M_finish = new_finish;
        this->_M_impl._M_end_of_storage = new_start + length;
    }
}

}

namespace glitch {

namespace core {

inline float reciprocal_squareroot(const float value)
{
    return 1.0f / sqrtf(value);
}

template <class T>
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
    vector3d operator-(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator+(const vector3d &other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }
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
            *this *= reciprocal_squareroot(length);
        return *this;
    }

    T X, Y, Z;
};

template <class T>
class line3d {
public:
    line3d(const vector3d<T> &a, const vector3d<T> &b) : start(a), end(b) {}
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

}

}

namespace boost {

// Partial: only the size matters here.
template <class T>
class intrusive_ptr {
    T *px;
};

}

namespace glitch {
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

class IBuffer;
class CVertexStreams;

}
}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

class PhysicAttributes;
class Map;

class GPS {
public:
    GPS();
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

namespace lines {

// The names are inferred. Parallel lines count as crossing.
template <typename T>
struct Line2 {
    Line2(const Vector3 &a, const Vector3 &b) : startX(a.X), startY(a.Y), endX(b.X), endY(b.Y) {}
    bool crosses(const Line2 &o) const
    {
        const T denominator = (o.endY - o.startY) * (endX - startX) - (o.endX - o.startX) * (endY - startY);
        if (denominator == 0)
            return true;
        const T a = ((o.endX - o.startX) * (startY - o.startY) - (o.endY - o.startY) * (startX - o.startX)) / denominator;
        if (a <= 1 && a >= 0) {
            const T b = ((endX - startX) * (startY - o.startY) - (endY - startY) * (startX - o.startX)) / denominator;
            if (b <= 1 && b >= 0)
                return true;
        }
        return false;
    }

    T startX, startY, endX, endY;
};

}

typedef lines::Line2<float> Line;

// The name is inferred.
static bool isShortcut(const Vector3 &a, const Vector3 &b, const Vector3 &c, const Vector3 &d)
{
    const Line other(c, d);
    const Line line(a, b);
    return a.getDistanceFromSQ(c) < 1500.0f * 1500.0f || line.crosses(other);
}

// Stand-ins for the other files and functions that use these members, see above.
template size_t PointList::_M_check_len(size_t count, const char *message) const;
template void ColorList::push_back(const glitch::video::SColor &value);
template float Vector3::getDistanceFromSQ(const Vector3 &) const;
template float Vector3::getLengthSQ() const;
template void IndexList::push_back(const unsigned short &value);
template void PointList::push_back(const Vector3 &value);
template float Vector3::getLength() const;
template Vector3 Vector3::operator-(const Vector3 &) const;
template Vector3 Vector3::operator*(float) const;
template Vector3 &Vector3::normalize();

void GPS::_filterPath(const Vector3 &position, PointList &path)
{
    int count = path.size();
    if (count > 1) {
        PointList points(path);
        count = points.size();
        bool changed = true;
        while (changed) {
            changed = false;
            if (count > 2) {
                if (points[0].getDistanceFromSQ(points[1]) < 1000.0f * 1000.0f) {
                    points.erase(points.begin() + 1);
                    --count;
                    changed = true;
                }
                if (points[count - 1].getDistanceFromSQ(points[count - 2]) < 1000.0f * 1000.0f) {
                    points.erase(points.begin() + count - 2);
                    --count;
                    changed = true;
                }
            }
            for (int i = 0; i < count - 1; ++i) {
                if (points[i].getDistanceFromSQ(points[i + 1]) < 1000.0f * 1000.0f) {
                    const Vector3 middle = (points[i] + points[i + 1]) * 0.5f;
                    points.erase(points.begin() + i);
                    points[i] = middle;
                    --count;
                    changed = true;
                }
            }
        }

        changed = true;
        Vector3 next, previous;
        while (count > 2 && changed) {
            changed = false;
            for (int i = 1; i < count - 1 && count > 2; ++i) {
                const Vector3 after = points[i + 1];
                next = after - points[i];
                next.normalize();
                previous = points[i - 1] - points[i];
                previous.normalize();
                if (previous.dot(next) > 0.5f) {
                    points.erase(points.begin() + i);
                    --count;
                    changed = true;
                }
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
                if (!passed && distance < previous && previous > 300.0f * 300.0f)
                    passed = true;
                if (passed && distance < best && distance < 1000.0f * 1000.0f) {
                    best = distance;
                    index = i;
                    closest = point;
                }
                previous = distance;
            }
            if (index != -1 && index < count - 2) {
                points.erase(points.begin(), points.begin() + index);
                if (closest.getDistanceFromSQ(points[0]) < 1000.0f * 1000.0f)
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
                if (!passed && distance < previous && previous > 300.0f * 300.0f)
                    passed = true;
                if (passed && distance < best && distance < 1000.0f * 1000.0f) {
                    best = distance;
                    index = i;
                    closest = point;
                }
                previous = distance;
            }
            if (index > 1 && index < count) {
                points.erase(points.begin() + index + 1, points.begin() + count - 1);
                if (closest.getDistanceFromSQ(points[points.size() - 1]) < 1000.0f * 1000.0f)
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
                if (isShortcut(p, q, points[j], points[j + 1])) {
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
