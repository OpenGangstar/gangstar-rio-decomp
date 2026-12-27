// FLAGS: -fno-strict-aliasing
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

namespace io {
class IReadFile : public IReferenceCounted {
};

// Owning pointer returned by the file system.
class ReadFilePtr {
public:
    ~ReadFilePtr()
    {
        if (file)
            intrusive_ptr_release(file);
    }
    IReadFile *get() const { return file; }

private:
    IReadFile *file;
};

// Partial interface.
class IFileSystem : public IReferenceCounted {
public:
    virtual ReadFilePtr createAndOpenFile(const char *name) = 0;
};
}
}

namespace vox {
enum VoxFileAccessMode { k_nUnknown = 0 };
}

struct Device {
    unsigned char unknown_00[44];
    glitch::io::IFileSystem *fileSystem;
};

class Application {
public:
    unsigned char unknown_00[96956];
    Device *device;

    static Application *s_application;
};

// The caller owns one reference to the returned file.
void *openWrapper(const char *name, vox::VoxFileAccessMode)
{
    glitch::io::ReadFilePtr file = Application::s_application->device->fileSystem->createAndOpenFile(name);
    if (file.get())
        file.get()->grab();
    return file.get();
}
