// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reads a file of the engine's file system through the stream class of glf.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void operator delete(void *) throw();

namespace glitch {
class IReferenceCounted;
void intrusive_ptr_release(const IReferenceCounted *object);

// Unnamed in the retail symbol table.
extern void atomicAdd(volatile int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

    mutable int references;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    atomicAdd(&object->references, 1);
}

namespace io {
class IReadFile : public IReferenceCounted {
public:
    virtual void unknown_08();
    virtual int read(void *destination, unsigned int size);
    virtual void unknown_10();
    virtual void unknown_14();
    virtual bool seek(int offset, bool relative);
    virtual void unknown_1c();
    virtual int getSize() const;
    virtual int getPos() const;
};
}
}

namespace boost {
template <class T>
class intrusive_ptr {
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
    intrusive_ptr &operator=(T *object)
    {
        intrusive_ptr(object).swap(*this);
        return *this;
    }
    T *get() const { return px; }
    T *operator->() const;

private:
    void swap(intrusive_ptr &other)
    {
        T *const object = px;
        px = other.px;
        other.px = object;
    }

    T *px;
};

template <class T>
inline T *intrusive_ptr<T>::operator->() const
{
    if (!px)
        __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
    return px;
}
}

namespace glitch {
namespace io {
class IFileSystem {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual boost::intrusive_ptr<IReadFile> createAndOpenFile(const char *name);
};
}

struct IDevice {
    char unknown_00[0x2c];
    io::IFileSystem *fileSystem;
};
}

namespace glf {
namespace ios {
enum seek { beg, cur, end };
}

class Stream {
public:
    virtual ~Stream();
    virtual void Close() = 0;
    virtual int Read(void *destination, unsigned int size);
    virtual int ReadWithOffset(void *destination, unsigned int size, unsigned int offset);
    virtual int Write(const void *source, unsigned int size);
    virtual int ReadASync(void *destination, unsigned int size, unsigned int offset,
                          void (*callback)(int, Stream &, void *), void *data);
    virtual int GetOffsetAlign() const;
    virtual unsigned int GetSizeAlign() const;
    virtual int GetBufferAlign() const;
    virtual bool CanWrite() const = 0;
    virtual bool CanRead() const = 0;

protected:
    int unknown_04;
    bool isOpen; // +0x08
    char unknown_0c[0x14];
};

class IOStream : public Stream {
public:
    virtual ~IOStream() {}
    virtual unsigned int GetSize() const = 0;
    virtual bool CanSeek() const = 0;
    virtual bool Seek(int offset, ios::seek origin);
    virtual unsigned int Tell() const = 0;
    virtual int Peek(void *destination, unsigned int size);
};
}

class Application {
public:
    static Application *s_application;

    char unknown_00[0x17abc];
    glitch::IDevice *device;
};

class MyIoStream : public glf::IOStream {
public:
    virtual __attribute__((used)) ~MyIoStream() {}
    bool Open(const char *name, const char *mode);
    virtual void Close();
    virtual int Read(void *destination, unsigned int size);
    virtual bool CanWrite() const;
    virtual bool CanRead() const;
    virtual unsigned int GetSize() const;
    virtual bool CanSeek() const;
    virtual bool Seek(int offset, glf::ios::seek origin);
    virtual unsigned int Tell() const;

private:
    boost::intrusive_ptr<glitch::io::IReadFile> file; // +0x20
};

void MyIoStream::Close()
{
    file = 0;
}

bool MyIoStream::CanWrite() const
{
    return false;
}

bool MyIoStream::CanRead() const
{
    return true;
}

unsigned int MyIoStream::GetSize() const
{
    return file->getSize();
}

bool MyIoStream::CanSeek() const
{
    return true;
}

bool MyIoStream::Seek(int offset, glf::ios::seek origin)
{
    if (origin == glf::ios::cur)
        offset += Tell();
    else if (origin == glf::ios::end)
        offset += GetSize();
    file->seek(offset, false);
    return true;
}

unsigned int MyIoStream::Tell() const
{
    return file->getPos();
}

int MyIoStream::Read(void *destination, unsigned int size)
{
    return file->read(destination, size);
}

bool MyIoStream::Open(const char *name, const char *)
{
    file = Application::s_application->device->fileSystem->createAndOpenFile(name);
    isOpen = file.get() != 0;
    return true;
}
