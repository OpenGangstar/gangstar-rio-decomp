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
    virtual void unknown_08();
    void Close();

private:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    void Close();

private:
    char unknown_08[1048];
};

class ResStream : public BufferStream {
public:
    ResStream(const char *name, int flags);
    virtual ~ResStream();
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual void unknown_08();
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
    IntListByLevel unknown_3c;
    IntListByLevel unknown_48;
    IntListByLevel unknown_54;
    StringListByLevel unknown_60;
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
    unknown_3c.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        resizeWithZeros(unknown_3c[i], length);
        for (int j = 0; j < length; ++j)
            unknown_3c[i][j] = stream.ReadInt();
    }

    stream.ReadInt();
    unknown_48.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        resizeWithZeros(unknown_48[i], length);
        for (int j = 0; j < length; ++j)
            unknown_48[i][j] = stream.ReadInt();
    }

    stream.ReadInt();
    unknown_54.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        resizeWithZeros(unknown_54[i], length);
        for (int j = 0; j < length; ++j)
            unknown_54[i][j] = stream.ReadInt();
    }

    stream.ReadInt();
    unknown_60.resize(count);
    for (int i = 0; i < count; ++i) {
        const int length = stream.ReadInt();
        unknown_60[i].resize(length);
        for (int j = 0; j < length; ++j)
            stream.ReadString(unknown_60[i][j]);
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
