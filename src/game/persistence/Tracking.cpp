// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
void operator delete(void *memory);

class Stream {
public:
    virtual ~Stream() {}
    virtual void unknownSlot08();
};

class FileStream {
public:
    FileStream(const char *name, int mode);
    ~FileStream();
    bool IsValid() const;
    int Size();
    void Close();
    static bool Delete(const char *name, int mode);

    int unknown_00;
    bool valid;
    char unknown_05[1399];
};

class DataStream : public Stream {
public:
    enum endian { ENDIAN_0 };

    DataStream(Stream &stream, endian order);

private:
    int unknown_04[3];
};

class Persistence {
public:
    struct Block {
        Block() {}
        Block(int value) : id(value) {}
        virtual ~Block() {}
        virtual void unknownSlot08();

        int id;
        int size;
    };

    struct BlockInt : Block {
        BlockInt() {}
        BlockInt(int id, int number) : Block(id), value(number) {}
        virtual void unknownSlot08();

        int value;
    };

    struct BlockDouble : Block {
        virtual void unknownSlot08();

        double value;
    };

    struct BlockString : Block {
        BlockString();
        virtual ~BlockString();
        virtual void unknownSlot08();

        char *value;
    };

    Persistence();
    virtual ~Persistence();

    void SetDataStream(DataStream *stream);
    bool WriteBlock(const Block &block);
    bool PeekBlock(Block &block);
    bool ReadBlock(Block &block);

private:
    int unknown_04;
};

class Clock { // the name is inferred
public:
    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual unsigned int getTime();
};

struct Device { // the name is inferred
    unsigned char unknown_00[28];
    Clock *clock;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }
    static bool isGameLoaded();

    static Application *s_application;

    unsigned char unknown_00000[96956];
    Device *device;
};

extern int g_trakingCash;
extern int g_trakingRespectLevel;
extern int g_sessionCounter;
extern double g_sessionStartTime;
extern double g_lastSessionTime;
extern double g_lastSessionDuration;

#define TRACKING_FILE "trackparams.sav"

// Stores the values that the session tracking compares between two runs.
class Tracking : public Persistence {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) static Tracking *getInstance()
    {
        static Tracking instance;
        return &instance;
    }
    Tracking();
    virtual ~Tracking();

    bool sampleAndSave();
    bool loadAndApply();
    bool exist();
    void deleteFile();

private:
    enum BlockId {
        BLOCK_VERSION = 0, // the name is inferred
        BLOCK_CASH = 1,
        BLOCK_RESPECT_LEVEL = 2,
        BLOCK_SESSION_TIME = 3,
        BLOCK_SESSION_DURATION = 4,
        BLOCK_SESSION_COUNTER = 5,
        BLOCK_END = 2989
    };
};

Tracking::Tracking()
{
}

Tracking::~Tracking()
{
}

bool Tracking::sampleAndSave()
{
    if (!Application::isGameLoaded())
        return false;
    FileStream file(TRACKING_FILE, 178);
    if (!file.IsValid())
        return false;
    DataStream stream(reinterpret_cast<Stream &>(file), DataStream::ENDIAN_0);
    SetDataStream(&stream);
    BlockInt number;
    number.id = BLOCK_VERSION;
    number.value = -1;
    WriteBlock(number);
    number.id = BLOCK_CASH;
    number.value = g_trakingCash;
    WriteBlock(number);
    number.id = BLOCK_RESPECT_LEVEL;
    number.value = g_trakingRespectLevel;
    WriteBlock(number);
    number.id = BLOCK_SESSION_COUNTER;
    number.value = g_sessionCounter;
    WriteBlock(number);
    BlockDouble time;
    time.id = BLOCK_SESSION_TIME;
    time.value = Application::GetInstance()->device->clock->getTime();
    WriteBlock(time);
    time.id = BLOCK_SESSION_DURATION;
    time.value = Application::GetInstance()->device->clock->getTime() - g_sessionStartTime;
    WriteBlock(time);
    number.id = BLOCK_END;
    WriteBlock(number);
    SetDataStream(0);
    file.Close();
    return true;
}

bool Tracking::exist()
{
    FileStream file(TRACKING_FILE, 129);
    return file.valid;
}

void Tracking::deleteFile()
{
    FileStream::Delete(TRACKING_FILE, 128);
}
