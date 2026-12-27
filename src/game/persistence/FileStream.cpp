// FLAGS: -fno-strict-aliasing -fstack-protector
// Adapted from gangstar-mv-decomp and gangstar-wch-decomp,
// src/game/persistence/FileStream.cpp. In Rio the read file is a counted
// pointer opened through the device's file system.
extern "C" {
int remove(const char *path);
char *strstr(const char *text, const char *part);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *name, int line, int flags);
void CustomFree(void *memory, int flags);

namespace glf {
namespace ios {
enum seek { beg, cur, end };
enum openflag {
    in = 0x01,
    out = 0x02,
    app = 0x04,
    ate = 0x08,
    update = 0x10,
    pathSave = 0x400,
    pathDefault = 0x800,
    openflagBits = 0x7fffffff
};
}

class Stream {
public:
    bool IsOpened() const;
};

// Partial storage.
class FileStream : public Stream {
public:
    FileStream();
    ~FileStream();
    bool Open(const char *name, ios::openflag flags);
    void Close();
    int Read(void *destination, unsigned int size);
    int Write(const void *source, unsigned int size);
    bool Seek(int offset, ios::seek origin);
    int Tell() const;
    int GetSize() const;
    void CopyPath(char *path, unsigned int size) const;

private:
    unsigned int unknown_00[9];
    char path[1024]; // position taken from Miami
    unsigned int unknown_424[83];
};
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

private:
    mutable int referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    object->grab();
}
}

namespace boost {
template <class T> class intrusive_ptr {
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
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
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

namespace glitch {
namespace io {
// Partial interface.
class IReadFile : public IReferenceCounted {
public:
    virtual int read(void *destination, unsigned int size) = 0;
    virtual void unknown_10() = 0;
    virtual void unknown_14() = 0;
    virtual bool seek(long offset, bool relative) = 0;
    virtual void unknown_1c() = 0;
    virtual long getSize() const = 0;
    virtual long getPos() const = 0;
};

class IFileSystem : public IReferenceCounted {
public:
    virtual boost::intrusive_ptr<IReadFile> createAndOpenFile(const char *name) = 0;
};
}
}

struct Device {
    unsigned char unknown_00[44];
    glitch::io::IFileSystem *fileSystem;
};

Device *GetDevice();

class Application {
public:
    unsigned char unknown_00[96956];
    Device *device;

    static Application *s_application;
};

class Stream {
public:
    Stream();
    virtual ~Stream() {}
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

class FileStream : public Stream {
public:
    FileStream();
    FileStream(const char *name, int flags);
    virtual ~FileStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;

    bool Open(const char *name, int flags);
    bool IsValid() const;
    bool Create(const char *name);
    int Size();

    static bool Exist(const char *name);
    static bool Delete(const char *name, int flags);
    static void *Load(const char *name, int *size);
    static void Unload(void *memory);

private:
    glf::FileStream file;
    boost::intrusive_ptr<glitch::io::IReadFile> alternateFile;
};

bool FileStream::Exist(const char *name)
{
    FileStream file;
    if (!file.Open(name, 1))
        return false;
    file.Close();
    return true;
}

FileStream::FileStream()
{
}

FileStream::FileStream(const char *name, int flags)
{
    Open(name, flags);
}

FileStream::~FileStream()
{
    Close();
}

static inline bool hasFlag(int flags, int mask)
{
    return (flags & mask) == mask;
}

// Save data opens through glf in the writable directory; every other file opens
// through the device's file system.
bool FileStream::Open(const char *name, int flags)
{
    unsigned int mode = flags & 1;
    if (hasFlag(flags, 2)) mode |= glf::ios::out;
    if (hasFlag(flags, 8)) mode |= glf::ios::app;
    if (hasFlag(flags, 16)) mode |= glf::ios::ate;
    if (hasFlag(flags, 32)) mode |= glf::ios::update | glf::ios::out;
    if (hasFlag(flags, 128)) mode |= glf::ios::pathSave;
    else mode |= glf::ios::pathDefault;

    if (strstr(name, ".sav") || strstr(name, ".preferences")) {
        file.Open(name, static_cast<glf::ios::openflag>(mode));
        isOpen = file.IsOpened();
        alternateFile = 0;
    } else {
        alternateFile = Application::s_application->device->fileSystem->createAndOpenFile(name);
        isOpen = alternateFile.get() != 0;
    }
    return isOpen;
}

void FileStream::Close()
{
    if (isOpen) {
        if (alternateFile.get())
            alternateFile = 0;
    }
    file.Close();
    isOpen = false;
}

int FileStream::Read(void *destination, int size)
{
    if (alternateFile.get())
        return alternateFile->read(destination, size);
    return file.Read(destination, size);
}

int FileStream::Write(const void *source, int size)
{
    if (alternateFile.get())
        return 0;
    return file.Write(source, size);
}

void FileStream::Seek(int offset, int origin)
{
    glf::ios::seek mode;
    if (origin == 0) mode = glf::ios::beg;
    else if (origin == 1) mode = glf::ios::cur;
    else if (origin == 2) mode = glf::ios::end;
    else mode = glf::ios::beg;
    if (alternateFile.get())
        alternateFile->seek(offset, false);
    else
        file.Seek(offset, mode);
}

int FileStream::Tell() const
{
    if (alternateFile.get())
        return alternateFile->getPos();
    return file.Tell();
}

bool FileStream::IsValid() const
{
    if (alternateFile.get())
        return true;
    return file.IsOpened();
}

// Retail repeats the removal for as long as it succeeds.
bool FileStream::Delete(const char *name, int flags)
{
    FileStream stream(name, flags);
    char path[512];
    if (strstr(name, ".sav") || strstr(name, ".preferences"))
        stream.file.CopyPath(path, sizeof(path));
    while (remove(path) == 0) {
    }
    return true;
}

bool FileStream::Create(const char *name)
{
    if (!Open(name, 32))
        return false;
    Close();
    return true;
}

int FileStream::Size()
{
    if (alternateFile.get())
        return alternateFile->getSize();
    return file.GetSize();
}

void *FileStream::Load(const char *name, int *size)
{
    boost::intrusive_ptr<glitch::io::IReadFile> file = GetDevice()->fileSystem->createAndOpenFile(name);
    if (!file.get())
        return 0;
    int length = file->getSize();
    void *memory = CustomAlloc(length, name, 0, 0);
    file->read(memory, length);
    if (size)
        *size = length;
    return memory;
}

void FileStream::Unload(void *memory)
{
    CustomFree(memory, 0);
}
