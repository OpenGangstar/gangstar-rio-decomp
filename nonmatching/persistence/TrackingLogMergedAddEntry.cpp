// FLAGS: -O3 -finline-limit=300 -fno-strict-aliasing -fsigned-char -fno-unit-at-a-time -fstack-protector -Ibuild/ndk-headers/libstdcxx -Ibuild/ndk-headers/libstdcxx-arm -Ibuild/ndk-headers/bionic
//
// TrackingLog::AddEntry with its neighbours in the order of retail's file: all four functions match (GetCurrentDate, AddEntry,
// the copy constructor of TrackingLogEntry and LoadLog). GetCurrentDate, LoadLog and the constructor also match in src/game.
//
// This file needs the library's own <string> and <vector> from build/ndk-headers, which are not in the repository. For
// src/game it needs partial containers with the same layers.
//
// Why it matches here and not alone: retail's file holds vector::insert(position, count, value) out of line (0x55eb74). GCC
// expands the length, the allocation and the iterator difference in that copy first, where they are not rare. AddEntry is
// then the only caller that is left, the code no longer grows, and GCC expands them there too. The copy constructor is larger,
// because _M_clone and _S_create are expanded in it, and stays a call.
//
// -finline-limit=300 comes from the NDK's own ARM release flags (setup.mk) and is what keeps insert() out of line: LoadLog and
// AddEntry call it as in retail. Without the flag the file needs an explicit instance of insert() for that.
//
// The explicit instance of resize() stands for TrackingLogEntry::load, which calls it; with load itself in its place AddEntry
// matches as well, but load then has 2056 bytes and not 2040. No other function of the unit has this effect. Without it GCC
// expands _M_clone in AddEntry (772 bytes).
//
// Found in round 16 from a merged file of the whole unit (0x55b964 to 0x55fe74), which has 42 of 44 functions; the two others
// are TrackingLogEntry::setStringParam (560 bytes, retail 576) and TrackingLogEntry::load (2048, retail 2040).

#include <string>
#include <vector>
#include <time.h>

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int pool);

template <class T> class GameAllocator : public std::allocator<T> {
public:
    template <class U> struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &other) throw() : std::allocator<T>(other) {}
    template <class U> GameAllocator(const GameAllocator<U> &) throw() {}

    T *allocate(size_t count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class FileStream {
public:
    FileStream(const char *path, int mode);
    virtual ~FileStream();
    virtual void unknown8();
    virtual int Read(void *data, int size);
    virtual int Write(const void *data, int size);
    bool IsValid() const;

private:
    char unknown_004[1400];
};

// One statistic: an event number and up to seven numbers and a text.
class TrackingLogEntry {
public:
    TrackingLogEntry(int event = 0) : event(event), time(0)
    {
        for (int i = 0; i < 7; ++i)
            parameters[i] = -1;
    }

    void load(FileStream &stream);
    void debug() const;

    int event;
    long timestamp;
    unsigned int time;
    int parameters[7];
    int source;
    int unknown_2c;
    GameString text;
};

typedef std::vector<TrackingLogEntry> EntryList;

extern bool g_debugTracking;

class TrackingLog {
public:
    void AddEntry(TrackingLogEntry &entry);
    void LoadLog();
    void SaveLog();

private:
    enum { MAX_ENTRIES = 1000 };

    std::string unknown_00;
    EntryList entries;
};

static const char *trackingLogFile = "tracklog.sav";  // name inferred

void GetCurrentDate(long &date)
{
    date = time(0);
}

void TrackingLog::AddEntry(TrackingLogEntry &entry)
{
    if (entries.size() >= MAX_ENTRIES)
        return;
    GetCurrentDate(entry.timestamp);
    entries.push_back(entry);
    SaveLog();
    if (g_debugTracking)
        entry.debug();
}

template void GameString::resize(size_t, char);

void TrackingLog::LoadLog()
{
    FileStream stream(trackingLogFile, 0x81);
    if (stream.IsValid()) {
        unsigned int count;
        stream.Read(&count, sizeof(count));
        entries.resize(count);
        for (int i = 0; i < entries.size(); ++i)
            entries[i].load(stream);
    }
}
