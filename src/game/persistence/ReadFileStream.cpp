// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Slots before read are not observed here.
class IReadFile {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual int read(void* destination, unsigned int size);
};

class ReadFileStream {
public:
    int read(void* destination, unsigned int size);

private:
    unsigned char unknown_00[12];
    unsigned int position;
    IReadFile* file;
};

int ReadFileStream::read(void* destination, unsigned int size)
{
    position += size;
    return file->read(destination, size);
}
