// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// SaveGame::DoDeviceIdVerification, apart from SaveGame.cpp because of the instance of the string constructor.
// Only the members that are used here are declared.
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// Declared extern as in the library: GCC expands the constructor late and emits no copy, which fixes the stack slots of
// the three empty allocators.
extern template GameString::basic_string(const GameString &);

class DataStream;

class Persistence {
public:
    virtual ~Persistence();

    struct Block {
        virtual ~Block();
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int id;
        int payloadSize;
    };

    struct BlockString : public Block {
        BlockString();
        virtual ~BlockString();
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        GameString value;
    };
};

class SaveGame : public Persistence {
public:
    void CheckDeviceId(GameString deviceId);
    void DoDeviceIdVerification();
    bool GetDeviceId(BlockString &deviceId);
};

void SaveGame::DoDeviceIdVerification()
{
    BlockString deviceId;
    if (!GetDeviceId(deviceId))
        return;
    CheckDeviceId(deviceId.value);
}
