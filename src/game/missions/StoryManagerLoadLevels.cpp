// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// StoryManager::loadReputationLevels, apart from the other sources of the class because it
// needs the complete library containers.
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

void operator delete(void *) throw();

typedef std::vector<int> IntList;
typedef std::vector<IntList> IntListByLevel;
typedef std::vector<String> StringList;
typedef std::vector<StringList> StringListByLevel;

namespace std {
// Retail calls these two.
template <> size_t IntList::_M_check_len(size_t count, const char *message) const;
template <> void IntListByLevel::resize(size_t count, IntList value);
}

// Explicit instances: GCC does not inline these early into the other templates, which gives
// the call of operator- in the first push_back and the operand order of the comparisons.
template __gnu_cxx::__normal_iterator<int *, IntList>::difference_type
__gnu_cxx::operator-(const __normal_iterator<int *, IntList> &, const __normal_iterator<int *, IntList> &);
template size_t StringList::size() const;
template size_t StringListByLevel::size() const;

// Unnamed in the retail symbol table (0x49ec88): the copy of IntList::resize that GCC made
// for the value 0. The name is inferred.
extern void resizeWithZeros(IntList &list, size_t count);

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream &source, int size);

private:
    char localBuffer[1024];
    int mode;
    char *data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    void ReadString(String &text);

private:
    Stream *stream;
    bool swapBytes;
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class StoryManager {
public:
    void loadReputationLevels(const char *name);
    void UnlockAllShopItemWithLevel(int level, bool unknown);
    void UnlockAllSafeHousesWithLevel(int level) const;

private:
    enum { SHOP_NOOB, SHOP_MID, SHOP_ELITE };

    char unknown_00[36];
    IntList reputationLevels;      // +0x24
    IntListByLevel unlockedShops;  // +0x30, name inferred from the printed text
    IntListByLevel customItems; // Name inferred.
    IntListByLevel weaponItems; // Name inferred.
    IntListByLevel carRentalItems; // Name inferred.
    StringListByLevel safeHouses; // Name inferred.
};

void StoryManager::loadReputationLevels(const char *name)
{
    ResStream file(name, 1);
    DataStream stream(file, DataStream::LittleEndian);

    stream.ReadInt();
    const int count = stream.ReadInt();
    for (int i = 0; i < count; ++i)
        reputationLevels.push_back(stream.ReadInt());

    stream.ReadInt();
    unlockedShops.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        for (int j = 0; j < length; ++j)
        {
            const int shop = stream.ReadInt();
            unlockedShops[i].push_back(shop);
        }
    }

    stream.ReadInt();
    customItems.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        resizeWithZeros(customItems[i], length);
        for (int j = 0; j < length; ++j)
            customItems[i][j] = stream.ReadInt();
    }

    stream.ReadInt();
    weaponItems.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        resizeWithZeros(weaponItems[i], length);
        for (int j = 0; j < length; ++j)
            weaponItems[i][j] = stream.ReadInt();
    }

    stream.ReadInt();
    carRentalItems.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        resizeWithZeros(carRentalItems[i], length);
        for (int j = 0; j < length; ++j)
            carRentalItems[i][j] = stream.ReadInt();
    }

    stream.ReadInt();
    safeHouses.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        safeHouses[i].resize(length);
        for (int j = 0; j < length; ++j)
            stream.ReadString(safeHouses[i][j]);
    }
    stream.Close();
    file.Close();

    glf::Console::Println("REPUTATION LEVELS[%i]:\n", count);
    for (int i = 0; i < count; ++i) {
        glf::Console::Println("\t%3i %10i ", i + 1, reputationLevels[i]);
        for (int j = 0; j < unlockedShops[i].size(); ++j) {
            switch (unlockedShops[i][j]) {
            case SHOP_NOOB:
                glf::Console::Println("noob  ");
                break;
            case SHOP_MID:
                glf::Console::Println("mid   ");
                break;
            case SHOP_ELITE:
                glf::Console::Println("elite ");
                break;
            }
        }
        glf::Console::Println("\n");
    }
    UnlockAllShopItemWithLevel(0, true);
    UnlockAllSafeHousesWithLevel(0);
}
