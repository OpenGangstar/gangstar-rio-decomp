namespace glitch {
namespace io {
// Partial interface: only the slot used here is known.
class IReadFile {
public:
    virtual ~IReadFile();
    virtual void onDelete();
    virtual int read(void *buffer, int size) = 0;
};
}
}

// fread-style adapter: returns the number of complete elements.
int readWrapper(void *buffer, int size, int count, void *file)
{
    int bytes = ((glitch::io::IReadFile *)file)->read(buffer, size * count);
    if (count > 0)
        return bytes / size;
    return 0;
}
