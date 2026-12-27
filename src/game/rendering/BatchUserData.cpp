struct BatchBuffer {
    BatchBuffer() : m_begin(0), m_end(0), m_capacity(0) {}
    ~BatchBuffer()
    {
        if (m_begin)
            operator delete(m_begin);
    }

    void *m_begin;
    void *m_end;
    void *m_capacity;
};

class BatchUserData {
public:
    BatchUserData();
    virtual ~BatchUserData();
    virtual void grab();
    virtual void drop();

private:
    int unknown_04;
    BatchBuffer unknown_08;
    BatchBuffer unknown_14[10];
};

BatchUserData::BatchUserData()
{
}

BatchUserData::~BatchUserData()
{
}

void BatchUserData::grab()
{
}

void BatchUserData::drop()
{
}
