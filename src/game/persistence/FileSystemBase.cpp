// FLAGS: -O3 -fno-strict-aliasing
class FileSystemBase {
public:
    FileSystemBase();
    virtual ~FileSystemBase();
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
