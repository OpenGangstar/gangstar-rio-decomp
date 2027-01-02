#ifndef GAME_SCRIPTING_SCRIPTMANAGER_H
#define GAME_SCRIPTING_SCRIPTMANAGER_H

// Reuses gangstar-mv-decomp src/game/scripting/ScriptManager.cpp where the logic is shared.
// Partial view of ScriptManager: offsets come from the retail loads and stores,
// member names are inferred from their use.

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

inline void *operator new[](unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

template<class T> inline void SafeDelete(T *&pointer)
{
    delete pointer;
    pointer = 0;
}

template<class T> inline void SafeDeleteArray(T *&pointer)
{
    if (pointer)
        delete[] pointer;
    pointer = 0;
}

#define SCRIPT_MANAGER_FILE "../../project_vs2008/../sources_spec/Game/Scripts/ScriptManager.cpp"

extern "C" int strcmp(const char *left, const char *right);
extern "C" unsigned int strlen(const char *text);
extern "C" void *memset(void *destination, int value, unsigned int size);
extern "C" int memcmp(const void *first, const void *second, unsigned int size);
extern "C" unsigned long adler32(unsigned long adler, const unsigned char *data, unsigned int size);

void CustomFree(void *memory, int type);
void *CustomAlloc(unsigned int size);
void GlitchFree(void *memory);

template<class T> class GameAllocator {
public:
    static void *allocate(unsigned int size) { return CustomAlloc(size); }
    static void deallocate(void *memory) { CustomFree(memory, 0); }
};
void *operator new(unsigned int size);
void operator delete(void *memory) throw();
inline void *operator new(unsigned int, void *place) throw() { return place; }

int exchangeAndAdd(int *value, int change); // unnamed in retail
void addReferences(int *value, int change);  // unnamed in retail

namespace __gnu_cxx {

template<class Pointer, class Container> class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template<class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &first, const __normal_iterator<Pointer, Container> &second)
{
    return first.base() != second.base();
}

template<class Pointer, class Container>
inline bool operator==(const __normal_iterator<Pointer, Container> &first, const __normal_iterator<Pointer, Container> &second)
{
    return first.base() == second.base();
}

}

namespace std {

template<class T> inline void destroyRange(T *first, T *last)
{
    for (; first != last; ++first)
        first->~T();
}

template<class T, class Allocator> class _Vector_base {
public:
    _Vector_base() : start(0), finish(0), endOfStorage(0) {}
    ~_Vector_base()
    {
        deallocate(start);
    }

protected:
    void deallocate(T *storage)
    {
        if (storage)
            Allocator::deallocate(storage);
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

template<class T, class Allocator> class vector : public _Vector_base<T, Allocator> {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() {}
    ~vector() { destroyRange(this->start, this->finish); }
    void push_back(const T &value);
    bool empty() const { return this->start == this->finish; }
    void clear() { eraseAtEnd(this->start); }
    void resize(unsigned int count, T value = T())
    {
        if (count < size())
            eraseAtEnd(this->start + count);
        else
            insert(end(), count - size(), value);
    }
    void eraseAtEnd(T *position)
    {
        destroyRange(position, this->finish);
        this->finish = position;
    }
    iterator begin() { return iterator(this->start); }
    iterator end() { return iterator(this->finish); }
    unsigned int size() const { return this->finish - this->start; }
    T &operator[](unsigned int index) { return this->start[index]; }
    void insert(iterator position, unsigned int count, const T &value) { _M_fill_insert(position, count, value); }
    void _M_fill_insert(iterator position, unsigned int count, const T &value);
    const T &operator[](unsigned int index) const { return this->start[index]; }
};

template<class T> struct char_traits;

#ifdef SCRIPT_MANAGER_LATE_HELPERS
// For playCinematic: the comparison of the library calls memcmp() through this specialization.
template<> struct char_traits<char> {
    static int compare(const char *first, const char *second, unsigned int count)
    {
        return __builtin_memcmp(first, second, count);
    }
};
#endif

void __throw_length_error(const char *function) __attribute__((noreturn)); // unnamed in retail

template<class T> inline const T &min(const T &first, const T &second)
{
    return second < first ? second : first;
}

// The parts of the reference-counted libstdc++ string that this file uses.
template<class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static const unsigned int maximumLength = 0x3ffffffc;

        static _Rep &empty()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        C *data() { return reinterpret_cast<C *>(this + 1); }
        bool isLeaked() const { return references < 0; }
        bool isShared() const { return references > 0; }
        void setLeaked() { references = -1; }
        void setLengthAndSharable(unsigned int count)
        {
            references = 0;
            length = count;
            data()[count] = C();
        }
        C *_M_clone(const Allocator &allocator, unsigned int extra);
        C *_M_refcopy()
        {
            if (__builtin_expect(this != &empty(), false))
                addReferences(&references, 1);
            return data();
        }
        C *_M_grab(const Allocator &allocator) { return !isLeaked() ? _M_refcopy() : _M_clone(allocator, 0); }
        void _M_dispose()
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string() : text(_Rep::empty().data()) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(); }
    basic_string &operator=(const C *text);
    basic_string &operator=(const basic_string &other)
    {
        if (rep() != other.rep()) {
            const Allocator allocator = Allocator();
            C *grabbed = other.rep()->_M_grab(allocator);
            rep()->_M_dispose();
            text = grabbed;
        }
        return *this;
    }
    unsigned int size() const { return rep()->length; }
    const C *c_str() const { return text; }
    C *begin()
    {
        leak();
        return text;
    }
    void reserve(unsigned int count);
    basic_string &append(const C *text);
    static const unsigned int npos = static_cast<unsigned int>(-1);
    unsigned int find(const C *searched, unsigned int position, unsigned int count) const
    {
        const unsigned int length = size();
        const C *data = text;
        if (count == 0)
            return position <= length ? position : npos;
        if (count <= length) {
            for (; position <= length - count; ++position) {
#ifdef SCRIPT_MANAGER_LATE_HELPERS
                if (data[position] == searched[0]) {
                    if (Traits::compare(data + position + 1, searched + 1, count - 1) == 0)
                        return position;
                }
#else
                if (data[position] == searched[0] && memcmp(data + position + 1, searched + 1, count - 1) == 0)
                    return position;
#endif
            }
        }
        return npos;
    }
    unsigned int find(const C *searched, unsigned int position = 0) const
    {
        return find(searched, position, strlen(searched));
    }
    basic_string &append(unsigned int count, C value)
    {
        if (count) {
            checkLength(0, count, "basic_string::append");
            const unsigned int length = count + size();
            if (length > rep()->capacity || rep()->isShared())
                reserve(length);
            assign(text + size(), count, value);
            rep()->setLengthAndSharable(length);
        }
        return *this;
    }
    void resize(unsigned int count, C value)
    {
        const unsigned int length = size();
        checkLength(length, count, "basic_string::resize");
        if (length < count)
            append(count - length, value);
        else if (count < length)
            _M_mutate(count, length - count, 0);
    }
    void resize(unsigned int count) { resize(count, C()); }
    int compare(const C *other) const
    {
        const unsigned int length = size();
        const unsigned int otherLength = strlen(other);
        int result = memcmp(text, other, min(length, otherLength));
        if (!result)
            result = length - otherLength;
        return result;
    }

private:
    void _M_mutate(unsigned int position, unsigned int removed, unsigned int inserted);
    void checkLength(unsigned int removed, unsigned int inserted, const char *function) const
    {
        if (_Rep::maximumLength - (size() - removed) < inserted)
            __throw_length_error(function);
    }
    static void assign(C *destination, unsigned int count, C value)
    {
        if (count == 1)
            *destination = value;
        else
            memset(destination, value, count);
    }
    void leak()
    {
        if (!rep()->isLeaked())
            leakHard();
    }
    void leakHard()
    {
        if (rep() == &_Rep::empty())
            return;
        if (rep()->isShared())
            _M_mutate(0, 0, 0);
        rep()->setLeaked();
    }
    _Rep *rep() const { return reinterpret_cast<_Rep *>(text) - 1; }

    C *text;
};

struct _List_node_base {
    void hook(_List_node_base *position); // unnamed in retail
    void unhook();                        // unnamed in retail

    _List_node_base *next;
    _List_node_base *previous;
};

template<class T> class allocator {
public:
    static void *allocate(unsigned int size) { return ::operator new(size); }
    static void deallocate(void *memory) { ::operator delete(memory); }
};

template<class T> struct _List_node : public _List_node_base {
    T value;
};

template<class T> class _List_iterator {
public:
    explicit _List_iterator(_List_node_base *node) : node(node) {}
    T &operator*() const { return static_cast<_List_node<T> *>(node)->value; }
    _List_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const _List_iterator &other) const { return node != other.node; }

    _List_node_base *node;
};

template<class T, class Allocator> class _List_base {
public:
    _List_base() { reset(); }
    ~_List_base() { release(); }

protected:
    typedef _List_node<T> Node;

    void reset()
    {
        end_.next = &end_;
        end_.previous = &end_;
    }
    void release()
    {
        Node *node = static_cast<Node *>(end_.next);
        while (static_cast<Node *>(&end_) != node) {
            Node *released = node;
            node = static_cast<Node *>(node->next);
            Allocator::deallocate(released);
        }
    }

    _List_node_base end_;
};

template<class T, class Allocator = allocator<T> > class list : public _List_base<T, Allocator> {
    typedef _List_node<T> Node;

public:
    typedef _List_iterator<T> iterator;

    iterator begin() { return iterator(this->end_.next); }
    iterator end() { return iterator(&this->end_); }
    void clear()
    {
        this->release();
        this->reset();
    }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(Allocator::allocate(sizeof(Node)));
        ::new (static_cast<void *>(&node->value)) T(value);
        node->hook(&this->end_);
    }
    bool empty() const { return this->end_.next == &this->end_; }
    T &front() { return *begin(); }
    void pop_front() { eraseNode(begin()); }
    iterator erase(iterator position)
    {
        iterator next(position.node->next);
        eraseNode(position);
        return next;
    }
    void remove(const T &value)
    {
        iterator first = begin();
        iterator last = end();
        iterator extra = last;
        while (first != last) {
            iterator next = first;
            ++next;
            if (*first == value) {
                // An element that holds the value itself is erased last.
                if (&value != &*first)
                    eraseNode(first);
                else
                    extra = first;
            }
            first = next;
        }
        if (extra != last)
            eraseNode(extra);
    }

private:
    void eraseNode(iterator position)
    {
        position.node->unhook();
        Allocator::deallocate(static_cast<Node *>(position.node));
    }
};

}

namespace std {

template<class Iterator, class T> inline Iterator find(Iterator first, Iterator last, const T &value)
{
    while (first != last && !(*first == value))
        ++first;
    return first;
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace boost {

template<class T> class intrusive_ptr {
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

    void reset() { intrusive_ptr().swap(*this); }

    T *get() const { return px; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }
    void swap(intrusive_ptr &other)
    {
        T *pointer = px;
        px = other.px;
        other.px = pointer;
    }

private:
    T *px;
};

}

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

}

class IStreamBase {
public:
    virtual ~IStreamBase() {}
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char *destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char *source, unsigned long long size) = 0;
    virtual void seek(unsigned long long position) = 0;  // +28
    virtual unsigned long long tell() const = 0;         // +32
};

class FileSystemBase {
public:
    static FileSystemBase *s_fileSystemBase;

    virtual ~FileSystemBase();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void close(IStreamBase *&stream);
    virtual void slot_18();
#ifdef SCRIPT_MANAGER_OPEN_RETURNS_INT
    virtual int open(const char *filename); // Fitted type, only for ScriptManagerLoadScriptFile.cpp; see there.
#else
    virtual IStreamBase *open(const char *filename);
#endif
};

template<class T> inline void FromLittleEndian(T &value)
{
    int one = 1;
    if (*reinterpret_cast<char *>(&one) == 0) {
        char *low = reinterpret_cast<char *>(&value);
        char *high = low + sizeof(T) - 1;
        while (low < high) {
            *low ^= *high;
            *high ^= *low;
            *low ^= *high;
            ++low;
            --high;
        }
    }
}

template<class T> inline void readValue(IStreamBase *stream, T &value)
{
    stream->read(reinterpret_cast<unsigned char *>(&value), sizeof(T));
    FromLittleEndian(value);
}

class Stream {
public:
    virtual ~Stream() {}
    bool IsOpen() const { return isOpen; }
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream &source, int size);

private:
    char localBuffer[1024];
    int mode;
    char *data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char *filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    int Peek4();

private:
    Stream *stream;
    bool swapBytes;
};

namespace glf {

void AndroidSetClearFrames(int frames);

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
    virtual void onDelete(); // name inferred

    // Stand-in: without "always_inline" GCC calls this in cleanCinematicNode() and playCinematic(), where retail expands it.
    __attribute__((always_inline)) void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace core {

template<class T> struct vector3d {
    vector3d() : x(0), y(0), z(0) {}
    vector3d(const vector3d &other) : x(other.x), y(other.y), z(other.z) {}
    vector3d &operator=(const vector3d &other)
    {
        x = other.x;
        y = other.y;
        z = other.z;
        return *this;
    }

    T x;
    T y;
    T z;
};

template<class T> class CMatrix4;

struct quaternion {
    explicit quaternion(const CMatrix4<float> &rotation) { *this = rotation; }
    quaternion &operator=(const CMatrix4<float> &rotation);

    float x;
    float y;
    float z;
    float w;
};

template<class T> struct rect {
    rect(T left, T top, T right, T bottom) : left(left), top(top), right(right), bottom(bottom) {}

    T left;
    T top;
    T right;
    T bottom;
};

}

namespace video {

struct SColor {
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : blue(blue), green(green), red(red), alpha(alpha)
    {
    }

    unsigned int blue : 8;
    unsigned int green : 8;
    unsigned int red : 8;
    unsigned int alpha : 8;
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int> &position, const core::rect<int> *clip);
};

}

namespace collada {

class CModularSkinnedMeshSceneNode {
public:
    int getCategoryId(const char *name) const;
    int getModuleId(const char *name) const;
    void setCategoryModule(int category, int module, bool enable);
};

}

namespace memory {

enum E_MEMORY_HINT { EMH_DEFAULT }; // name of the value inferred

}

namespace core {

template<class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    static void deallocate(void *memory) { GlitchFree(memory); }
};

}

namespace scene {

class ISceneNode;
class CLightSceneNode;
class ITimelineController;
enum E_SCENE_NODE_TYPE {
    ESNT_CAMERA = 0x43656164,          // these names are inferred
    ESNT_COLLADA_CAMERA = 0x63656164,
    ESNT_LIGHT = 0x7468676c
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual ~ISceneNodeAnimator();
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
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineController() const; // name inferred
};

class ISceneNode : public virtual IReferenceCounted {
public:
    typedef boost::intrusive_ptr<ISceneNode> Pointer;
    typedef std::vector<Pointer, core::SAllocator<Pointer, memory::EMH_DEFAULT> > SceneNodeList;
    typedef std::list<boost::intrusive_ptr<ISceneNodeAnimator> > AnimatorList; // the allocator is not known

    virtual ~ISceneNode();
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
    virtual const char *getName() const; // name inferred
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual const core::CMatrix4<float> &getAbsoluteRotation() const; // name inferred
    virtual void setVisible(bool visible); // name inferred
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child); // name inferred
    virtual void slot_74();
    virtual void slot_78();
    virtual void remove(); // name inferred
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual const core::quaternion &getRotation() const;                 // name inferred
    virtual void setRotation(const core::quaternion &rotation);          // name inferred
    virtual const core::vector3d<float> &getPosition() const;            // name inferred
    virtual void setPosition(const core::vector3d<float> &position);     // name inferred
    void updateAbsolutePosition(bool recursive);
    core::vector3d<float> getAbsolutePosition() const;
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromName(const char *name);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromType(E_SCENE_NODE_TYPE type);
    void getSceneNodesFromType(E_SCENE_NODE_TYPE type, SceneNodeList &nodes);
    AnimatorList &getAnimators() const;
    bool isVisible() const { return (flags & FLAGS_VISIBLE) == FLAGS_VISIBLE; } // name inferred

    enum { FLAGS_VISIBLE = 0x18 };

    unsigned char unknown_04[212];
    ISceneNode *parent; // name inferred
    unsigned char unknown_dc[28];
    unsigned int flags;
};

class ICameraSceneNode;

class CEmptySceneNode : public ISceneNode {
public:
    explicit CEmptySceneNode(int id);

private:
    unsigned char unknown_fc[36];
};

class ITimelineController {
public:
    typedef void (*EndCallback)(ITimelineController *controller, void *userData);

    virtual ~ITimelineController();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void setCurrentTime(float time);
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual float getStartTime() const; // name inferred
    virtual float getEndTime() const;
    virtual float getDuration() const;
    virtual void slot_3c();
    virtual void slot_40();
    virtual void setLoop(bool loop); // name inferred
    virtual void slot_48();
    virtual void setSpeed(float speed); // name inferred
    void setEndCallback(EndCallback callback, void *data)
    {
        endCallback = callback;
        userData = data;
    }

    float currentTime;
    EndCallback endCallback;
    void *userData;
};

}
}

glitch::collada::CModularSkinnedMeshSceneNode *GetModularSkinMesh(glitch::scene::ISceneNode *node);
void RecursivelyCopyTransformations(glitch::scene::ISceneNode *, glitch::scene::ISceneNode *,
                                    glitch::scene::ISceneNode *, glitch::scene::ISceneNode *, bool);

class IEventReceiver;
class LevelObject;
class Vehicle;

class IScriptCommand {
public:
    virtual ~IScriptCommand();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual int getType() const;
    virtual void read(IStreamBase *stream);
};

class EventManager {
public:
    static EventManager *getInstance()
    {
        static EventManager s_eventManager;
        return &s_eventManager;
    }

    EventManager();
    ~EventManager();
    bool attach(int type, IEventReceiver *receiver);
    bool detach(int type, IEventReceiver *receiver);

private:
    unsigned char unknown_00[4]; // the full size is unknown
};

class ASprite;

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetPosition(float x, float y, float z);
    void Draw();

    unsigned char unknown_00[16];
    int animation;
    unsigned char unknown_14[20];
    ASprite *sprite;
};

class CHudManager {
public:
    static CHudManager *getInstance()
    {
        static CHudManager s_hudManager;
        return &s_hudManager;
    }

    CHudManager();
    void show();
    void hide();
    void activateScreen();
    void deactivateScreen();
    static void displayOnMinimap(LevelObject *object, bool display, bool unknown);
    ~CHudManager();
    void blink(int element);
    bool isRadioOn() const { return (radioToggle->flags & 1) == 0; }
    bool isRadioOff() const { return radioToggle->flags & 1; } // name inferred

    struct Toggle {
        unsigned char unknown_00[192];
        unsigned int flags;
    };

    unsigned char unknown_00[52];
    ASprite *sprite;
    unsigned char unknown_38[108];
    Toggle *radioToggle; // the full size is unknown
};

class RandomEncounterManager {
public:
    static RandomEncounterManager *getInstance()
    {
        static RandomEncounterManager s_randomEncounterManager;
        return &s_randomEncounterManager;
    }

    RandomEncounterManager();
    ~RandomEncounterManager();
    void Start();
    void Stop(bool unknown);
    void despawnEncounter();

private:
    unsigned char unknown_00[4]; // the full size is unknown
};

class WantedLevelManager {
public:
    static WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager;
        return sWlm;
    }

    WantedLevelManager();
    void lock(int unknown);
    void unlock();
    void storeWantedLevel();
    void restoreWantedLevel();
    void resetWantedLevel();
    void setWantedLevelMin(int minimum);

    static WantedLevelManager *sWlm;

    unsigned char unknown_00[4];
    int level;
    unsigned char unknown_08[120];
};

struct WantedLevelLock {
    int level;
    int previousLevel;
    int remaining;
    int duration;
    bool expired;
    bool keepAfterMission;
    bool active;

    bool isRaised() const { return level > previousLevel; }
};

extern WantedLevelLock wll;

class TouchScreenBase {
public:
    virtual ~TouchScreenBase();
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
    virtual bool isPressedIn(const glitch::core::rect<float> &area);
    void clear();

    static TouchScreenBase *s_touchScreenBase;
};

class CControlManager {
public:
    void exitSniping(bool transition, bool unknown);
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    int getPowerAConnected();
    static bool isGameLoaded();
    void SetDrawAll(bool drawAll);
    void GetScreenDimensions(int &width, int &height) const;

    static Application *s_application;

    struct Device {
        unsigned char unknown_00[12];
        glitch::video::C2DDriver *driver2D;
    };

    unsigned char unknown_00[96956];
    Device *device;
    unsigned char unknown_17ac0[52];
    CControlManager *controlManager;
};

class IEvent {
public:
    virtual ~IEvent();
    virtual int getType() const;
};

class EvVirtualButton : public IEvent {
public:
    enum { TYPE = 13 };

    unsigned char unknown_04[4];
    int action;
    int button;
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual void onEvent(const IEvent *event, const EventManager *manager) = 0;
};

struct LevelObjectType {
    unsigned char unknown_00[24];
    unsigned long long flags;
    bool unknown_20;
};

class LevelObject {
public:
    enum { FLAG_CHARACTER = 2 };

    virtual ~LevelObject();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual int getProperty(int property) const;
    virtual void slot_28(int, int);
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
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual int slot_68();
    virtual glitch::core::vector3d<float> getPosition() const; // name inferred
    virtual const glitch::core::quaternion &getRotation() const; // name inferred
    virtual void slot_74();
    virtual void slot_78();
    virtual void setPosition(const glitch::core::vector3d<float> &position); // name inferred
    virtual void slot_80();
    virtual void setRotation(const glitch::core::quaternion &rotation);      // name inferred
    virtual void slot_88(LevelObject *);
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void setHidden(bool hidden);
    virtual void slot_e0(bool);
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual Vehicle *getVehicle();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual void slot_164();
    virtual void slot_168();
    virtual void slot_16c();
    virtual void slot_170();
    virtual void slot_174();
    virtual void slot_178();
    virtual void slot_17c();
    virtual void slot_180();
    virtual bool isInSnipingHUD() const;

    void showHighlight(int highlight);
    int getMapIcon() const;
    bool isActor() const;
    bool isEnabled() const;
    bool isSpawned() const;

    unsigned char unknown_04[4];
    unsigned int flags;
    unsigned char unknown_0c[8];
    LevelObject *next;
    unsigned char unknown_18[24];
    GameString name;
    unsigned char unknown_34[24];
    LevelObjectType *type;
    int metatype;
    unsigned char unknown_54[1559];
    bool cinematicCombat; // only present in objects that carry FLAG_CHARACTER
};

class Vehicle : public LevelObject {
public:
    static bool s_radioOn;

    // Both members are only known from the test before a cinematic.
    unsigned char unknown_66c[356];
    int unknown_7d0;
    unsigned char unknown_7d4[8];
    int *unknown_7dc;
};

class WeaponInfos;

class Character : public LevelObject {
public:
    void goToIdle();
    void stopAllParticles(bool immediately);
    void parkVehicle(const glitch::core::vector3d<float> &position, bool unknown);
    void Dress(glitch::scene::ISceneNode *node);
    bool isInTurret() const;
};

class Player : public Character {
public:
    enum eContext { AnyContext = -1 };

    void Respawn(int text, bool unknown);
    static void switchPlayer(Player *player);

    static Player *s_player;
    static Player *s_defaultPlayer;
    static bool s_weaponTutoPopped;

    bool hasNewLvlupAnimation() const;
    void showCurrentLvlupAnimation();

    enum { FLAG_IN_CINEMATIC = 0x8000 }; // name inferred
    static const unsigned long long VEHICLE_FLAG_INSIDE = 0x100; // name inferred

    void delockTarget();
    bool isInAVehicle() const { return unknown_884 && hasVehicleFlags(VEHICLE_FLAG_INSIDE); }
    bool hasVehicleFlags(unsigned long long mask) const { return (vehicleFlags & mask) == mask; }

    unsigned char unknown_66c[148];
    WeaponInfos *weaponInfos;
    unsigned char unknown_704[384];
    void *unknown_884;
    unsigned char unknown_888[48];
    unsigned long long vehicleFlags;
    unsigned char unknown_8c0[58];
    bool unknown_8fa;
    unsigned char unknown_8fb[501];
    bool unknown_af0;
    bool unknown_af1;
    bool unknown_af2;
    unsigned char unknown_af3[153];
    Vehicle *vehicle;
    unsigned char unknown_b90[13];
    bool unknown_b9d;
    unsigned char unknown_b9e[118];
    eContext context;
};

class Script {
public:
    enum eType { STORY, AI, TIMELINE }; // names from the loading messages
    enum eState { IDLE, FROZEN, RUNNING = 2, STATE_3 = 3, SUSPENDED = 4, PAUSED = 5 };

    Script(int commandCount, eType type);
    void addCommand(IScriptCommand *command);
    void run();
    void lock();
    void suspend();
    void resume();
    ~Script();
    void setState(eState state, Player::eContext context);
    void rewind(int command, bool unknown);
    void rewindTo(int command);
    void freeze(int reason);
    bool nextCommand();
    void update(int elapsed);
    IScriptCommand *peekCommand(int offset) const;
    int getMissionID() const;

    IScriptCommand *getCurrentCommand() const // name inferred
    {
        return currentCommand >= 0 && currentCommand < commandCount ? commands[currentCommand] : 0;
    }

    unsigned char unknown_00[4];
    int commandCount;
    int currentCommand;
    unsigned char unknown_0c[8];
    IScriptCommand **commands;
    LevelObject *source;
    eState state;
    Script *parent;
    Player::eContext context;
    bool cinematic;
    bool unknown_29;
};

namespace Structs {

struct Mission {
    unsigned char unknown_00[4];
    int state;
    unsigned char unknown_08[16];
    int type;
};

}

class Mission {
public:
    Structs::Mission *mission(int index) const;
    void message(int id);
    void update(int elapsed);
    void draw();
    void idle();
    int failureCount() const;
    int getState() const;
    int getLastObjectiveText() const;
    int getMissionChapter(int mission) const;
    int getCurrentMission() const { return currentMission; }

private:
    unsigned char unknown_00[20];
    int currentMission;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    Mission *getMission() const { return mission; }
    bool isInFreeRoam() const { return flags & 1; } // name inferred
    void missionObjective(int text, bool unknown);
    bool isInMission() const;
    void startMissionSkipping();
    void clearFailConditions();
    void setInvulnerable();
    void setArrestable();
    void setFailurable(bool failurable);
    bool isFailurable();
    void setXtraMissionCurrent(Structs::Mission *mission);
    Structs::Mission *getXtraMissionCurrent();
    bool protectFailed();
    bool isDetected() const;
    void clearProtectList();
    void setMaxWavesSucceeded(int waves);
    int getBestWavesSurvived() const;
    void setBestWavesSurvived(int waves);

private:
    unsigned int flags;
    Mission *mission;
};

class AchievementManager {
public:
    class Achievement;

    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    bool hasNewCompletedAchievements();
    Achievement *popCompletedAchievement();

private:
    int unknown_00[1]; // the full size is unknown
};

class InGameTextLayout {
public:
    void showAchievementCompleted(const AchievementManager::Achievement *achievement);
    void showXtraMissionComplete(bool succeeded, const Structs::Mission *mission);
    void setXtraMissionCompleteSurvival();
    void clearAllText();
    void closeTutorial();
    void showTutorial(int title, int text, int unknown);
    void setLoadingCinematic(int text);
    void setCarName(int text);
    void setRacePosition(const char *text);
};

class MenuLayout {
public:
    virtual ~MenuLayout();
    virtual void update(int elapsed); // name inferred
    virtual void draw();
};

class CinematicLayout : public MenuLayout {
public:
    CinematicLayout();

private:
    unsigned char unknown_04[8];
};

struct MapObject {
    MapObject() {}

    LevelObject *object;
    int icon;
    int id;
    int unknown_0c;
};

class MenuMgr {
public:
#ifdef SCRIPT_MANAGER_SHARED_MENUS
    static MenuMgr *getInstance(); // retail calls the shared copy here
#else
    static MenuMgr *getInstance()
    {
        static MenuMgr mgr;
        return &mgr;
    }
#endif

    MenuMgr();
    ~MenuMgr();
    InGameTextLayout *getInGameTextLayout() const { return textLayout; }
    CinematicLayout *getCinematicLayout() const { return cinematicLayout; }

    void createCinematicLayout()
    {
        textLayout->clearAllText();
        if (!cinematicLayout)
            cinematicLayout = new ("../../sources_spec/Game/Menus/NativeMenuMgr.h", 1004, 1) CinematicLayout;
    }
    void destroyCinematicLayout() { SafeDelete(cinematicLayout); }
    bool hasMapObject(LevelObject *object)
    {
        for (MapObjectList::iterator it = mapObjects.begin(), last = mapObjects.end(); it != last; ++it) {
            if ((*it).object == object)
                return true;
        }
        return false;
    }
    void addMapObject(LevelObject *object)
    {
        if (hasMapObject(object))
            return;
        MapObject entry;
        entry.object = object;
        entry.icon = object->getMapIcon();
        entry.id = nextMapObject;
        entry.unknown_0c = 0;
        mapObjects.push_back(entry);
        ++nextMapObject;
    }
    void removeMapObject(LevelObject *object)
    {
        MapObjectList::iterator it = mapObjects.begin();
        MapObjectList::iterator last = mapObjects.end();
        while (it != last) {
            MapObjectList::iterator next = it;
            ++next;
            if ((*it).object == object)
                mapObjects.erase(it);
            it = next;
        }
    }

private:
    typedef std::list<MapObject, GameAllocator<MapObject> > MapObjectList;

    unsigned char unknown_00[4];
    InGameTextLayout *textLayout;
    CinematicLayout *cinematicLayout;
    unsigned char unknown_0c[224];
    int nextMapObject;
    unsigned char unknown_f0[12];
    MapObjectList mapObjects; // the full size of the class is unknown
};

class SoundManager {
public:
    static SoundManager *getInstance();
    void stop(const char *name, float fade);
    void playRadio(int station);
    void stopRadio();
};

class GS3DStuff {
public:
    static bool IsAllStreamingDone();
    static bool isInGame();
    static void streamingInit();
    static bool isStreaming();
    static void forceDespawn(int type);
};

class CameraManager {
public:
    enum { MODE_PLAYER, MODE_VEHICLE, MODE_HELICOPTER, MODE_CINEMATIC = 6, MODE_JETPACK = 7 }; // names inferred

    static CameraManager *getInstance();
    void enterMode(int mode, LevelObject *target, float transition, int flags);
    void updateUpVector(float angle);
    void setCinematicCameraNode(glitch::scene::ICameraSceneNode *node);
};

namespace vox {

class EmitterHandle {
public:
    ~EmitterHandle();

private:
    void *unknown_00;
    long long unknown_08;
    unsigned char unknown_10[24];
};

}

// Unnamed in retail, which keeps it next to the code of the scripts.
vox::EmitterHandle playSound(SoundManager *manager, const char *name, bool unknown);

class StateBase;

class StateMachine {
public:
    static StateMachine *getInstance();
    void _pushState(StateBase *state);
    template<class T> void pushState()
    {
        _pushState(new ("../../sources_spec/StateMachine/StateMachine.h", 95, 1) T);
    }

    static bool s_isInInGameMenu;
    static bool s_isInLoadingMenu;
    static bool s_isBeingBusted;
    static bool s_isInMainMenu;
};

struct Metatype {
    unsigned char unknown_00[16];
    int category;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    enum { CATEGORY_HELICOPTER = 7 };

    static GameObjectManager sGom;

    void enable(LevelObject *object);
    LevelObject *disable(LevelObject *object, bool unknown);
    static bool isJetpack(int metatype);
    static bool isHelicopter(LevelObject *object)
    {
        return sGom.getMetatype(object->metatype).category == CATEGORY_HELICOPTER;
    }

    LevelObject *GetFirst(int list) const;
    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
    void RemoveAllInteractions();
    void testGameObjects(int list, bool (*test)(LevelObject *), void (*action)(LevelObject *));
    const Metatype &getMetatype(int index) const { return metatypes[index]; }

private:
    unsigned char unknown_00[16];
    Metatype *metatypes;
};

struct Prop {
    Prop() {}
    Prop(const boost::intrusive_ptr<glitch::scene::ISceneNode> &node, const char *name, const char *attachment);

    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
    GameString name; // both names inferred
    GameString attachment;
};

// Types and names of the members from unknown_10 on are only known from their use when
// the cinematic ends.
struct CineMeshActor;

class CineMeshPart {
public:
    virtual ~CineMeshPart();
    virtual void slot_08();
    virtual void slot_0c(CineMeshActor *actor);
};

class CineMeshOwner {
public:
    virtual ~CineMeshOwner();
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
    virtual void slot_54(bool);
};

struct CineMeshActor {
    unsigned char unknown_00[36];
    CineMeshOwner *unknown_24;
    unsigned char unknown_28[12];
    CineMeshPart *unknown_34;
};

class CineMeshReceiver {
public:
    virtual ~CineMeshReceiver();
    virtual void slot_08(CineMeshActor *, int);
};

struct CineMeshMapping {
    boost::intrusive_ptr<glitch::scene::ISceneNode> source;
    glitch::scene::ISceneNode *unknown_04;
    glitch::scene::ISceneNode *target;
    glitch::scene::ISceneNode *parent; // name inferred
    CineMeshActor *unknown_10;
    CineMeshReceiver *unknown_14;
    bool unknown_18;
    bool isMainCharacter;
};

extern glitch::scene::ISceneNode *gCineScenePositionMarker;

class DayTime {
public:
#ifdef SCRIPT_MANAGER_LATE_HELPERS // Stand-in: "used" delays the expansion of this helper in playCinematic().
    __attribute__((used))
#endif
    static DayTime *Get()
    {
        static DayTime s_dayTime;
        return &s_dayTime;
    }

    DayTime();
    ~DayTime();
    void AddCineLight(glitch::scene::CLightSceneNode *light);
    void RemoveCineLights();
    void ClearCinematicLightZone();

private:
    unsigned char unknown_00[4]; // the full size is unknown
};

class SpawnMgr {
public:
    static SpawnMgr *Get();
    void Pause(bool pause);
};

extern std::vector<CineMeshMapping, GameAllocator<CineMeshMapping> > gCineMeshes;
extern const char *checkname;
extern glitch::core::vector3d<float> gCinePos;
extern bool g_isInLoading;
extern const char *oldScriptNames[];

class ScriptManager : public IEventReceiver {
public:
    // Only the fact that states 1 to 6 belong to a cinematic is known.
    enum State { NO_CINEMATIC, STATE_1, STATE_2, STATE_3, STATE_4, STATE_5, STATE_6 };
    enum FadeMode { FADE_NONE, FADE_IN, FADE_OUT };
    enum { NO_FADE = -999, FAILURE_DEAD = 4, FAILURE_BUSTED = 32 };
    enum { COMMAND_COUNT = 266, TYPE_COUNT = 3 };
    typedef IScriptCommand *(*CommandCreator)(Script *);

    typedef std::vector<Script *, GameAllocator<Script *> > ScriptList;

    // Stand-in: "used" keeps this copy in every file and delays its expansion, which cleanCinematic() and setup() need.
    __attribute__((used)) static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }

    ScriptManager();
    virtual ~ScriptManager();
    virtual void onEvent(const IEvent *event, const EventManager *manager);

    void haveToSkipVarWait(bool skip);
    bool haveToSkipVarWait();
    bool registerCommandCreator(int command, CommandCreator creator);
    void setup();
    void unload();
    void tearDown();
    void reinitScripts();
    void reinit();
    int loadScriptFile(const char *filename, Script::eType type);
    void loadScripts();
    void loadScriptNames();
    void loadProps();
    void unloadScripts();
    void clearProps();
    void loadDialogSounds();
    void loadChapterStartupScriptIDs();
    void loadInterruptConditions();
    const Prop *getProp(int index) const;
    int getDialogSound(int dialog) const;
    void unlockStoryScripts();
    void lockScript(Script *script);
    void message(int id);
    void unlockAlwaysUnlockedScripts();
    void taggedKilled();
    void skipCinematic();
    void skipCutscene();
    void setState(State state);
    void playCinematic(const char *filename, const char *objectName, const GameString &sound);
    bool loadCinematicScript(const char *filename);
    void updateCinematic();
    void cleanCinematic();
    void cleanCinematicNode();
    void swapNodeWithObject(boost::intrusive_ptr<glitch::scene::ISceneNode> node, LevelObject *object);
    void swapNodesWithObjects();
    void returnToVehicle(Vehicle &vehicle);
    void returnedToVehicle(Vehicle &vehicle);
    int getAvailableMissionScripts(ScriptList &list, bool includeCurrent) const;
    void pause();
    void resume();
    void resetStoryScripts(bool keepLocked, int runningScript);
    void draw();
    bool addScript(Script *script, Script::eType type);
    Script *getScript(int index, Script::eType type) const;
    Script *getScriptFromName(const char *name, Script::eType type) const;
    void skipBlockingCommands();
    void resumeBlockingCommands();
    bool areBlockingCommandsSkipped() const;
    bool isInCinematic() const;
    void showLoading();
    void hideLoading();
    void drawFade() const;
    bool checkScreenPress();
    void freezeRunningScripts(const Script *except, Player::eContext context, int reason);
    void unlockFrozenScripts();
    void rewindRunningScripts(int command);
    void rewindToCineStart();
    void reachRunningCommand(int unknown);
    int getAvailableRepeatableMissionScripts(ScriptList &list, bool unknown) const;
    int getMissionScripts(ScriptList &list) const;
    LevelObject *getFirstAvailableCheckpoint() const;
    LevelObject *getVehicleToSteal() const;
    static void hideCarName();
    void lockWantedLevel(int level, int duration, bool keepAfterMission);
    void handleMissionFail(int flags);
    bool isChapterStartup(const Script *script) const;
    static bool isLevelObjectInGame(LevelObject *object);
    static LevelObject *findObject(const GameString &name);
    static void hideLevelObjectForCinematic(LevelObject *object);
    bool dressMainCharacter(const char *category, const char *module);
    void delayedUpdateCinematic();
    void resetVariableString();
    void updateFading(int elapsed);
    // The names of the next three are inferred; retail has no symbols for them.
    bool isVehicleReturned() const;
    bool isAwayFromLockedVehicle() const;
    bool isCinematicVisible() const;
    void update(int elapsed);
    void suspendScripts();
    void resumeScripts();
    void pauseRunningScripts(const Script *except);
    void resumeRunningScripts();
    static int getFailureCause();
    static int setFailureCause(int cause);
    static void clearFailureCause();
    static int getFailureScriptID();
    static void setFailureScriptID(int id);
    IScriptCommand *getCurrentDialog() const;
    void setCurrentDialog(IScriptCommand *dialog);
    bool canSkipDialog() const;
    void setCanSkipDialog(bool canSkip);
    const Script *getSaveOnScriptEnd() const;
    void setSaveOnScriptEnd(const Script *script);
    void setLockedVehicle(Vehicle *vehicle);
    int getVehicleReturnStringID(Vehicle *vehicle) const;
    Script *getScriptFromSaveID(int id, int version) const;
    int computeScriptHash(Script *script) const;
    Script *getScriptFromHash(int hash) const;
    const int *getInterruptConditionList(int index, int &count) const;
    void enableCinematicCombat(bool enable) const;
    void WaitForStreaming(bool wait);
    static void endCinematicCallback(glitch::scene::ITimelineController *controller, void *userData);
    const char *getScriptNameFromID(int id) const;
    float getCinematicCurrentTime() const;
    float getCinematicDuration() const;
    const char *getScriptName(const Script *script) const;
    int getScriptNameNum() const;
    void setVariableString(int index, const char *text);
    void disable();
    bool isInBdaeCinematic() const;
    void fadeIn(int duration);
    void fadeOut(int duration);
    bool isFading() const;
    void printScriptsState(Script::eState state, int type, bool all);

    static LevelObject *s_me;
    static int s_failureTime;
    static int s_failure;
    static int s_failureScriptID;
    static int s_fadeDuration;
    static int s_fadeTime;
    static int s_fadeIntensity;
    static FadeMode s_fadeMode;
    static bool s_loadingDisplayed;
    static bool s_bTutoCallContact;
    static bool debugOn;
    static bool s_isInMenu;
    static bool s_useSnipingTransition;
    static Script *s_failureScript;

private:
    struct AnimationEntry { // only the constructor uses it in the matched code
        AnimationEntry() : unknown_00(0) {}

        int unknown_00;
        unsigned char unknown_04[12];
    };

    enum { ANIMATION_COUNT = 8 };

    int savedObjective;
    int unknown_08;
    State state;
    int blockingCommandSkips;
    const Script *currentScript;
    bool screenPressed;
    AnimObject *carNameAnimation;
    bool paused;
    bool cutsceneSkipped;
    bool unknown_22;
    bool cinematicUpdatePending;
    int taggedCount;
    int unknown_28;
    int unknown_2c;
    CommandCreator commandCreators[COMMAND_COUNT];
    Script **scripts[TYPE_COUNT];
    int scriptCapacities[TYPE_COUNT];
    int scriptCounts[TYPE_COUNT];
    int storyScriptCount;
    int *storyScripts;
    int alwaysUnlockedScriptCount;
    int *alwaysUnlockedScripts;
    int unknown_48c;
    int *dialogSounds;
    int dialogSoundCount;
    int *dialogSoundIDs;
    IScriptCommand *currentDialog;
    bool dialogSkippable;
    const Script *saveOnScriptEnd;
    Prop *props;
    Vehicle *lockedVehicle;
    bool vehicleReturned;
    AnimationEntry animations[ANIMATION_COUNT];
    int chapterStartupCount;
    int *chapterStartupIDs;
    bool waitForStreaming;
    boost::intrusive_ptr<glitch::scene::ISceneNode> cinematicNode;
    boost::intrusive_ptr<glitch::scene::ISceneNode> cinematicRoot; // name inferred
    glitch::scene::ITimelineController *cinematicController;
    LevelObject *cinematicObject;
    std::vector<int, GameAllocator<int> > cinematicScriptFrames; // name inferred
    std::vector<int, GameAllocator<int> > cinematicScripts;
    int cinematicScriptIndex;
    float cinematicTime;
    GameString cinematicSound;
    bool cinematicHasSound;
    bool cinematicSoundPlaying;
    bool cinematicEnded;
    bool unknown_577;
    int interruptConditionListCount;
    int **interruptConditions;
    int *interruptConditionCounts;
    std::vector<GameString, GameAllocator<GameString> > scriptNames;
    std::vector<GameString, GameAllocator<GameString> > unknown_590;
    bool skipVarWait;
    std::list<LevelObject *> hiddenObjects;
    bool unknown_5a8;
    int unknown_5ac[92];
    const char *variableString;
    int variableStringIndex;
    char formattedVariableString[256]; // name inferred
    int unknown_824;
    bool unknown_828;
};

#endif
