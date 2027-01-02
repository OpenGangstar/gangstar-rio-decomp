// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: 2,716 bytes as in retail; 4 words differ since round 28. All blocks, calls, registers and stack slots agree.
// One difference is left: at +0x2f8 and +0x434 the comparisons of strlen()'s result with the old capacity and with the position have
// their operands in the other order. GCC puts the SSA name with the lower number first, and strlen() has the lower one here.
// Round 28 (w16).
//   Registers at +0x500 to +0x6fc: solved by a second test for the empty range in _S_construct(), a fitted one. The weight of the
//     block with CustomAlloc() falls from 43 to 34. A second null test does the same; before the null test it moves cold blocks.
//   The two comparisons, three attempts, none changes them:
//     1. length(), operator=(text) and assign(text) as extern template, alone and together. length() is so small that it is still
//        expanded early, and a caller that is expanded late makes strlen()'s name before it expands assign(): 260 against 296, 335.
//     2. The length to assign() by reference, in five forms. The position is then compared in retail's order at first, with a
//        name 341 for the length, until the copy propagation puts strlen()'s own name back and turns the operands.
//     3. The target or the level through a conditional value in front of strlen(), so that jump threading copies its block: other blocks.
// Round 26 (w16). The report "retail does not load a local GOT slot" at 0x562504 was only a consequence: the literal pool
// follows the order of the cold blocks. What put these blocks in order, found with build/shared/blockheap.py:
//   - getInstance() of the light factory marked as used, for its other callers. isLoaded() is a plain conversion again.
//   - The test of the null text in _S_construct() through a helper, isNullPointer(), as the library has it. It puts the
//     null text in its place. Until round 27 a fitted late helper for the end of the text did the same; it is gone.
//   - __builtin_expect in _S_construct() had no effect and is gone.
// Searches without gain for the order of the blocks: the infos loop, the loop body, the node loops, the level loop, the body of
// the scene loop and resize() as late helpers; 21 late string and vector members; each explicit instance left out. Late helpers
// for the opening or the clearing of the database give the right blocks too, but exchange the slots of the temporaries.
// Searches without gain for the registers and the comparisons: placement new in _S_create(), copying by two ends, a named text,
// both orders of the stores in _S_create() (21 combinations; the other order in setLengthAndSharable() is worse); used on 11
// inline members and 19 more late members, none better. The other notes below belong to the earlier form.
// Round 27 (w16). The code has the same 28 words without the fitted helper.
//   Registers at +0x500, solved in round 28. Cause, from the allocator's dump: in the first node loop it hands out registers by
//     cost over conflicts. The
//     record has 250 over 13, the text 240 over 14, so the record gets r3 first; retail has the text first. The zero and the maximum
//     are spilled constants, and their reload registers probably follow from that. By calculation the text comes first if the block with
//     CustomAlloc() has a weight below 40 (it is 43) while the loop body keeps 72, or if the body has 60 to 66.
//     Without effect on these weights or the code: the layers of the library (static terminal and maximum, assign by reference,
//     distance(), _S_construct_aux(), placement new, both allocators compared in _M_grab()); seven forms of the two node loops each
//     with nested tests or continue; seven late members. Forms with another weight have other blocks: __builtin_expect or a nested
//     test for the empty range, a named bool in the first loop, both tests of the second loop in one condition.
//   The two comparisons. In the dumps strlen()'s result is 124, the old capacity 297 and the position 336. The inlining does not
//     reuse released names: up to 160 more of them move all three by the same number. The count of released names, which the note of
//     round 25 asks for, is therefore not the cause. Expanded late, strlen()'s name is 260 and still the lowest, because it is made
//     first. Retail needs a name for the length that is made after both others. Without effect: operator=, assign() and length() as
//     in the library and late, and the position without const, as an int or without a name (the last is worse).
// Notes up to round 13 describe a text of 2,728 bytes that was exact to +0x190.
// Searches in round 8, none closer than 161 differing words: 32 sets of explicit instances with and without
// -fno-early-inlining; __attribute__((used)) on 27 members, one at a time; 26 combinations of five of these; 40 forms of
// the conditions and of the temporary mesh; string functions with all the layers of libstdc++ (the same code as this
// file); 43 single compiler flags; 18 sets of types for the indices.
// Round 9, one search of 48 forms (the infos loop, the test of count, named conditions, order of the nodeCount test):
// the test "count != 0" with the empty case in the else branch lowers the differing instructions from 139 to 126 and is
// kept; the size stays 2,728. Reading infos[i] again gives 2,732 bytes, infos.size() as the limit 2,740. The order of the
// nodeCount test and a name for isLoaded() changed nothing.
// Round 12, one search of 32 forms: the two node loops and the scene loop as inline helpers, the body inside
// "if (database.isLoaded())", and "j < nodeCount". The size is always 2,728 and no operand order changes.
// Round 13, six attempts on +0x0fc to +0x4b8:
//   1. 45 sets of one or two more explicit instances that retail shares (vector<MeshInfo>::size(), _M_dispose(), the
//      destructor, _S_create(), _S_construct(), both operator=, the copy constructor, _M_mutate()): none is better.
//   2. 16 units with ~AllInOneInfo(), AllInOneInfo::Construct() and AllInOneDefinition::Deinit() in the same file, with and
//      without -fno-early-inlining: the code of this function does not change.
//   3. and 4. 25 sets of instances with the original <string> and <vector> headers: the two tests of the page size stay
//      apart there too, so the string functions here are not the cause.
//   5. 32 combinations of int and unsigned indices: an int index needs one more multiplication in the node loops.
//   6. 25 forms of isLoaded() and getVisualSceneCount(): the implicit conversion of the pointer to bool in isLoaded()
//      lets the value range pass thread the first test, and the scene loop then compares as in retail. Kept.
// Seen in the dumps: the node loops compare in retail's order (nodeCount, j) until the copy propagation after the partial
// redundancy pass, which swaps them because the merged nodeCount has the newest SSA number. In retail that number must be
// lower than that of j.
// Round 14, five attempts:
//   1. and 2. 49 and 27 forms of the two node loops. A signed nodeCount, compared with an unsigned index, gives retail's
//      order in both loops. Kept.
//   3. 29 forms of the string functions: the old capacity read once at the start of _M_mutate() lets GCC join the two
//      tests of the page size, which gives retail's size. Kept.
//   4. 38 sets of explicit instances and "used" members, and 5. 21 forms of the assignment: none changes the two
//      comparisons that are left.
// Round 16, three searches, none better than 168 / 128:
//   1. 36 forms of the length on its way to assign(): by reference, as a local, through a pointer, through Traits::length(),
//      as the end of a range, with other types. The two comparisons keep their order.
//   2. 49 combinations of "used" members or an instance of operator=(const char *) with forms of the level test.
//   3. 45 forms of the end of _S_create() and _S_construct(), for the registers at +0x500: the code does not change at all.
// Round 19, three searches:
//   1. 40 forms: the name of a level set by a member of MeshInfo in three ways or with a signed level, each with eight forms
//      of the rest (nested test, helpers for the two halves, early return, local factory, named database). None is better.
//   2. 48 forms: twelve of isLoaded() and four of the test of count. isLoaded() with two returns or as an int puts the
//      light factory in retail's place, because the function runs on with a lower estimated frequency. Kept,
//      although 231 words differ now (182 before), because more of the cold blocks have moved.
//   3. 48 forms: four of the test in resize() on top of that. The code does not change for the better.
//   The estimated frequencies of the blocks that are left are 0 to 3, so rounding decides their order.
// Round 25, two searches, none better:
//   1. 31 combinations of five forms that free more SSA names before the inlining: an iterator in vector::operator[], names
//      and meshes read again, a named length. strlen()'s result moves from version 128 to 152 at most, and the old capacity
//      moves with it (302 to 329). operator=(const char *) is expanded before assign(), so its name is always the lower one;
//      about 170 more free names would be needed to turn the two comparisons round.
//   2. 24 constant loops, as a test only, in the constructor of MeshInfo and before the level is set, to change the scale of
//      all frequencies: up to eight passes in the constructor change nothing, all others give a wrong size.
// What helped: the explicit copy of the string constructor, which keeps GCC from expanding it early, and the test for
// an equal allocator in _S_construct(). Without effect: other forms of the string functions, int or unsigned indices,
// three forms of vector::resize(), copies of vector members, -fno-early-inlining, -fno-tree-pre, -fno-ivopts.
// AllInOneDefinition::Init, which loads a file with character scenes, collects its meshes and makes the shared scenes.
// It is apart from AllInOneDefinition.cpp because it needs the layouts of the scene and string classes. Partial layouts;
// most member names are inferred.

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
void *memcpy(void *destination, const void *source, unsigned int size);
void *memmove(void *destination, const void *source, unsigned int size);
unsigned int strlen(const char *text);
char *strstr(const char *text, const char *pattern);
}

const char *stristr(const char *text, const char *pattern);

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void CustomFree(void *memory, int type);
// The compiler library's atomic helpers; retail keeps them unnamed.
int exchangeAndAdd(volatile int *value, int amount);
void atomicAdd(volatile int *value, int amount);

inline void *operator new(unsigned int, void *place) throw() { return place; }

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

class IUserData {
public:
    virtual ~IUserData() {}
    virtual void grab() = 0;
    virtual void drop() = 0;
};

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px)
            px->grab();
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            px->grab();
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            px->grab();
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
    template <class U>
    intrusive_ptr &operator=(const intrusive_ptr<U> &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    T *get() const { return px; }
    // As in Boost: the block order and frequencies of retail need this form of the test.
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    void swap(intrusive_ptr &other)
    {
        T *old = px;
        px = other.px;
        other.px = old;
    }

private:
    T *px;
};

}

template <typename T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
};

template <typename T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

namespace __gnu_cxx {

template <class Iterator, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Iterator &current) : current(current) {}

private:
    Iterator current;
};

}

namespace std {

// The storage has a destructor of its own, as in libstdc++.
template <typename T, typename Alloc>
class _Vector_base {
public:
    _Vector_base() : first(0), last(0), endOfStorage(0) {}
    ~_Vector_base()
    {
        if (first)
            CustomFree(first, 0);
    }

protected:
    T *first;
    T *last;
    T *endOfStorage;
};

inline void _Destroy(const char **, const char **) {}

template <class T>
inline void _Destroy(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    ~vector() { _Destroy(this->first, this->last); }
    unsigned int size() const { return this->last - this->first; }
    T &operator[](unsigned int index) { return this->first[index]; }
    const T &operator[](unsigned int index) const { return this->first[index]; }
    T &back() { return *(this->last - 1); }
    void push_back(const T &value);
    void resize(unsigned int count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(this->first + count);
        else
            _M_fill_insert(iterator(this->last), count - size(), value);
    }

private:
    void _M_erase_at_end(T *position)
    {
        _Destroy(position, this->last);
        this->last = position;
    }
    void _M_fill_insert(iterator position, unsigned int count, const T &value);
};

void throwLengthError(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits;

// The parts of the reference-counted libstdc++ string that this file uses.
template <class T>
inline bool isNullPointer(T *pointer)
{
    return pointer == 0;
}

template <class T, class Traits, class Allocator>
class basic_string {
public:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static const unsigned int MAX_SIZE = ((static_cast<unsigned int>(-1) - 3 * sizeof(unsigned int)) / sizeof(T) - 1) / 4;
        static unsigned int _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        static _Rep *_S_create(unsigned int capacity, unsigned int oldCapacity, const Allocator &);
        T *text() { return reinterpret_cast<T *>(this + 1); }
        bool isShared() const { return references > 0; }
        bool isLeaked() const { return references < 0; }
        void setSharable() { references = 0; }
        void setLengthAndSharable(unsigned int size)
        {
            setSharable();
            length = size;
            text()[size] = T();
        }
        T *_M_clone(const Allocator &allocator, unsigned int extra);
        T *_M_refcopy()
        {
            if (__builtin_expect(this != &empty(), false))
                atomicAdd(&references, 1);
            return text();
        }
        T *_M_grab(const Allocator &allocator, const Allocator &)
        {
            return !isLeaked() ? _M_refcopy() : _M_clone(allocator, 0);
        }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator())
        : data(_S_construct(text, text ? text + strlen(text) : text + static_cast<unsigned int>(-1), allocator))
    {
    }
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const T *text) { return assign(text, strlen(text)); }
    basic_string &assign(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator;
            T *text = other.rep()->_M_grab(allocator, other.get_allocator());
            rep()->_M_dispose(allocator);
            data = text;
        }
        return *this;
    }
    basic_string &assign(const T *source, unsigned int count)
    {
        checkLength(size(), count, "basic_string::assign");
        if (disjunct(source) || rep()->isShared())
            return replaceSafe(0, size(), source, count);
        const unsigned int position = source - data;
        if (position >= count)
            copy(data, source, count);
        else if (position)
            move(data, source, count);
        rep()->setLengthAndSharable(count);
        return *this;
    }
    Allocator get_allocator() const { return Allocator(); }
    unsigned int size() const { return rep()->length; }
    unsigned int capacity() const { return rep()->capacity; }
    const T *c_str() const { return data; }

public:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }
    void checkLength(unsigned int removed, unsigned int added, const char *message) const
    {
        if (_Rep::MAX_SIZE - (size() - removed) < added)
            throwLengthError(message);
    }
    // Name inferred. Expanded late (extern template below): the early return makes the report of a null text as rare as in retail.
    bool disjunct(const T *source) const { return source < data || data + size() < source; }
    static void copy(T *destination, const T *source, unsigned int count)
    {
        if (count == 1)
            *destination = *source;
        else
            memcpy(destination, source, count);
    }
    static void move(T *destination, const T *source, unsigned int count)
    {
        if (count == 1)
            *destination = *source;
        else
            memmove(destination, source, count);
    }
    static T *_S_construct(const T *first, const T *last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return _Rep::empty().text();
        if (isNullPointer(first) && first != last)
            __throw_logic_error("basic_string::_S_construct NULL not valid");
        // Fitted test, never true here. It lowers the estimated frequency of what follows, which gives retail's registers.
        if (first == last)
            return _Rep::empty().text();
        const unsigned int count = last - first;
        _Rep *created = _Rep::_S_create(count, 0, allocator);
        copy(created->text(), first, count);
        created->setLengthAndSharable(count);
        return created->text();
    }
    basic_string &replaceSafe(unsigned int position, unsigned int removed, const T *source, unsigned int count)
    {
        _M_mutate(position, removed, count);
        if (count)
            copy(data + position, source, count);
        return *this;
    }
    void _M_mutate(unsigned int position, unsigned int oldLength, unsigned int newLength)
    {
        const unsigned int oldSize = size();
        const unsigned int oldCapacity = capacity();
        const unsigned int newSize = oldSize + newLength - oldLength;
        const unsigned int tail = oldSize - position - oldLength;
        if (newSize > oldCapacity || rep()->isShared()) {
            const Allocator allocator = get_allocator();
            _Rep *other = _Rep::_S_create(newSize, oldCapacity, allocator);
            if (position)
                copy(other->text(), data, position);
            if (tail)
                copy(other->text() + position + newLength, data + position + oldLength, tail);
            rep()->_M_dispose(allocator);
            data = other->text();
        } else if (tail && oldLength != newLength) {
            move(data + position + newLength, data + position + oldLength, tail);
        }
        rep()->setLengthAndSharable(newSize);
    }

    T *data;
};

template <class T, class Traits, class Allocator>
inline typename basic_string<T, Traits, Allocator>::_Rep *
basic_string<T, Traits, Allocator>::_Rep::_S_create(unsigned int capacity, unsigned int oldCapacity, const Allocator &)
{
    if (capacity > MAX_SIZE)
        throwLengthError("basic_string::_S_create");
    const unsigned int pageSize = 4096;
    const unsigned int mallocHeaderSize = 4 * sizeof(void *);
    if (capacity > oldCapacity && capacity < 2 * oldCapacity)
        capacity = 2 * oldCapacity;
    unsigned int size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
    const unsigned int adjustedSize = size + mallocHeaderSize;
    if (adjustedSize > pageSize && capacity > oldCapacity) {
        const unsigned int extra = pageSize - adjustedSize % pageSize;
        capacity += extra / sizeof(T);
        if (capacity > MAX_SIZE)
            capacity = MAX_SIZE;
        size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
    }
    _Rep *rep = static_cast<_Rep *>(CustomAlloc(size));
    rep->capacity = capacity;
    rep->setSharable();
    return rep;
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {

namespace video {
class IVideoDriver;
}

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void setVisible(bool visible);
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void remove();

    boost::intrusive_ptr<ISceneNode> getSceneNodeFromName(const char *name);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    void setUserData(IUserData *data)
    {
        if (data)
            data->grab();
        IUserData *old = userData;
        userData = data;
        if (old)
            old->drop();
    }

private:
    unsigned char unknown_04[248];
    IUserData *userData;
};
}

namespace collada {

class ISceneNodeAnimator;

struct SNode {
    const char *id;
    const char *name;
    unsigned char unknown_08[72];
};

struct SVisualScene {
    int unknown_00[2];
    int nodeCount;
    SNode *nodes;
};

struct SCollada {
    unsigned char unknown_00[164];
    unsigned int visualSceneCount;
};

struct SHeader {
    unsigned char unknown_00[32];
    SCollada *collada;
};

class CResFile : public IReferenceCounted {
public:
    int unknown_08[2];
    SHeader *header;
};

class CRootSceneNode : public scene::ISceneNode {
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CColladaDatabase {
public:
    CColladaDatabase() : factory(&DefaultFactory), unknown_08(0), unknown_0c(0), unknown_10(0) {}
    CColladaDatabase(const char *file, CColladaFactory *factory);
    CColladaDatabase(const CColladaDatabase &other)
        : file(other.file), factory(other.factory), unknown_08(0), unknown_0c(0), unknown_10(0)
    {
    }
    ~CColladaDatabase();

    CColladaDatabase &operator=(const CColladaDatabase &other)
    {
        CColladaDatabase(other).swap(*this);
        return *this;
    }
    void swap(CColladaDatabase &other)
    {
        file.swap(other.file);
        CColladaFactory *oldFactory = factory;
        factory = other.factory;
        other.factory = oldFactory;
    }
    bool isLoaded() const { return file; }

    unsigned int getVisualSceneCount() const { return file->header->collada->visualSceneCount; }
    const SVisualScene *getVisualScene(int index) const;
    boost::intrusive_ptr<CRootSceneNode> constructScene(video::IVideoDriver *driver, unsigned int flags) const;

    static CColladaFactory DefaultFactory;

private:
    boost::intrusive_ptr<CResFile> file;
    CColladaFactory *factory;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
};

}
}

typedef boost::intrusive_ptr<glitch::scene::ISceneNode> SceneNodePointer;

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool unknown_1 = false);
    virtual ~CLightFactory();

    // used stands for the other callers of getInstance() in the retail unit, Character.cpp. GCC then expands it late, and the
    // cold blocks get the order of retail.
    static __attribute__((used)) CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory;
        return &sLightFactory;
    }

private:
    bool unknown_04;
};

namespace glf {

enum MutexType { MUTEX_0, MUTEX_1 };

class Mutex {
public:
    Mutex(MutexType type);

private:
    unsigned char unknown_00[48];
};

}

class SceneAnimationSet {
public:
    SceneAnimationSet();
    ~SceneAnimationSet();
    void setAnimDataBaseId(int id);

private:
    int unknown_00[17];
};

class AnimatorTree {
public:
    AnimatorTree();
    ~AnimatorTree();
    void createTree(glitch::scene::ISceneNode *node, SceneAnimationSet *animations);
    glitch::collada::ISceneNodeAnimator *getTrackBlender() const;

private:
    int unknown_00[4];
};

// A character mesh in its six levels of detail.
struct LodMesh {
    struct Level {
        SceneNodePointer node;
        glitch::scene::ISceneNode *mesh;
    };

    Level levels[6];
};

class CharacterAnimator {
public:
    class AnimationInfo : public glitch::IUserData {
    public:
        AnimationInfo() : unknown_04(0), unknown_0c(0), animations(0), animators(0), type(-1) {}
        virtual void grab();
        virtual void drop();

    private:
        int unknown_04;
        int unknown_08;
        int unknown_0c;
        int unknown_10[3];
        SceneAnimationSet *animations;
        AnimatorTree *animators;
        int type;
    };
};

// The names of the scene nodes for the six levels of detail of a mesh.
struct MeshInfo {
    MeshInfo() {}
    MeshInfo(const GameString &base) { names[0] = base; }

    GameString names[6];
};

class AllInOneDefinition;

// In retail the class probably derives from glitch::IUserData.
class AllInOneInfo {
public:
    AllInOneInfo()
    {
        inUse = false;
        shadowNode = 0;
    }
    virtual ~AllInOneInfo();
    virtual void grab();
    virtual void drop();
    void Construct(AllInOneDefinition &definition);

private:
    bool inUse;
    glitch::scene::ISceneNode *shadowNode;
    SceneNodePointer node;
    SceneAnimationSet animations;
    AnimatorTree animators;
    std::vector<LodMesh, GameAllocator<LodMesh> > meshes;
    CharacterAnimator::AnimationInfo animationInfo;
};

class AllInOneDefinition {
public:
    void Init();

private:
    const char *file;
    int type;
    unsigned int count;
    int unknown_0c;
    glf::Mutex *mutex;
    glitch::collada::CColladaDatabase database;
    std::vector<MeshInfo, GameAllocator<MeshInfo> > meshes;
    std::vector<AllInOneInfo *, GameAllocator<AllInOneInfo *> > infos;
};

#define CHARACTER_FILE "../../project_vs2008/../sources_spec/Game/Gangstar/Character.cpp"


void AllInOneDefinition::Init()
{
    if (!mutex)
        mutex = new (CHARACTER_FILE, 498, 1) glf::Mutex(glf::MUTEX_1);
    database = glitch::collada::CColladaDatabase(file, CLightFactory::getInstance());
    if (!database.isLoaded())
        return;
    for (unsigned int i = 0; i < database.getVisualSceneCount(); ++i) {
        const glitch::collada::SVisualScene *scene = database.getVisualScene(i);
        for (unsigned int j = 0; j < scene->nodeCount; ++j) {
            const char *name = scene->nodes[j].name;
            if (strstr(name, "char_") && !strstr(name, "_lod")) {
                const GameString base(name);
                MeshInfo mesh;
                mesh.names[0] = base;
                meshes.push_back(mesh);
            }
        }
        const char lodSuffix[] = "_lod";
        for (unsigned int j = 0; j < scene->nodeCount; ++j) {
            const char *name = scene->nodes[j].name;
            if (!strstr(name, "char_"))
                continue;
            const char *suffix = strstr(name, lodSuffix);
            if (!suffix)
                continue;
            for (unsigned int k = 0; k < meshes.size(); ++k) {
                MeshInfo &mesh = meshes[k];
                if (stristr(name, mesh.names[0].c_str())) {
                    const unsigned int level = suffix[4] - '0';
                    if (level < 6)
                        mesh.names[level] = name;
                }
            }
        }
    }
    if (count != 0) {
        infos.resize(count);
        for (int i = 0; i < count; ++i) {
            AllInOneInfo *info = new (CHARACTER_FILE, 558, 1) AllInOneInfo;
            infos[i] = info;
            info->Construct(*this);
        }
    } else {
        database = glitch::collada::CColladaDatabase();
    }
}

template void GameString::copy(char *, const char *, unsigned int);
template GameString::basic_string(const char *, const GameAllocator<char> &);
template GameString &GameString::assign(const char *, unsigned int);
template char *GameString::_Rep::_M_grab(const GameAllocator<char> &, const GameAllocator<char> &);
