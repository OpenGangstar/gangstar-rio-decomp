namespace vox {
enum VoxFileSeekOrigin { SeekBegin = 0, SeekCurrent = 1, SeekEnd = 2 };
}

// Partial interface; only seek and getSize are used here.
class IReadFile {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual int seek(long offset, bool relative);
    virtual void unknown_1c();
    virtual long getSize();
};

int seekWrapper(void *handle, int offset, vox::VoxFileSeekOrigin origin)
{
    IReadFile *file = static_cast<IReadFile *>(handle);
    switch (origin) {
    case vox::SeekBegin:
        return file->seek(offset, false);
    case vox::SeekCurrent:
        return file->seek(offset, true);
    case vox::SeekEnd:
        return file->seek(file->getSize(), false);
    default:
        return file->seek(offset, false);
    }
}
