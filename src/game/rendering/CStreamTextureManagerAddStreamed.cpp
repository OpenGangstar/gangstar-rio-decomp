// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// AddStreamedTexture is apart from CStreamTextureManager.cpp because it needs the complete libstdc++ vector.
// Partial layouts; members named unknown_ and most other member names are inferred.
extern "C" char *strstr(const char *text, const char *pattern);

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *memory, int pool);
inline void *operator new(__SIZE_TYPE__, void *place) throw() { return place; }
inline void *operator new(__SIZE_TYPE__ size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

template <typename T>
class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
};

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
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() - b.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn)); // Unnamed in retail.

template <typename T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

template <typename T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <typename From, typename To>
To copy_backward(From first, From last, To result);

template <typename Iterator, typename Alloc>
inline void _Destroy(Iterator, Iterator, Alloc &)
{
}

template <typename From, typename To, typename T>
inline To __uninitialized_copy_a(From first, From last, To result, GameAllocator<T> &allocator)
{
    To current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <typename From, typename To, typename Alloc>
inline To __uninitialized_move_a(From first, From last, To result, Alloc &allocator)
{
    return __uninitialized_copy_a(first, last, result, allocator);
}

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
    // Retail keeps one copy of this function and calls it.
    size_type size() const;
    size_type count() const { return size_type(_M_impl._M_finish - _M_impl._M_start); } // Inferred: end() - begin().
    bool empty() const { return _M_impl._M_start == _M_impl._M_finish; }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }
    size_type max_size() const { return size_type(-1) / sizeof(T); }

    void push_back(const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, value);
            ++_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    size_type _M_check_len(size_type count, const char *caller) const
    {
        if (max_size() - size() < count)
            __throw_length_error(caller);
        const size_type length = size() + std::max(size(), count);
        // The expected value moves the second test out of line, as in retail.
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

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[0x30];
};

// Holds a mutex while it exists. Name inferred.
class ScopedLock {
public:
    ScopedLock(Mutex &mutex) : mutex(mutex) { mutex.Lock(); }
    ~ScopedLock() { mutex.Unlock(); }

private:
    Mutex &mutex;
};
}

namespace std {
template <typename C>
struct char_traits;
template <typename C, typename Traits, typename Alloc>
class basic_string;
}

namespace boost {
template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other);
    ~intrusive_ptr();

private:
    T *px;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
namespace core {
template <typename T, memory::E_MEMORY_HINT Hint>
class SAllocator;
}
namespace collada {
class CResFile;
struct SImage;
}
namespace io {
class IReadFile;
}
namespace video {
class CTextureManager;
class ITexture;

class IVideoDriver {
public:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};
}
}

typedef std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    GlitchString;
typedef boost::intrusive_ptr<glitch::video::ITexture> TexturePointer;

class CStreamTexture;
typedef std::vector<CStreamTexture *, GameAllocator<CStreamTexture *> > TextureVector;
// These delay the inlining of the two functions, as in retail.
extern template void TextureVector::push_back(CStreamTexture *const &);
extern template void TextureVector::_M_insert_aux(TextureVector::iterator, CStreamTexture *const &);

glitch::video::IVideoDriver *GetVideoDriver();

enum CompressedTextureFormat { FORMAT_0 = 0 };

class CStreamTexture {
public:
    CStreamTexture(const boost::intrusive_ptr<glitch::collada::CResFile> *resource, const GlitchString &path,
                   const boost::intrusive_ptr<glitch::io::IReadFile> *file, CompressedTextureFormat format,
                   glitch::video::CTextureManager *manager, glitch::collada::SImage *image, const char *name,
                   bool unknown);
    TexturePointer getLowResTexture();
    const char *getName() const { return name; }

private:
    unsigned char unknown_00[0x7c];
    const char *name;
    unsigned char unknown_80[0x50];
};

class CStreamTextureManager {
public:
    TexturePointer AddStreamedTexture(const GlitchString &path, glitch::collada::SImage *image, const char *name,
                                      bool unknown);

private:
    unsigned char unknown_00[0x94];
    glf::Mutex texturesMutex;
    TextureVector textures;
    CompressedTextureFormat format;
};

// Returns the texture that is already streamed under this name, or adds it.
TexturePointer CStreamTextureManager::AddStreamedTexture(const GlitchString &path, glitch::collada::SImage *image,
                                                         const char *name, bool unknown)
{
    glf::ScopedLock lock(texturesMutex);
    const unsigned int count = textures.count();
    for (int i = 0; i < count; ++i) {
        CStreamTexture *texture = textures[i];
        if (strstr(texture->getName(), name))
            return texture->getLowResTexture();
    }
    CStreamTexture *texture =
        new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CStreamTextureManager.cpp",
             228) CStreamTexture(0, path, 0, format, GetVideoDriver()->textureManager, image, name, unknown);
    textures.push_back(texture);
    return texture->getLowResTexture();
}
