// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

class IWriteFile {
public:
    virtual ~IWriteFile();
    virtual void unknown_08();
    virtual int write(const void *data, unsigned int size);
};

class WriteFileStream {
public:
    virtual ~WriteFileStream();
    virtual int write(const void *data, unsigned int size);

private:
    int unknown_04;
    unsigned int m_position;
    IWriteFile *m_file;
};

int WriteFileStream::write(const void *data, unsigned int size)
{
    m_position += size;
    return m_file->write(data, size);
}
