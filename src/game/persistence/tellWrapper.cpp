// The opaque handle is a file object whose tenth virtual method reports the
// current offset. The other methods are not identified here.
class SeekableFile {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual long tell();
};

long tellWrapper(void *handle)
{
    SeekableFile *file = static_cast<SeekableFile *>(handle);
    return file->tell();
}
