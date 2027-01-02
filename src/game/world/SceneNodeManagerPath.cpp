// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-dominator-opts
// -fno-tree-dominator-opts is fitted and stands for something in retail's source that is not known: without it 6 of the
// 80 words of SceneNodeManager::getPoolID() differ.
// The path lookup of SceneNodeManager. It is apart from SceneNodeManager.cpp because retail calls
// intrusive_ptr_release here instead of inlining it, and places the two string releases as GCC does without the
// dominator optimizations.
// Library templates are declared with the parts used here; the other class views are partial.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void GlitchFree(void *memory);

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

private:
    mutable int referenceCount;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *object = 0) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace __gnu_cxx {
int exchangeAndAdd(int *counter, int value); // __exchange_and_add; not named in retail
}

namespace std {
template <class T> struct char_traits;

// The reference-counted string, as far as it is used here.
template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (__gnu_cxx::exchangeAndAdd(&references, -1) <= 0)
                    Allocator::deallocate(this);
            }
        }
    };

    basic_string(const T *source, const Allocator &allocator = Allocator());
    ~basic_string() { _M_rep()->_M_dispose(Allocator()); }
    const T *c_str() const { return text; }

private:
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(text)[-1]; }

    T *text;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    static void deallocate(void *memory) { GlitchFree(memory); }
};
}
}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> >
    FilePath;

// Retail also has this function on its own, for the callers that do not inline it.
template void FilePath::_Rep::_M_dispose(const glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> &);

namespace glitch {
namespace io {
class IFileSystem : public IReferenceCounted {
public:
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual FilePath getAbsolutePath(const FilePath &path) const = 0;
};
}
}

struct Device {
    unsigned char unknown_00[44];
    glitch::io::IFileSystem *fileSystem;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;

    unsigned char unknown_00[96956];
    Device *device;
};

class SceneNodeManager {
public:
    unsigned int crc(const char *name) const;
    int getPoolID(const char *path) const;
    int getPoolID(int key) const;
};

int SceneNodeManager::getPoolID(const char *path) const
{
    boost::intrusive_ptr<glitch::io::IFileSystem> fileSystem = Application::GetInstance()->device->fileSystem;
    int key = crc(fileSystem->getAbsolutePath(path).c_str());
    return getPoolID(key);
}
