// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp src/game/persistence/FileSystemBase.cpp. Rio holds the
// file through a boost::intrusive_ptr and opens it with the device file system.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {

class IReferenceCounted;

void intrusive_ptr_add_ref(const IReferenceCounted *object);
void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            glitch::intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            glitch::intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166,
                      __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr copy(other);
        T *previous = px;
        px = copy.px;
        copy.px = previous;
        return *this;
    }

    void reset()
    {
        T *previous = px;
        px = 0;
        if (previous)
            glitch::intrusive_ptr_release(previous);
    }

    T *px;
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    friend void intrusive_ptr_add_ref(const IReferenceCounted *object);

private:
    mutable int referenceCount;
};

int atomicAdd(int *value, int amount); // unnamed in retail

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    atomicAdd(&object->referenceCount, 1);
}

namespace io {

class IReadFile : public IReferenceCounted {
public:
    virtual void slot_08();
    virtual int read(void *destination, unsigned int size);
    virtual void slot_10();
    virtual void slot_14();
    virtual bool seek(long position, bool relative);
    virtual void slot_1c();
    virtual long getSize() const;
    virtual long getPos() const;
};

class IFileSystem {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual boost::intrusive_ptr<IReadFile> createAndOpenFile(const char *path);
};

}

}

struct Device {
    unsigned char unknown_00[44];
    glitch::io::IFileSystem *fileSystem;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17abc];
    Device *device;
};

class IFileStream {
public:
    virtual ~IFileStream() {}
    virtual long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual long long read(unsigned char *destination, unsigned long long size) = 0;
    virtual long long write(const unsigned char *source, unsigned long long size) = 0;
    virtual bool seek(unsigned long long position) = 0;
    virtual long long tell() const = 0;
};

class IFileStreamGlf : public IFileStream {
public:
    // Inline, so the deleting destructor repeats the body.
    __attribute__((used)) virtual ~IFileStreamGlf() { file.reset(); }
    bool Open(const char *path);
    virtual long long size() const;
    virtual bool canRead() const;
    virtual bool canWrite() const;
    virtual long long read(unsigned char *destination, unsigned long long size);
    virtual long long write(const unsigned char *source, unsigned long long size);
    virtual bool seek(unsigned long long position);
    virtual long long tell() const;

private:
    boost::intrusive_ptr<glitch::io::IReadFile> file;
};

bool IFileStreamGlf::Open(const char *path)
{
    file = Application::s_application->device->fileSystem->createAndOpenFile(path);
    return file.px != 0;
}

long long IFileStreamGlf::size() const
{
    return file->getSize();
}

bool IFileStreamGlf::canRead() const
{
    return true;
}

bool IFileStreamGlf::canWrite() const
{
    return false;
}

long long IFileStreamGlf::read(unsigned char *destination, unsigned long long size)
{
    return file->read(destination, size);
}

long long IFileStreamGlf::write(const unsigned char *, unsigned long long)
{
    return 0;
}

bool IFileStreamGlf::seek(unsigned long long position)
{
    return file->seek(position, false);
}

long long IFileStreamGlf::tell() const
{
    return file->getPos();
}
