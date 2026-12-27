// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/persistence/ResStream.cpp) and adapted to Rio.
// The integer constructor ignores its argument. The named constructor loads the
// whole file through FileStream::Load and hands the bytes to the buffer; the
// destructor closes the buffer and frees them.
class FileStream {
public:
    static void *Load(const char *name, int *size);
};

class Stream {
public:
    Stream();
    virtual ~Stream();
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

protected:
    bool isOpen; // +4
};

class BufferStream : public Stream {
public:
    BufferStream();
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream &source, int size);
    void Open(int flags, int length, void *buffer);

protected:
    char localBuffer[1024]; // +5
    int mode;               // +0x408
    char *data;             // +0x40c
    int size;               // +0x410
    int capacity;           // +0x414
    int position;           // +0x418
    bool ownsBuffer;        // +0x41c
};

class ResStream : public BufferStream {
public:
    ResStream(int resource);
    ResStream();
    ResStream(const char *name, int flags);
    virtual ~ResStream();

private:
    bool loadedResource; // +0x41d
};

ResStream::ResStream(int)
{
}

ResStream::ResStream()
{
}

ResStream::ResStream(const char *name, int flags)
{
    int size;
    void *buffer = FileStream::Load(name, &size);
    isOpen = buffer != 0;
    if (isOpen) {
        Open(flags, size, buffer);
        loadedResource = true;
    }
}

ResStream::~ResStream()
{
    BufferStream::Close();
    delete[] data;
}
