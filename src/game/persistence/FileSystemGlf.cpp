// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

#define FILE_SYSTEM_SOURCE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/IO/FileSystem/FileSystemBase.cpp"

class IFileStream {
public:
    virtual ~IFileStream();
};

class IFileStreamGlf : public IFileStream {
public:
    IFileStreamGlf() : file(0) {}
    virtual ~IFileStreamGlf();
    void Open(const char *path);

private:
    void *file;
};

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
};

class FileSystemGlf : public FileSystemBase {
public:
    FileSystemGlf();
    virtual ~FileSystemGlf();
    virtual const char *getRootPath() const;
    virtual const char *getResourcesPath() const;
    virtual const char *getSaveFilesPath() const;
    virtual void closeFile(IFileStream *&stream);
    virtual IFileStream *openFile(const char *path);
    virtual IFileStream *openResource(const char *path);
    virtual IFileStream *openSavefile(const char *path);
    virtual bool isFileNewerThan(const char *first, const char *second) const;
};

FileSystemGlf::FileSystemGlf() {}

FileSystemGlf::~FileSystemGlf() {}

const char *FileSystemGlf::getRootPath() const
{
    return "";
}

const char *FileSystemGlf::getResourcesPath() const
{
    return "";
}

const char *FileSystemGlf::getSaveFilesPath() const
{
    return "";
}

IFileStream *FileSystemGlf::openFile(const char *path)
{
    IFileStreamGlf *stream = new (FILE_SYSTEM_SOURCE, 156, 1) IFileStreamGlf;
    stream->Open(path);
    return stream;
}

IFileStream *FileSystemGlf::openResource(const char *path)
{
    IFileStreamGlf *stream = new (FILE_SYSTEM_SOURCE, 163, 1) IFileStreamGlf;
    stream->Open(path);
    return stream;
}

IFileStream *FileSystemGlf::openSavefile(const char *path)
{
    IFileStreamGlf *stream = new (FILE_SYSTEM_SOURCE, 170, 1) IFileStreamGlf;
    stream->Open(path);
    return stream;
}

void FileSystemGlf::closeFile(IFileStream *&stream)
{
    delete stream;
    stream = 0;
}

bool FileSystemGlf::isFileNewerThan(const char *, const char *) const
{
    return true;
}
