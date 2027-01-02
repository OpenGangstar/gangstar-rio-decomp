// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted from gangstar-mv-decomp src/game/meta/FactionsManager.cpp. Rio has seven factions, and its
// debug function prints the relation table.
//
// Reputation is kept per faction pair, scaled by 100. init() reads the symmetric faction relation
// table (the diagonal is 100) and marks every faction active.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

inline void* operator new(unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace glf {
class Console {
public:
    static void Println(const char* format, ...);
};
}

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void* destination, int size) = 0;
    virtual int Write(const void* source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream& source, int size);
    virtual int Peek(void* destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream& source, int size);

private:
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char* filename, int mode);
    virtual ~ResStream();

private:
    bool unknown1053;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream& stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void* destination, int size);
    virtual int Write(const void* source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    int Peek4();

private:
    Stream* stream;
    bool swapBytes;
};

class FactionsManager {
public:
    enum {
        FACTION_COUNT = 7
    };

    FactionsManager();
    ~FactionsManager();

    void raiseReputation(int faction, int other);
    void lowerReputation(int faction, int other);
    bool isFriendly(int faction, int other);
    bool isNeutral(int faction, int other);
    bool isHostile(int faction, int other);
    int getReputationLevel(int faction, int other);
    void setReputationLevel(int faction, int other, int level);
    const char* getFactionName(int faction) const;
    void debug() const;
    static FactionsManager* getInstance();
    void init();

    static FactionsManager* s_factionsManager;
    static int s_factions[FACTION_COUNT][FACTION_COUNT];
    static bool s_factionStatus[FACTION_COUNT];
    static const char* s_factionNames[FACTION_COUNT];
};

FactionsManager* FactionsManager::getInstance()
{
    if (!s_factionsManager) {
        s_factionsManager = new ("../../sources/Game/Gangstar/FactionsManager.h", 54, 1) FactionsManager;
        s_factionsManager->init();
    }
    return s_factionsManager;
}

FactionsManager::FactionsManager() {}

FactionsManager::~FactionsManager() {}

void FactionsManager::raiseReputation(int faction, int other)
{
    if (faction == other)
        return;
    int reputation = s_factions[faction][other] + 100;
    s_factions[faction][other] = reputation;
    if (reputation > 100) {
        reputation = 100;
        s_factions[faction][other] = reputation;
    }
    s_factions[other][faction] = reputation;
}

void FactionsManager::lowerReputation(int faction, int other)
{
    if (faction == other)
        return;
    int reputation = s_factions[faction][other] - 100;
    s_factions[faction][other] = reputation;
    if (reputation < -100) {
        reputation = -100;
        s_factions[faction][other] = reputation;
    }
    s_factions[other][faction] = reputation;
}

bool FactionsManager::isFriendly(int faction, int other)
{
    return s_factions[faction][other] > 0;
}

bool FactionsManager::isNeutral(int faction, int other)
{
    return s_factions[faction][other] == 0;
}

bool FactionsManager::isHostile(int faction, int other)
{
    return s_factions[faction][other] < 0;
}

int FactionsManager::getReputationLevel(int faction, int other)
{
    return s_factions[faction][other] / 100;
}

void FactionsManager::setReputationLevel(int faction, int other, int level)
{
    s_factions[faction][other] = level * 100;
}

const char* FactionsManager::getFactionName(int faction) const
{
    return s_factionNames[faction];
}

// Prints the relations as a table.
void FactionsManager::debug() const
{
    glf::Console::Println("\n%9s", " ");
    for (int i = 0; i < FACTION_COUNT; ++i)
        glf::Console::Println("%9s", getFactionName(i));
    glf::Console::Println("\n");
    for (int i = 0; i < FACTION_COUNT; ++i) {
        glf::Console::Println("%9s", getFactionName(i));
        for (int j = 0; j < FACTION_COUNT; ++j) {
            if (i == j)
                glf::Console::Println("%9s", "-");
            else
                glf::Console::Println("%9i", s_factions[i][j]);
        }
        glf::Console::Println("\n");
    }
    glf::Console::Println("\n");
}

void FactionsManager::init()
{
    ResStream resource("./Factions.array", 1);
    DataStream data(resource, DataStream::LittleEndian);
    data.ReadInt();
    for (int i = 0; i < FACTION_COUNT; ++i) {
        for (int j = 0; j < FACTION_COUNT; ++j) {
            int value = data.ReadInt();
            if (i == j) {
                s_factions[i][i] = 100;
            } else {
                s_factions[i][j] = value * 100;
                s_factions[j][i] = value * 100;
            }
        }
    }
    data.Close();
    resource.Close();
    for (int i = 0; i < FACTION_COUNT; ++i)
        s_factionStatus[i] = true;
}

FactionsManager* FactionsManager::s_factionsManager;
int FactionsManager::s_factions[FACTION_COUNT][FACTION_COUNT];
bool FactionsManager::s_factionStatus[FACTION_COUNT];

const char* FactionsManager::s_factionNames[FACTION_COUNT] = {
    "Player", "Civilian", "Police", "Assassinos", "Disciples", "Syndicate", "Zombies"
};
