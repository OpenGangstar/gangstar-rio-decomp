#ifndef RIO_CORE_STRUCTS_RECORDS_H
#define RIO_CORE_STRUCTS_RECORDS_H

// Records read from the game's data files, in the order that their readers prove. Most
// meanings are unknown. The readers are inline in retail.

// Files in which the nesting of the library helpers matters select the complete containers.
#ifdef GAME_LIBRARY_CONTAINERS
#include "LibraryBitVector.h"
#include "LibraryContainers.h"
#else
#include "Structs.h"
#endif

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void *buffer, int size) = 0;
    virtual int Write(const void *buffer, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual void Peek(void *buffer, int size);

    bool isOpen; // Name inferred.
};

class BufferStream : public Stream {
public:
    BufferStream(int unknown, int size, void *data);
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void *buffer, int size);
    virtual int Write(const void *buffer, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream &source, int size);
    char *GetPtr() const;

    char unknown_08[1048];
};

class ResStream : public BufferStream {
public:
    ResStream(const char *filename, int unknown);
    virtual ~ResStream();
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *buffer, int size);
    virtual int Write(const void *buffer, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    float ReadFloat();
    bool ReadBoolean();
    void ReadString(String &value);
    char *ReadAndAllocateString();
    int Peek4();

    Stream *stream;
    bool bigEndian; // Name inferred.
};

namespace Structs {

struct SVector3 {
    void Read(DataStream &stream);

    int unknown_00;
    int unknown_04;
    int unknown_08;
};

struct SColor {
    void Read(DataStream &stream);

    int unknown_00;
    int unknown_04;
    int unknown_08;
    int unknown_0c;
};

struct GameObjectBasic {
    GameObjectBasic();
    ~GameObjectBasic();
    void Read(DataStream &stream);

    int unknown_00;
    String unknown_04;
    int unknown_08;
    std::vector<int> unknown_0c;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
    bool unknown_24;
    String unknown_28;
    int unknown_2c;
    String unknown_30;
    String unknown_34;
    int unknown_38;
    int unknown_3c;
    int unknown_40;
    int unknown_44;
    int unknown_48;
    int unknown_4c;
    int unknown_50;
    int unknown_54;
    int unknown_58;
    int unknown_5c;
    int unknown_60;
};

struct Checkpoint : GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_64;
    int unknown_68;
    bool unknown_6c;
    bool unknown_6d;
    int unknown_70;
    int unknown_74;
    bool unknown_78;
};

struct SpawnPoint : GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_64;
    std::vector<int> unknown_68;
    int unknown_74;
    int unknown_78;
};

struct ParentMarker : GameObjectBasic {
    void Read(DataStream &stream);

    std::vector<String> unknown_64;
};

struct GameObject : GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_64;
    float unknown_68;
    int unknown_6c;
    int unknown_70;
    int unknown_74;
    int unknown_78;
    bool unknown_7c;
    int unknown_80;
    int unknown_84;
    bool unknown_88;
    bool unknown_89;
    float unknown_8c;
    float unknown_90;
    int unknown_94;
    int unknown_98;
    int unknown_9c;
    int unknown_a0;
    int unknown_a4;
    int unknown_a8;
    int unknown_ac;
    int unknown_b0;
    int unknown_b4;
    int unknown_b8;
    int unknown_bc;
    int unknown_c0;
};

struct Weapon : GameObjectBasic {
    void Read(DataStream &stream);

    int unknown_64;
    int unknown_68;
    int unknown_6c;
    int unknown_70;
    bool unknown_74;
    int unknown_78;
    int unknown_7c;
    int unknown_80;
    int unknown_84;
    int unknown_88;
    int unknown_8c;
    int unknown_90;
    String unknown_94;
    int unknown_98;
    int unknown_9c;
    int unknown_a0;
    int unknown_a4;
    int unknown_a8;
    int unknown_ac;
    int unknown_b0;
    int unknown_b4;
    int unknown_b8;
    String unknown_bc;
    String unknown_c0;
    String unknown_c4;
    int unknown_c8;
    int unknown_cc;
    int unknown_d0;
    int unknown_d4;
    int unknown_d8;
    String unknown_dc;
    int unknown_e0;
    String unknown_e4;
    int unknown_e8;
    int unknown_ec;
    String unknown_f0;
    int unknown_f4;
    int unknown_f8;
    int unknown_fc;
    int unknown_100;
    int unknown_104;
    int unknown_108;
};

struct NPC : GameObjectBasic {
    void Read(DataStream &stream);

    bool unknown_64;
    int unknown_68;
    bool unknown_6c;
    int unknown_70;
    std::vector<int> unknown_74;
    std::vector<int> unknown_80;
    bool unknown_8c;
    int unknown_90;
    String unknown_94;
    int unknown_98;
    int unknown_9c;
    float unknown_a0;
    int unknown_a4;
    float unknown_a8;
    int unknown_ac;
    float unknown_b0;
    float unknown_b4;
    float unknown_b8;
    float unknown_bc;
    bool unknown_c0;
    float unknown_c4;
    int unknown_c8;
    int unknown_cc;
    int unknown_d0;
    int unknown_d4;
    float unknown_d8;
    int unknown_dc;
    float unknown_e0;
    int unknown_e4;
    int unknown_e8;
    float unknown_ec;
    int unknown_f0;
    int unknown_f4;
    int unknown_f8;
};

struct Vehicle : GameObjectBasic {
    Vehicle();
    ~Vehicle();
    void Read(DataStream &stream);

    bool unknown_64;
    int unknown_68;
    int unknown_6c;
    float unknown_70;
    bool unknown_74;
    bool unknown_75;
    bool unknown_76;
    int unknown_78;
    int unknown_7c;
    int unknown_80;
    int unknown_84;
    int unknown_88;
    float unknown_8c;
    int unknown_90;
    float unknown_94;
    bool unknown_98;
    std::vector<int> unknown_9c;
    int unknown_a8;
    int unknown_ac;
    float unknown_b0;
    int unknown_b4;
    float unknown_b8;
    int unknown_bc;
    int unknown_c0;
    float unknown_c4;
    float unknown_c8;
    float unknown_cc;
    int unknown_d0;
    String unknown_d4;
    bool unknown_d8;
    int unknown_dc;
    int unknown_e0;
    bool unknown_e4;
    bool unknown_e5;
    int unknown_e8;
    int unknown_ec;
    bool unknown_f0;
    int unknown_f4;
    int unknown_f8;
    int unknown_fc;
    int unknown_100;
    String unknown_104;
    int unknown_108;
    int unknown_10c;
    int unknown_110;
    bool unknown_114;
    bool unknown_115;
    bool unknown_116;
    int unknown_118;
    int unknown_11c;
    int unknown_120;
    String unknown_124;
    int unknown_128;
    float unknown_12c;
    float unknown_130;
    float unknown_134;
    float unknown_138;
    float unknown_13c;
    float unknown_140;
    float unknown_144;
    float unknown_148;
    float unknown_14c;
    float unknown_150;
    int unknown_154;
    int unknown_158;
    float unknown_15c;
    int unknown_160;
    float unknown_164;
};

struct CharacterSoundFX {
    CharacterSoundFX();
    void Read(DataStream &stream);

    String unknown_00;
    String unknown_04;
    String unknown_08;
    String unknown_0c;
    String unknown_10;
    String unknown_14;
    String unknown_18;
    String unknown_1c;
    String unknown_20;
    String unknown_24;
    String unknown_28;
    String unknown_2c;
    String unknown_30;
    String unknown_34;
    String unknown_38;
    String unknown_3c;
    String unknown_40;
    String unknown_44;
    String unknown_48;
    String unknown_4c;
    String unknown_50;
    String unknown_54;
    String unknown_58;
    String unknown_5c;
    String unknown_60;
    String unknown_64;
    String unknown_68;
    String unknown_6c;
    String unknown_70;
    String unknown_74;
    String unknown_78;
    String unknown_7c;
    String unknown_80;
    String unknown_84;
    String unknown_88;
    String unknown_8c;
    String unknown_90;
    String unknown_94;
    String unknown_98;
    String unknown_9c;
    String unknown_a0;
    String unknown_a4;
    String unknown_a8;
    String unknown_ac;
    String unknown_b0;
    String unknown_b4;
    String unknown_b8;
    String unknown_bc;
    String unknown_c0;
    String unknown_c4;
    String unknown_c8;
    String unknown_cc;
    String unknown_d0;
    String unknown_d4;
    String unknown_d8;
    String unknown_dc;
    String unknown_e0;
    String unknown_e4;
    String unknown_e8;
    String unknown_ec;
    String unknown_f0;
    String unknown_f4;
    String unknown_f8;
    String unknown_fc;
    String unknown_100;
    String unknown_104;
    String unknown_108;
    String unknown_10c;
    String unknown_110;
    String unknown_114;
    String unknown_118;
    String unknown_11c;
    String unknown_120;
    String unknown_124;
    String unknown_128;
    String unknown_12c;
    String unknown_130;
    String unknown_134;
    String unknown_138;
    String unknown_13c;
    String unknown_140;
    String unknown_144;
    String unknown_148;
    String unknown_14c;
    String unknown_150;
    String unknown_154;
    String unknown_158;
    String unknown_15c;
    String unknown_160;
    String unknown_164;
    String unknown_168;
    String unknown_16c;
    String unknown_170;
    String unknown_174;
};

struct SpecialLevel {
    ~SpecialLevel();
    void Read(DataStream &stream);

    int unknown_00;
    int unknown_04;
    String unknown_08;
    String unknown_0c;
    std::vector<int> unknown_10;
};

struct ShopStock {
    void Read(DataStream &stream);

    bool unknown_00;
    std::vector<int> unknown_04;
    std::vector<int> unknown_10;
    std::vector<int> unknown_1c;
    String unknown_28;
    bool unknown_2c;
    std::vector<int> unknown_30;
    std::vector<int> unknown_3c;
};

struct Location {
    Location(const Location &other);

    bool unknown_00;
    String unknown_04;
    bool unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    String unknown_1c;
};

#ifdef GAME_LIBRARY_CONTAINERS
typedef std::vector<bool> BitVector;
#else
// Bit vector of libstdc++.
struct BitVector {
    ~BitVector()
    {
        if (first.word)
            CustomFree(first.word, 0);
    }

    // One bit of the vector.
    struct Reference {
        Reference(unsigned int *word, unsigned int mask) : word(word), mask(mask) {}
        Reference &operator=(bool value)
        {
            if (value)
                *word |= mask;
            else
                *word &= ~mask;
            return *this;
        }

        unsigned int *word;
        unsigned int mask;
    };

    struct IteratorBase {
        IteratorBase(unsigned int *word, unsigned int offset) : word(word), offset(offset) {}

        unsigned int *word;
        unsigned int offset;
    };

    struct Iterator : IteratorBase {
        Iterator(unsigned int *word, unsigned int offset) : IteratorBase(word, offset) {}
        Reference operator*() const { return Reference(word, 1u << offset); }
    };

    struct ConstIterator : IteratorBase {
        ConstIterator(const Iterator &other) : IteratorBase(other.word, other.offset) {}
    };

    static int distance(const IteratorBase &from, const IteratorBase &to)
    {
        return 32 * (to.word - from.word) + to.offset - from.offset;
    }

    ConstIterator begin() const { return first; }
    ConstIterator end() const { return last; }
    size_t size() const { return size_t(distance(begin(), end())); }
    Reference operator[](size_t index) { return *Iterator(first.word + index / 32, index % 32); }

    Iterator first;
    Iterator last;
    unsigned int *limit;
};
#endif

struct InfoLod {
    void Read(DataStream &stream);

    float unknown_00;
    float unknown_04;
    bool unknown_08;
    bool unknown_09;
    bool unknown_0a;
};

struct LodDesc {
#ifdef GAME_LIBRARY_CONTAINERS
    LodDesc() {}
#endif
    LodDesc(const LodDesc &other);
    ~LodDesc();
    LodDesc &operator=(const LodDesc &other);
    void Read(DataStream &stream);

    bool unknown_00;
    std::vector<float> unknown_04;
    String name;
    std::vector<float> unknown_14;
    std::vector<float> unknown_20;
    BitVector unknown_2c;
    BitVector unknown_40;
    std::vector<InfoLod> unknown_54;
};

}

#endif
