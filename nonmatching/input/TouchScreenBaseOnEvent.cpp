// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-copy-prop
void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

template <typename T>
class GameAllocator {
public:
    typedef unsigned int size_type;

    T *allocate(size_type count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_type) { CustomFree(memory, 0); }
    void construct(T *at, const T &value) { ::new (static_cast<void *>(at)) T(value); }
};

// The parts of the libstdc++ vector that this file uses, in the shape of GCC 4.4's headers.
// Functions that are only declared stay out of line in the game.
namespace __gnu_cxx {

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b);

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn)); // Unnamed in retail.

template <typename T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <typename From, typename To>
To copy_backward(From first, From last, To result);

template <typename Iterator, typename T>
void fill(Iterator first, Iterator last, const T &value);

template <typename Iterator, typename T, typename Alloc>
void __uninitialized_fill_n_a(Iterator first, unsigned int count, const T &value, Alloc &allocator);

template <typename Iterator, typename Alloc>
inline void _Destroy(Iterator, Iterator, Alloc &)
{
}

template <typename From, typename To, typename Alloc>
To __uninitialized_move_a(From first, From last, To result, Alloc &allocator);

template <typename T, typename Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&_M_impl); }
    T *_M_allocate(unsigned int count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, unsigned int count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;
    using _Base::_M_allocate;
    using _Base::_M_impl;
    using _Base::_M_get_Tp_allocator;

public:
    typedef unsigned int size_type;
    typedef T *pointer;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    size_type size() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    bool empty() const { return _M_impl._M_start == _M_impl._M_finish; }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }
    size_type max_size() const { return size_type(-1) / sizeof(T); }

    void resize(size_type count, T value = T())
    {
        if (count < size())
            _M_impl._M_finish = _M_impl._M_start + count;
        else
            insert(end(), count - size(), value);
    }
    void insert(iterator position, size_type count, const T &value) { _M_fill_insert(position, count, value); }
    void _M_fill_insert(iterator position, size_type count, const T &value)
    {
        if (count != 0) {
            if (size_type(_M_impl._M_end_of_storage - _M_impl._M_finish) >= count) {
                T copied = value;
                const size_type elements_after = end() - position;
                pointer old_finish(_M_impl._M_finish);
                if (elements_after > count) {
                    std::__uninitialized_move_a(_M_impl._M_finish - count, _M_impl._M_finish, _M_impl._M_finish,
                                                _M_get_Tp_allocator());
                    _M_impl._M_finish += count;
                    std::copy_backward(position.base(), old_finish - count, old_finish);
                    std::fill(position.base(), position.base() + count, copied);
                } else {
                    std::__uninitialized_fill_n_a(_M_impl._M_finish, count - elements_after, copied,
                                                  _M_get_Tp_allocator());
                    _M_impl._M_finish += count - elements_after;
                    std::__uninitialized_move_a(position.base(), old_finish, _M_impl._M_finish, _M_get_Tp_allocator());
                    _M_impl._M_finish += elements_after;
                    std::fill(position.base(), old_finish, copied);
                }
            } else {
                const size_type length = _M_check_len(count, "vector::_M_fill_insert");
                const size_type elements_before = position - begin();
                pointer new_start(_M_allocate(length));
                pointer new_finish(new_start);
                std::__uninitialized_fill_n_a(new_start + elements_before, count, value, _M_get_Tp_allocator());
                new_finish = 0;
                new_finish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), new_start,
                                                         _M_get_Tp_allocator());
                new_finish += count;
                new_finish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, new_finish,
                                                         _M_get_Tp_allocator());
                _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
                _M_impl._M_start = new_start;
                _M_impl._M_finish = new_finish;
                _M_impl._M_end_of_storage = new_start + length;
            }
        }
    }
    ~vector();

    void push_back(const T &value)
    {
        // libstdc++ tests for free room first; only this order gives retail's code in createWeaponInfoPool.
        if (_M_impl._M_finish == _M_impl._M_end_of_storage) {
            _M_insert_aux(end(), value);
        } else {
            _M_impl.construct(_M_impl._M_finish, value);
            ++_M_impl._M_finish;
        }
    }

private:
    size_type _M_check_len(size_type count, const char *caller) const
    {
        if (max_size() - size() < count)
            __throw_length_error(caller);
        const size_type length = size() + std::max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }

    void _M_insert_aux(iterator position, const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, *(_M_impl._M_finish - 1));
            ++_M_impl._M_finish;
            T copied = value;
            std::copy_backward(position.base(), _M_impl._M_finish - 2, _M_impl._M_finish - 1);
            *position = copied;
        } else {
            const size_type length = _M_check_len(size_type(1), "vector::_M_insert_aux");
            const size_type elements_before = position - begin();
            pointer new_start(_M_allocate(length));
            pointer new_finish(new_start);
            _M_impl.construct(new_start + elements_before, value);
            new_finish = 0;
            new_finish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), new_start,
                                                     _M_get_Tp_allocator());
            ++new_finish;
            new_finish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, new_finish,
                                                     _M_get_Tp_allocator());
            std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
            _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
            _M_impl._M_start = new_start;
            _M_impl._M_finish = new_finish;
            _M_impl._M_end_of_storage = new_start + length;
        }
    }

};

}


// Copy of the declarations in TouchScreenBase.h with the two changes named below.
namespace glf {

template <typename T>
struct Point {
    Point() {}
    Point(T x, T y) : x(x), y(y) {}

    T x;
    T y;
};

struct CoreEvent;

}

namespace glitch {
namespace core {

template <typename T>
struct vector2d {
    vector2d(T x, T y) : X(x), Y(y) {}
    bool operator<=(const vector2d<T> &other) const { return X <= other.X && Y <= other.Y; }
    bool operator>=(const vector2d<T> &other) const { return X >= other.X && Y >= other.Y; }

    T X;
    T Y;
};

template <typename T>
class rect {
public:
    bool isPointInside(const vector2d<T> &point) const
    {
        return UpperLeftCorner <= point && LowerRightCorner >= point;
    }

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

}
}

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

// Collects the touches of the screen, and of the touch pads of the Xperia Play.
class TouchScreenBase : public IUpdatable {
public:
    // Names inferred from the use of the pads.
    enum TouchType { TOUCH_SCREEN, TOUCH_RIGHT_PAD, TOUCH_LEFT_PAD };

    TouchScreenBase();
    virtual ~TouchScreenBase();
    virtual void update(double time);
    virtual bool canUpdate() const;
    virtual float getLeftBound() const = 0;
    virtual float getRightBound() const = 0;
    virtual float getTopBound() const = 0;
    virtual float getBottomBound() const = 0;
    virtual void touchBegan(const glf::Point<short> &point, long id, int type);
    virtual void touchMoved(const glf::Point<short> &point, long id, int type);
    virtual void touchEnded(const glf::Point<short> &point, long id, int type);
    virtual void touchCancelled(const glf::Point<short> &point, long id, int type);
    virtual bool isRegionPressed(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float> &region) const;
    virtual glf::Point<short> *getTouchPoint(long id);
    virtual int getTouchType(long id);
    virtual glf::Point<short> *getFirstTouchPoint(long id);
    virtual int getNumPoints(long id) const;
    virtual glf::Point<short> getTouchDisplacement(long id) const;
    virtual int getSwipeDirection(long id) const;

    void OnEvent(const glf::CoreEvent &event);
    void clear();
    void clearTouchPoint(long id);
    void enable();
    void disable();
    bool isEnabled() const;
    unsigned int getTouchIDList(long *ids, unsigned int capacity) const;

    static TouchScreenBase *s_touchScreenBase;

protected:
    long getID(long externalId);

private:
    enum { TOUCH_COUNT = 8 };

    struct TouchPoint {
        TouchPoint() : hasPoints(false), active(false) {}

        glf::Point<short> first;
        glf::Point<short> current;
        glf::Point<short> updated; // The current point at the last update.
        glf::Point<short> displacement; // Movement between the last two updates.
        glf::Point<short> previous;
        double lastTouchTime;
        bool hasPoints;
        int numPoints;
        int swipeDirection;
        bool active;
        long externalId;
        int type;
    };

    void _trace(const char *message) const;

    TouchPoint points[TOUCH_COUNT];
    double currentTime;
    bool enabled;
    int slotCount;
};

namespace glf {

long long GetMilliseconds();

// Partial layout of a touch event; the names of the members are inferred.
struct CoreEvent {
    CoreEvent(unsigned short type) : type(type), unknown_02(0), unknown_04(0), time(GetMilliseconds()) {}

    unsigned short type;
    unsigned short unknown_02;
    int unknown_04;
    long long time;
};

struct TouchEvent : CoreEvent {
    TouchEvent(unsigned short type) : CoreEvent(type), unknown_10(0), id(0) {}

    int unknown_10;
    int id;
    Point<short> point;
};

}

struct MyTp {
    MyTp() {}
    int type;
    int unknown_04;
    int id;
    glf::Point<short> point;
};

// NONMATCHING: 1392 bytes as in retail; 6 of 348 words differ, first at +0x24: the type of the event is in r7 and the y
// coordinate in sl, retail has them the other way round. Differences from TouchScreenBase.cpp:
// - TouchScreenBase declares OnEvent here.
// - glf::Point has no copy constructor of its own here; one matching function of TouchScreenBase.cpp needs it.
// - Without -fno-tree-copy-prop the nine comparisons of the loop index have exchanged operands (24 words differ).
// The unused 16 byte copy at the end of the loop is the default argument of vector::resize.
// Tried: 24 orders of the members, 12 constructors, local copies of each member, ten loop forms.
void TouchScreenBase::OnEvent(const glf::CoreEvent &event)
{
    if (!enabled)
        return;
    const glf::TouchEvent &touch = static_cast<const glf::TouchEvent &>(event);
    MyTp added;
    added.type = touch.type;
    added.unknown_04 = touch.unknown_10;
    added.id = touch.id;
    added.point = touch.point;
    static std::vector<MyTp, GameAllocator<MyTp> > events;
    events.push_back(added);
    if (events.size() != 0) {
    for (int i = 0; events.size() > i; ++i) {
        const MyTp &item = events[i];
        glf::TouchEvent current(item.type);
        current.unknown_10 = item.unknown_04;
        current.id = item.id;
        current.point = item.point;
        switch (current.type) {
        case 214: {
            const long id = getID(current.id);
            if (id >= 0)
                touchBegan(current.point, id, TOUCH_SCREEN);
            break;
        }
        case 215: {
            const long id = getID(current.id);
            if (id >= 0)
                touchMoved(current.point, id, TOUCH_SCREEN);
            break;
        }
        case 216: {
            const long id = getID(current.id);
            if (id >= 0)
                touchEnded(current.point, id, TOUCH_SCREEN);
            break;
        }
        case 217: {
            const long id = getID(current.id);
            if (id >= 0)
                touchBegan(current.point, id, TOUCH_LEFT_PAD);
            break;
        }
        case 218: {
            const long id = getID(current.id);
            if (id >= 0)
                touchMoved(current.point, id, TOUCH_LEFT_PAD);
            break;
        }
        case 219: {
            const long id = getID(current.id);
            if (id >= 0)
                touchEnded(current.point, id, TOUCH_LEFT_PAD);
            break;
        }
        case 220: {
            const long id = getID(current.id);
            if (id >= 0)
                touchBegan(current.point, id, TOUCH_RIGHT_PAD);
            break;
        }
        case 221: {
            const long id = getID(current.id);
            if (id >= 0)
                touchMoved(current.point, id, TOUCH_RIGHT_PAD);
            break;
        }
        case 222: {
            const long id = getID(current.id);
            if (id >= 0)
                touchEnded(current.point, id, TOUCH_RIGHT_PAD);
            break;
        }
        }
    }
    events.resize(0);
    }
}
