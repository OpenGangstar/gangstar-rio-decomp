// FLAGS: -O3 -fno-strict-aliasing
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

class ReadBufferStream {
public:
    virtual unsigned int read(void *destination, unsigned int size);

private:
    unsigned char unknown_04[8];
    int position;       // +0x0c
    const char *cursor; // +0x10
};

unsigned int ReadBufferStream::read(void *destination, unsigned int size)
{
    memcpy(destination, cursor, size);
    cursor += size;
    position += size;
    return size;
}
