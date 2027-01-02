// FLAGS: -O3 -fno-strict-aliasing
class IFileStream;

class FileSystemBase {
public:
    FileSystemBase();
    virtual ~FileSystemBase();
    virtual const char *getRootPath() const = 0;
    virtual const char *getResourcesPath() const = 0;
    virtual const char *getSaveFilesPath() const = 0;
    virtual void closeFile(IFileStream *&stream) = 0;
    virtual IFileStream *openFile(const char *path) = 0;
    virtual IFileStream *openResource(const char *path) = 0;
    virtual IFileStream *openSavefile(const char *path) = 0;
    virtual bool isFileNewerThan(const char *first, const char *second) const = 0;
    void _trace(const char *message) const;

    static FileSystemBase *s_fileSystemBase;
};

FileSystemBase::FileSystemBase()
{
    s_fileSystemBase = this;
}

FileSystemBase::~FileSystemBase()
{
    s_fileSystemBase = 0;
}

void FileSystemBase::_trace(const char *) const
{
}
