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

class Script {
public:
    enum eType { TYPE_0 };

    int getMissionID() const;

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
};

bool SaveGame::SampleAndSaveScripts(const char *name)
{
    g_scriptsSaved = true;
    if (!Application::isGameLoaded())
        return false;
    FileStream file(name, 176);
    if (!file.IsValid())
        return false;
    DataStream stream(file, DataStream::LittleEndian);
    SetDataStream(&stream);

    BlockHeader3 header;
    header.id = BLOCK_HEADER;
    header.unknown_0c = SCRIPTS_VERSION;
    header.unknown_10 = 2;
    WriteBlock(header);

    BlockIntPair mask;
    mask.id = BLOCK_MISSION_MASK;
    const int *const masks = StoryManager::getInstance()->mission->getMissionMasks();
    for (int i = 0; i < ScriptManager::getInstance()->missionMaskCount; ++i) {
        mask.first = i;
        mask.second = masks[i];
        WriteBlock(mask);
    }

    BlockIntPair state;
    state.id = BLOCK_SCRIPT;
    for (int i = 0; i < ScriptManager::getInstance()->scriptCount; ++i) {
        Script *const script = ScriptManager::getInstance()->getScript(i, Script::TYPE_0);
        if (script && !script->unknown_20 && script->unknown_1c && script->getMissionID() != -1) {
            state.first = ScriptManager::getInstance()->computeScriptHash(script);
            state.second = script->unknown_24;
            WriteBlock(state);
        }
    }

    for (int i = 0; i < 92; ++i) {
        BlockInt value;
        value.id = BLOCK_MISSION_INT;
        value.value = ScriptManager::getInstance()->unknown_5ac[i];
        WriteBlock(value);
    }

    BlockInt end;
    end.id = BLOCK_END;
    end.value = -1;
    WriteBlock(end);
    SetDataStream(0);
    file.Close();
    return true;
}
