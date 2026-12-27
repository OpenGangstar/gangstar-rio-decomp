// FLAGS: -O3 -fsigned-char -fstack-protector
void operator delete(void *) throw();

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

    char Read();
    void Write(char value);

protected:
    bool isOpen; // +0x04
};

Stream::Stream()
    : isOpen(false)
{
}

void Stream::Close()
{
    isOpen = false;
}

char Stream::Read()
{
    char value;
    Read(&value, 1);
    return value;
}

void Stream::Write(char value)
{
    Write(&value, 1);
}

void Stream::Write(Stream &source, int size)
{
    char buffer[1024];
    while (size != 0) {
        int count = size > 1024 ? 1024 : size;
        source.Read(buffer, count);
        Write(buffer, count);
        size -= count;
    }
}

int Stream::Peek(void *destination, int size)
{
    int position = Tell();
    int count = Read(destination, size);
    Seek(position, 0);
    return count;
}
