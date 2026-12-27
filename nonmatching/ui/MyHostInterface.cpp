// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=0
// Not matching: 860 bytes against 908. The instructions agree, but retail places the three __assert2 blocks before the
// slow path of push_back and repeats the size conversions behind two of them.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" char *strstr(const char *text, const char *part);

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int, void *place) throw() { return place; }

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn)); // unnamed in retail

inline const unsigned int &max(const unsigned int &a, const unsigned int &b)
{
    return a < b ? b : a;
}
}

template<class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer, unsigned int) { CustomFree(pointer, 0); }
    void construct(T *pointer, const T &value) { ::new (static_cast<void *>(pointer)) T(value); }
    void destroy(T *pointer) { pointer->~T(); }
};

// The parts of the GCC 4.4 vector used here.
namespace std {

template<class T, class Allocator> inline void _Destroy(T *first, T *last, Allocator &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template<class T, class Allocator>
inline T *__uninitialized_copy_a(T *first, T *last, T *result, Allocator &allocator)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template<class T, class Allocator>
inline T *__uninitialized_move_a(T *first, T *last, T *result, Allocator &allocator)
{
    return __uninitialized_copy_a(first, last, result, allocator);
}

template<class T> inline T *copy_backward(T *first, T *last, T *result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}

template<class T, class Allocator> class _Vector_base {
public:
    struct _Vector_impl : public Allocator {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    Allocator &_M_get_Tp_allocator() { return _M_impl; }
    T *_M_allocate(unsigned int count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *pointer, unsigned int count)
    {
        if (pointer)
            _M_impl.deallocate(pointer, count);
    }

    _Vector_impl _M_impl;
};

template<class T, class Allocator> class vector : protected _Vector_base<T, Allocator> {
public:
    class iterator {
    public:
        explicit iterator(T *const &current) : current(current) {}
        T &operator*() const { return *current; }
        T *const &base() const { return current; }

    private:
        T *current;
    };

    iterator begin() { return iterator(this->_M_impl._M_start); }
    iterator end() { return iterator(this->_M_impl._M_finish); }
    unsigned int size() const { return this->_M_impl._M_finish - this->_M_impl._M_start; }
    unsigned int max_size() const { return 0xffffffffu / sizeof(T); }

    void push_back(const T &value)
    {
        if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
            this->_M_impl.construct(this->_M_impl._M_finish, value);
            ++this->_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    unsigned int _M_check_len(unsigned int count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const unsigned int length = size() + max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }

    void _M_insert_aux(iterator position, const T &value);
};

template<class T, class Allocator>
void vector<T, Allocator>::_M_insert_aux(iterator position, const T &value)
{
    if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
        this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
        ++this->_M_impl._M_finish;
        T copy = value;
        std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
        *position = copy;
    } else {
        const unsigned int length = _M_check_len(1u, "vector::_M_insert_aux");
        const unsigned int before = position.base() - begin().base();
        T *start = this->_M_allocate(length);
        T *finish = start;
        this->_M_impl.construct(start + before, value);
        finish = 0;
        finish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), start,
                                             this->_M_get_Tp_allocator());
        ++finish;
        finish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, finish,
                                             this->_M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = start;
        this->_M_impl._M_finish = finish;
        this->_M_impl._M_end_of_storage = start + length;
    }
}

}

namespace glitch {

void atomicAdd(volatile int *value, int change); // unnamed in retail

// The count sits in a base class, as the address arithmetic of retail shows.
class ReferenceCounter {
public:
    void grab() const { atomicAdd(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    object->grab();
}

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    // Retail calls these two out of line here.
    ~intrusive_ptr();
    intrusive_ptr &operator=(const intrusive_ptr &other);

    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    T &operator*() const;
    T *operator->() const;

private:
    T *px;
};

template<class T> inline T &intrusive_ptr<T>::operator*() const
{
    if (!px)
        __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 160, __PRETTY_FUNCTION__, "px != 0");
    return *px;
}

template<class T> inline T *intrusive_ptr<T>::operator->() const
{
    if (!px)
        __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
    return px;
}

}

namespace glitch {

namespace video {

class ITexture : public IReferenceCounted {
public:
    unsigned char unknown_08[16];
    int width; // both names inferred
    int height;
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *name, const char *path);
};

}

}

typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePtr;

extern template boost::intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(const intrusive_ptr &);

glitch::video::CTextureManager *GetTextureManager();

struct PhonePerf {
    unsigned char unknown_00[112];
    float hudScale; // name inferred
};

extern PhonePerf *gPhonePerf;

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[116];
    std::vector<TexturePtr, GameAllocator<TexturePtr> > textures; // name inferred
};

namespace gameswf {

struct TextureInfos {
    unsigned char unknown_00[8];
    int width; // both names inferred
    int height;
};

}

class MyHostInterface {
public:
    TexturePtr getTexture(const char *name, gameswf::TextureInfos &infos);
};

// Loads a texture for the menus and keeps it alive in the menu manager. Textures of the head-up display report a size
// that depends on the device.
TexturePtr MyHostInterface::getTexture(const char *name, gameswf::TextureInfos &infos)
{
    TexturePtr texture;
    texture = GetTextureManager()->getTexture(name, 0);
    float scale = 1.0f;
    if (strstr(name, "huds"))
        scale = gPhonePerf->hudScale;
    infos.width = static_cast<int>(texture->width * scale);
    infos.height = static_cast<int>(texture->height * scale);
    if (texture)
        MenuMgr::getInstance()->textures.push_back(texture);
    return &*texture;
}
