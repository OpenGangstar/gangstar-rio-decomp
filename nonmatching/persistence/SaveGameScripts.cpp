// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=5
// The script part of SaveGame, apart from SaveGame.cpp because it needs the inline
// ScriptManager::getInstance and other views of the classes. The views are partial. Retail
// reached GCC's unit growth limit here: getInstance is in line only in the last loop.

class Stream {
public:
    virtual ~Stream() {}

protected:
    bool isOpen;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}

private:
    Stream *stream;
    bool swapBytes;
};

class FileStream : public Stream {
public:
    FileStream(const char *name, int flags);
    virtual ~FileStream();

    void Close();
    bool IsValid() const;
    int Size();

private:
    unsigned int unknown_08[8];
    char path[1024]; // position taken from Miami
    unsigned int unknown_428[85];
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class Application {
public:
    static bool isGameLoaded();
};

class Player {
public:
    enum eContext { ContextAny = -1, ContextLast = 0x7fffffff };
};

class Script {
public:
    enum eType { TYPE_0 };
    enum eState { STATE_2 = 2 };

    int getMissionID() const;
    void setState(eState state, Player::eContext context);

    unsigned int unknown_00[7];
    void *unknown_1c;
    void *unknown_20;
    int unknown_24;
};

class ScriptManager {
public:
    ScriptManager();
    virtual ~ScriptManager();
    static ScriptManager *getInstance()
    {
        static ScriptManager s_scriptManager;
        return &s_scriptManager;
    }

    Script *getScript(int index, Script::eType type) const;
    Script *getScriptFromSaveID(int id, int version) const;
    int computeScriptHash(Script *script) const;

    unsigned int unknown_004[283];
    int scriptCount; // name inferred
    unsigned int unknown_474[48];
    int missionMaskCount; // name inferred
    unsigned int unknown_538[29];
    int unknown_5ac[92];
    unsigned int unknown_71c;
};

class Mission {
public:
    int *getMissionMasks();
};

class StoryManager {
public:
    static StoryManager *getInstance();
    void setup();

    unsigned int unknown_00;
    Mission *mission;
};

class Persistence {
public:
    struct Block {
        virtual ~Block() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int id;
        int payloadSize;
    };
    struct BlockInt : public Block {
        virtual ~BlockInt() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int value;
    };
    struct BlockIntPair : public Block {
        virtual ~BlockIntPair() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int first;
        int second;
    };
    struct BlockHeader : public Block {
        virtual ~BlockHeader() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int unknown_0c;
        int unknown_10;
        long long unknown_18;
    };
    struct BlockHeader3 : public BlockHeader {
        virtual ~BlockHeader3() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        unsigned char unknown_20[16];
    };

    virtual ~Persistence();

    void SetDataStream(DataStream *stream);
    bool WriteBlock(const Block &block);
    bool PeekBlock(Block &block);
    bool ReadBlock(Block &block);

private:
    DataStream *stream;
};

// Unnamed in the retail symbol table (0x101f995); the name is inferred.
extern __attribute__((visibility("hidden"))) bool g_scriptsSaved;

class SaveGame : public Persistence {
public:
    // Block identifiers: four letters, or a negative number for the header.
    enum {
        BLOCK_HEADER = -3,
        BLOCK_MISSION_MASK = 0x4d4d534b, // MMSK
        BLOCK_SCRIPT = 0x52555343,       // RUSC
        BLOCK_MISSION_INT = 0x4d494e54,  // MINT
        BLOCK_END = 0x454e4458           // ENDX
    };
    enum { SCRIPTS_VERSION = 0x01010530 };

    bool SampleAndSaveScripts(const char *name);
    bool LoadAndApplyScripts(const char *name);
};

// SaveGame::LoadAndApplyScripts at 0x45c010: 1,072 bytes, retail 956. GCC places three blocks
// elsewhere. Retail has the header case and the normal end of the loop behind the function's
// end, GCC has them before the last message. Tried: other loop forms, order of the cases, goto.
bool SaveGame::LoadAndApplyScripts(const char *name)
{
    FileStream file(name, 129);
    if (!file.IsValid())
        return false;
    DataStream stream(file, DataStream::LittleEndian);
    SetDataStream(&stream);
    glf::Console::Println("SaveGame::LoadAndApplyScripts ");
    if (file.Size() <= 0)
        return false;

    Application::isGameLoaded();
    Block next;
    bool succeeded = true;
    bool atEnd = false;
    int version = 1;
    int missionIntCount = 0;
    while (!atEnd && succeeded && PeekBlock(next)) {
        switch (next.id) {
        case BLOCK_HEADER: {
            BlockHeader3 header;
            succeeded = ReadBlock(header);
            if (succeeded && Application::isGameLoaded())
                version = header.unknown_10;
            break;
        }
        case BLOCK_MISSION_MASK: {
            BlockIntPair mask;
            succeeded = ReadBlock(mask);
            StoryManager *const story = StoryManager::getInstance();
            if (!story->mission)
                story->setup();
            int *const masks = StoryManager::getInstance()->mission->getMissionMasks();
            if (mask.first < 8)
                masks[mask.first] = mask.second;
            break;
        }
        case BLOCK_SCRIPT: {
            BlockIntPair state;
            succeeded = ReadBlock(state);
            if (succeeded && Application::isGameLoaded()) {
                Script *const script = ScriptManager::getInstance()->getScriptFromSaveID(state.first, version);
                if (script)
                    script->setState(Script::STATE_2, static_cast<Player::eContext>(state.second));
            }
            break;
        }
        case BLOCK_MISSION_INT: {
            BlockInt value;
            succeeded = ReadBlock(value);
            if (succeeded && Application::isGameLoaded())
                ScriptManager::getInstance()->unknown_5ac[missionIntCount++] = value.value;
            break;
        }
        case BLOCK_END:
            atEnd = true;
            break;
        default:
            succeeded = false;
            break;
        }
    }
    SetDataStream(0);
    file.Close();
    if (version == -1)
        glf::Console::Println("version UNKNOWN ");
    else
        glf::Console::Println("");
    glf::Console::Println(succeeded ? "OK\n" : "FAILED\n");
    return succeeded;
}
