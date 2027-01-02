// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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
    __normal_iterator() {}
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) &operator*() const { return *current; }
    Pointer operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(int count) const { return __normal_iterator(current + count); }
    __normal_iterator operator-(int count) const { return __normal_iterator(current - count); }
    __normal_iterator &operator+=(int count)
    {
        current += count;
        return *this;
    }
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

template <typename Iterator>
inline int __distance(Iterator first, Iterator last) { return last - first; }
template <typename Iterator>
inline int distance(Iterator first, Iterator last) { return std::__distance(first, last); }

template <typename T>
inline void swap(T &a, T &b)
{
    T old = a;
    a = b;
    b = old;
}

template <typename InputIterator, typename OutputIterator>
OutputIterator copy(InputIterator first, InputIterator last, OutputIterator result);

template <typename InputIterator, typename T>
inline T *uninitialized_copy(InputIterator first, InputIterator last, T *result)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        ::new (static_cast<void *>(&*current)) T(*first);
    return current;
}
template <typename InputIterator, typename T>
inline T *__uninitialized_copy_a(InputIterator first, InputIterator last, T *result)
{
    return std::uninitialized_copy(first, last, result);
}

template <typename T>
inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template <typename T, typename Alloc>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : first(0), last(0), storage_end(0) {}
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
    void swap(vector &other)
    {
        std::swap(first, other.first);
        std::swap(last, other.last);
        std::swap(storage_end, other.storage_end);
    }
    void insert(iterator position, iterator from, iterator to) { _M_range_insert(position, from, to); }

private:
    unsigned int _M_check_len(unsigned int count, const char *message) const;
    T *_M_allocate(unsigned int count) { return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0; }
    void _M_range_insert(iterator position, iterator from, iterator to)
    {
        // Fitted: this test is always true and leaves no code, but GCC expects the insertion less often with it.
        if (end() - position >= 0) {
            if (from != to) {
                const unsigned int count = std::distance(from, to);
                if ((unsigned int)(storage_end - last) >= count) {
                    const unsigned int elems_after = end() - position;
                    iterator old_finish(last);
                    if (elems_after > count) {
                        std::__uninitialized_copy_a(last - count, last, last);
                        last += count;
                        std::copy(position, old_finish - count, old_finish);
                        std::copy(from, to, position);
                    } else {
                        iterator mid = from;
                        mid += elems_after;
                        std::__uninitialized_copy_a(mid, to, last);
                        last += count - elems_after;
                        std::__uninitialized_copy_a(position.base(), old_finish.base(), last);
                        last += elems_after;
                        std::copy(from, mid, position);
                    }
                } else {
                    const unsigned int length = _M_check_len(count, "vector::_M_range_insert");
                    T *new_start = _M_allocate(length);
                    T *new_finish = new_start;
                    new_finish = std::__uninitialized_copy_a(first, position.base(), new_start);
                    new_finish = std::__uninitialized_copy_a(from, to, new_finish);
                    new_finish = std::__uninitialized_copy_a(position.base(), last, new_finish);
                    std::_Destroy(first, last);
                    if (first != 0)
                        CustomFree(first, 0);
                    first = new_start;
                    last = new_finish;
                    storage_end = new_start + length;
                }
            }
        }
    }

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
    vector3d &operator/=(T divisor)
    {
        const T factor = 1 / divisor;
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }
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

template float Vector3::getLength() const;
template Vector3 &Vector3::operator/=(float);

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
    bool hasPath() const
    {
        if (!path.empty())
            return true;
        return false;
    }
    static int getLastIndex(int count) { return count - 1; }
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

// Not matching yet: 1528 bytes in both, 4 of 382 words differ, all in the inlined range insert (+0x544): retail
// calculates the new end in r5, here the first three steps use r3. The notes up to round 21 describe the form before.
// 1. +0x384: retail keeps the size of the inserted range in r0 and the free room in r1; here the two are swapped.
// GCC orders them by the numbers that it gives to the values, so other declarations and accessors move them.
// Proved: hasPath() and getLastIndex() (both names inferred) and the explicit instances of getLength and /= are
// needed for the block order and the late divisions. Tried on the insert: 29 combinations of named room, end(),
// a finish accessor, std::distance, reference parameters and a dispatch helper.
// Tried in round 11 (attempt 6): 22 combinations of "used" on the vector helpers and a copy loop with the test inside.
// "used" on insert() moves the destination of the first copy from r2 to r0; none reaches retail.
// Round 13: the two weights of the cost were exchanged (0.7 belongs to the distance, 0.3 to the way along the path), which
// settles the order of the literals. With the real headers of libstdc++ 4.4.3 the second difference goes away in a file
// with all GPS functions, built with "--param inline-unit-growth=0 --param large-unit-insns=7500": 1528 bytes, 10 words,
// all of them the two registers of the first difference. Alone, the real headers give 1604 bytes, because GCC expands
// more; explicit instances of copy, copy_backward, size, _M_check_len and erase give 1552, also with operator- 1804.
// Attempts in round 13: six.
// Round 14, four attempts (searches of 32 to 48 forms): std::distance() for the number of elements, the library's two
// layers under __uninitialized_copy_a() and an explicit instance of the iterator's operator-() together settle the compare
// of "last" with the position at +0x540. An instance of size() gives 1552 bytes. No effect on the two registers: eleven
// forms of the room test, four of the counts, and the order, names and nesting of the statements around the insert.
// Round 15, four attempts (searches of 24 to 47 forms), still ten words. From the log of the register allocator: the count
// wants r1, because it is the argument of _M_check_len(), and this keeps the calculation of the room out of r1. Retail's
// registers follow if the count has no such wish, for example if the argument is a value of its own. Conversions, copies,
// a helper around the slow path and hints on the outer tests do not give that.
// Round 16, one attempt (35 forms): the argument of _M_check_len() calculated on its own stays ten words or repeats the
// division (1,544 to 1,576 bytes); nine forms of a helper for the room test, early or late, do not help either.
// Round 19, four attempts (32 to 48 forms), still ten words: -fno-unit-at-a-time, a do loop with a test in front, iterators
// assigned after their declaration, the order of the declarations, nested tests and early returns around the insert, one
// hint on each of six tests, and other names for the values around the erase. In the file with all GPS functions, the real
// headers of libstdc++ and the copy there give the same ten words with two limits and four sets of instances, so neither
// the library's text nor its instances cause them. Early returns make the function 12 to 24 bytes longer. Hints that make
// the insert rare leave the two registers as they are, so the estimated frequency is not the cause either.
// Round 22, one attempt (48 forms), still ten words: explicit instances of operator+, operator- and operator* in every
// combination, and the point declared before the segment or initialized directly, change nothing. The connection declared
// before the target gives 1,524 bytes. The two registers belong to integers, so the vectors do not decide them.
// Round 21 of w06, six attempts (10 to 50 forms each), still ten words, but the cause in the allocator's log is known.
// The argument of _M_check_len() is not it: with a constant argument the two registers stay as they are. It is the
// product count * 3 after the first copy. The allocator gives it r1 before the chains, and the wish for r1 goes on over
// the copies from the product to the count and from there to the count's last partial value. So the free room avoids r1.
// The second step weighs frequency / 8 * 2 / 4, rounded down. It vanishes if the block of the room test has a frequency
// below 160 (of 10,000). It has 190 here: 272 for the block before "from != to", times 69.8 percent.
// Proof: with explicit instances of Vector3's operator==() and of std::distance(), and without the one of operator-(), the
// block gets 156 and the two registers are retail's. But then 22 other words differ: the expanded call of operator==()
// lowers all blocks after connection.empty(), and the block for "index <= 0" falls from 172 to 142, behind the block
// that calls _computeNewPath() (170). Retail needs 172 there and less than 160 at the room test.
// So look for a form that lowers only the insert (59 percent or less for "from != to"). No effect: integers or a named
// bool in this test, the test repeated around insert(), seven forms of the first test, begin() != end() for the connection,
// a while loop. Worse: size() != 0 for the connection (1,812 bytes), a longer operator!=() (1,780, or 36 words).
// Round 22 of w06, six attempts (at most 50 forms each): ten words became four. Retail has a shared copy of the iterator's
// operator-() (0x40c34c), but without an explicit instance here GCC expands all its calls and keeps the size. The fitted
// test end() - position >= 0 in _M_range_insert() lowers the block of the room test from 190 to 138, which gives the
// count r0 and the room r1. The empty loop of _Destroy() settles the compare of "last" with the position at +0x53c.
// The last four words probably need the block after the last copy at 40 or more, as its wish for r5 counts frequency / 8;
// it has 37. That would be a frequency of 149 to 159 at the room test, 0.55 to 0.58 of the block before the insert (272).
// Frequencies at the room test of other forms: no test 231, a named int elems_after 169, "== 0" or a comparison with
// size() 95 (CustomAlloc()'s block falls below 10 and GCC optimizes it for size), position - end() <= 0 51. A test on the
// count instead of "from != to" gives 1,544 bytes or more. Ten forms of the tests around the insert (early returns,
// shared calls at the end, the equal case last) leave 272 or change the size (1,504 to 1,572 bytes).
// Finds the point of the path that is the best to return to, and appends the
// connection from the given position to what is left of the path.
void GPS::_attachToPath(const Vector3 &position)
{
    if (!hasPath()) {
        _computeNewPath(destination);
        return;
    }
    const int count = path.size();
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
