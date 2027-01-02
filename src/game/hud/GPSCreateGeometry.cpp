// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time
// GPS::_createGeometry: builds the triangles of the line that shows the path on the map. The vector follows libstdc++
// of GCC 4.4.3.
//
// What the exact code depends on:
// - GCC expands 13 of the 22 calls of push_back() for the corners before the growth limit of a large function stops it,
//   and the limits decide by the order of its queue. So the functions that wait in the queue have to be the same as in
//   the original file, which held all functions of GPS. The explicit instances below, their order, and the body of
//   _attachToPath() are stand-ins for the rest of that file. Each instance was removed once after the match, and every
//   removal changes the code.
// - The instance of operator->() also keeps GCC from expanding that call before it predicts the branches. The call of
//   __assert2() gets the frequency 9 instead of 6 for that reason, which puts the allocation blocks at the end of the
//   function in retail's order.
// - The copy of the normal "before" is a fitted form: without it the operands of eight compares and branches differ.
// - -fno-unit-at-a-time is a fitted flag: without it six words differ.
typedef __SIZE_TYPE__ size_t;
typedef __PTRDIFF_TYPE__ ptrdiff_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);
extern "C" double atan2(double y, double x);

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

inline void *operator new(size_t, void *place) throw() { return place; }

template <class T>
class GameAllocator {
public:
    GameAllocator() throw() {}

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
inline ptrdiff_t operator-(const __normal_iterator<Pointer, Container> &a,
                           const __normal_iterator<Pointer, Container> &b)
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
    return OutputIterator(
        std::__copy_move_a(std::__niter_base(first), std::__niter_base(last), std::__niter_base(result)));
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
ForwardIterator __uninitialized_copy_a(InputIterator first, InputIterator last, ForwardIterator result,
                                       Alloc &allocator)
{
    ForwardIterator current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <class InputIterator, class ForwardIterator, class Alloc>
inline ForwardIterator __uninitialized_move_a(InputIterator first, InputIterator last, ForwardIterator result,
                                              Alloc &allocator)
{
    return std::__uninitialized_copy_a(first, last, result, allocator);
}

template <class ForwardIterator, class Alloc>
void _Destroy(ForwardIterator first, ForwardIterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <class Iterator>
inline ptrdiff_t distance(Iterator first, Iterator last)
{
    return last - first;
}

template <class Iterator, class Distance>
inline void advance(Iterator &iterator, Distance count)
{
    iterator += count;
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
    ~vector() { std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator()); }

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    const_iterator begin() const { return const_iterator(this->_M_impl._M_start); }
    const_iterator end() const { return const_iterator(this->_M_impl._M_finish); }
    size_t size() const { return size_t(this->_M_impl._M_finish - this->_M_impl._M_start); }
    size_t max_size() const { return this->_M_get_Tp_allocator().max_size(); }
    bool empty() const { return begin() == end(); }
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
    iterator erase(iterator from, iterator to);
    template <class InputIterator>
    void insert(iterator position, InputIterator from, InputIterator to)
    {
        _M_insert_dispatch(position, from, to);
    }
    void swap(vector &other)
    {
        std::swap(this->_M_impl._M_start, other._M_impl._M_start);
        std::swap(this->_M_impl._M_finish, other._M_impl._M_finish);
        std::swap(this->_M_impl._M_end_of_storage, other._M_impl._M_end_of_storage);
    }

protected:
    template <class InputIterator>
    void _M_insert_dispatch(iterator position, InputIterator from, InputIterator to)
    {
        _M_range_insert(position, from, to);
    }
    template <class ForwardIterator>
    void _M_range_insert(iterator position, ForwardIterator from, ForwardIterator to);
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

template <class T, class Alloc>
template <class ForwardIterator>
void vector<T, Alloc>::_M_range_insert(iterator position, ForwardIterator from, ForwardIterator to)
{
    if (from != to) {
        const size_t count = std::distance(from, to);
        if (size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_finish) >= count) {
            const size_t elems_after = end() - position;
            T *old_finish(this->_M_impl._M_finish);
            if (elems_after > count) {
                std::__uninitialized_move_a(this->_M_impl._M_finish - count, this->_M_impl._M_finish,
                                            this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count;
                std::copy_backward(position.base(), old_finish - count, old_finish);
                std::copy(from, to, position);
            } else {
                ForwardIterator middle = from;
                std::advance(middle, elems_after);
                std::__uninitialized_copy_a(middle, to, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count - elems_after;
                std::__uninitialized_move_a(position.base(), old_finish, this->_M_impl._M_finish,
                                            this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += elems_after;
                std::copy(from, middle, position);
            }
        } else {
            const size_t length = _M_check_len(count, "vector::_M_range_insert");
            T *new_start(this->_M_allocate(length));
            T *new_finish(new_start);
            new_finish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), new_start,
                                                     this->_M_get_Tp_allocator());
            new_finish = std::__uninitialized_copy_a(from, to, new_finish, this->_M_get_Tp_allocator());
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

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int references;
};

namespace core {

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
        vector3d result(*this);
        result -= other;
        return result;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d operator*(T factor) const { return vector3d(X * factor, Y * factor, Z * factor); }
    vector3d &operator/=(T divisor)
    {
        const T factor = 1 / divisor;
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    vector3d &operator*=(T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T dot(const vector3d &other) const { return Z * other.Z + (X * other.X + Y * other.Y); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }
    T getDistanceFrom(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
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

    T X, Y, Z;
};

template <class T>
class line3d {
public:
    line3d(const vector3d<T> &a, const vector3d<T> &b) : start(a), end(b) {}
    T getLength() const { return start.getDistanceFrom(end); }
    vector3d<T> getClosestPoint(vector3d<T> point) const
    {
        const vector3d<T> offset = point - start;
        vector3d<T> direction = end - start;
        const T length = direction.getLength();
        if (length != 0) {
            direction /= length;
            const T distance = direction.dot(offset);
            if (distance < 0)
                return start;
            if (distance > length)
                return end;
            return start + direction * distance;
        }
        return end;
    }

    vector3d<T> start, end;
};

template <class T>
struct dimension2d {
    T Width, Height;
};

template <class T>
class vector2d {
public:
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}

    T X, Y;
};

template <class T>
class rect {
public:
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }
    vector2d<T> getSize() const { return vector2d<T>(getWidth(), getHeight()); }

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

}

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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
namespace video {

class SColor {
public:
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

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown_08[16];
    core::dimension2d<int> size;
};

}

}

typedef glitch::core::vector3d<float> Vector3;
typedef std::vector<Vector3, GameAllocator<Vector3> > PointList;
typedef std::vector<glitch::video::SColor, GameAllocator<glitch::video::SColor> > ColorList;
typedef std::vector<unsigned short, GameAllocator<unsigned short> > IndexList;

class PhysicAttributes {
public:
    unsigned char unknown_00[0x54];
    int unknown_54;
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
private:
    void _retrievePath(const Vector3 &position, PointList &path, bool unknown);
    void _filterPath(const Vector3 &position, PointList &path);
    void _createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices);
    void _computeNewPath(const Vector3 &position);
    void _attachToPath(const Vector3 &position);
    bool hasPath() const
    {
        if (!path.empty())
            return true;
        return false;
    }
    static int getLastIndex(int count) { return count - 1; }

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

// Stand-ins for the other callers of the original file, see above. Retail exports only some of them.
template size_t PointList::_M_check_len(size_t count, const char *message) const;
template void ColorList::push_back(const glitch::video::SColor &value);
template float Vector3::getDistanceFromSQ(const Vector3 &) const;
template float Vector3::getLengthSQ() const;
template void PointList::push_back(const Vector3 &value);
template glitch::core::vector2d<float> glitch::core::rect<float>::getSize() const;
template Vector3 Vector3::operator-(const Vector3 &) const;
template Vector3 Vector3::operator*(float) const;
template glitch::video::ITexture *boost::intrusive_ptr<glitch::video::ITexture>::operator->() const;
template Vector3 &Vector3::operator/=(float);
template Vector3 &Vector3::normalize();

namespace {

const float PI = 3.14159265359f;

}

void GPS::_createGeometry(const PointList &path, PointList &positions, ColorList &colors, IndexList &indices)
{
    positions.clear();
    indices.clear();
    colors.clear();
    if (!map || path.size() <= 1)
        return;

    const glitch::core::rect<float> &bounds = map->bounds;
    const glitch::core::vector2d<float> corner = bounds.UpperLeftCorner;
    const glitch::core::vector2d<float> extent = bounds.getSize();
    const glitch::core::dimension2d<int> size = map->texture->size;
    PointList points;
    const size_t count = path.size();
    for (int i = 0; i < static_cast<int>(count); ++i)
        points.push_back(Vector3((path[i].X - corner.X) / extent.X * size.Width,
                                 (1.0f - (path[i].Y - corner.Y) / extent.Y) * size.Height, 0.0f));

    const glitch::video::SColor edge(0, 0, 0, 0);
    const size_t last = count - 1;
    PointList normals;
    for (int i = 0; i < static_cast<int>(last); ++i) {
        Vector3 direction = points[i + 1] - points[i];
        direction.normalize();
        normals.push_back(Vector3(-direction.Y, direction.X, 0.0f));
    }

    const float inner = width;
    const float outer = width + 1.0f;
    positions.push_back(points[0] - normals[0] * outer);
    positions.push_back(points[0] - normals[0] * inner);
    positions.push_back(points[0] + normals[0] * inner);
    positions.push_back(points[0] + normals[0] * outer);
    colors.push_back(edge);
    colors.push_back(color);
    colors.push_back(color);
    colors.push_back(edge);

    for (int i = 1; i < static_cast<int>(last); ++i) {
        const Vector3 &point = points[i];
        const Vector3 &before = normals[i - 1];
        const Vector3 &after = normals[i];
        const Vector3 first = before;
        Vector3 miter = first + after;
        miter.normalize();
        const float projection = before.dot(miter);
        if (projection != 0)
            miter *= 1.0f / projection;
        float angle = atan2(after.Y, after.X) - atan2(before.Y, before.X);
        while (angle < -PI)
            angle += 2 * PI;
        while (angle > PI)
            angle -= 2 * PI;
        if (angle >= 0) {
            positions.push_back(point - before * outer);
            positions.push_back(point - before * inner);
            colors.push_back(edge);
            colors.push_back(color);
            positions.push_back(point - after * outer);
            positions.push_back(point - after * inner);
            positions.push_back(point + miter * inner);
            positions.push_back(point + miter * outer);
            colors.push_back(edge);
            colors.push_back(color);
            colors.push_back(color);
            colors.push_back(edge);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 3);
            indices.push_back((i - 1) * 6 + 6);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 8);
        } else {
            positions.push_back(point + before * inner);
            positions.push_back(point + before * outer);
            colors.push_back(color);
            colors.push_back(edge);
            positions.push_back(point - miter * outer);
            positions.push_back(point - miter * inner);
            positions.push_back(point + after * inner);
            positions.push_back(point + after * outer);
            colors.push_back(edge);
            colors.push_back(color);
            colors.push_back(color);
            colors.push_back(edge);
            indices.push_back((i - 1) * 6 + 6);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 1);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 5);
            indices.push_back((i - 1) * 6 + 2);
            indices.push_back((i - 1) * 6 + 3);
            indices.push_back((i - 1) * 6 + 7);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 8);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 9);
            indices.push_back((i - 1) * 6 + 4);
            indices.push_back((i - 1) * 6 + 5);
        }
    }

    const int row = last - 1;
    positions.push_back(points[last] - normals[last - 1] * outer);
    positions.push_back(points[last] - normals[last - 1] * inner);
    positions.push_back(points[last] + normals[last - 1] * inner);
    positions.push_back(points[last] + normals[last - 1] * outer);
    colors.push_back(edge);
    colors.push_back(color);
    colors.push_back(color);
    colors.push_back(edge);
    indices.push_back(row * 6 + 4);
    indices.push_back(row * 6);
    indices.push_back(row * 6 + 5);
    indices.push_back(row * 6 + 5);
    indices.push_back(row * 6);
    indices.push_back(row * 6 + 1);
    indices.push_back(row * 6 + 5);
    indices.push_back(row * 6 + 1);
    indices.push_back(last * 6);
    indices.push_back(last * 6);
    indices.push_back(row * 6 + 1);
    indices.push_back(row * 6 + 2);
    indices.push_back(last * 6);
    indices.push_back(row * 6 + 2);
    indices.push_back(row * 6 + 7);
    indices.push_back(row * 6 + 7);
    indices.push_back(row * 6 + 2);
    indices.push_back(row * 6 + 3);
}

// Matches in GPSAttachToPath.cpp and emits no code here. It is the second caller of the vector's destructor and of the
// iterator's operator-(), without which GCC expands both too early in _createGeometry(). hasPath() and getLastIndex()
// are inferred names, as in that file.
// Stand-in for the definition in the same retail file: without used GPS::_createGeometry has 10024 bytes in place of 9944.
inline __attribute__((gnu_inline, used)) void GPS::_attachToPath(const Vector3 &position)
{
    if (!hasPath()) {
        _computeNewPath(destination);
        return;
    }
    const int count = path.end() - path.begin();
    Vector3 target = path[0];
    const int last = getLastIndex(count);
    float best = 3.40282347e+38f;
    float travelled = 0.0f;
    int index = -1;
    for (int i = 0; i < last; ++i) {
        const glitch::core::line3d<float> segment(path[i], path[i + 1]);
        Vector3 point;
        point = segment.getClosestPoint(position);
        const float along = travelled + path[i].getDistanceFrom(point) / 1000.0f;
        const float distance = position.getDistanceFrom(point) / 1000.0f;
        const float cost = distance * 0.7f + along * 0.3f;
        if (cost < best) {
            best = cost;
            index = i;
            target = point;
        }
        travelled += segment.getLength() / 1000.0f;
    }

    target.Z = 999999.0f;
    PointList connection;
    _retrievePath(target, connection, false);
    if (!connection.empty()) {
        if (connection[0] == path[0]) {
            path.swap(connection);
            _filterPath(destination, path);
            _createGeometry(path, positions, colors, indices);
        } else if (physics->unknown_58 <= 10000) {
            if (index > 0 && index < count - 2)
                path.erase(path.end() - (count - index), path.end());
            _filterPath(target, connection);
            path.insert(path.end(), connection.begin(), connection.end());
            _filterPath(destination, path);
            _createGeometry(path, positions, colors, indices);
        }
    }
}
