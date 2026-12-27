// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Kept apart from TrackingLog.cpp because the entries need the library containers in full.

#define GAME_INLINE_STRING_RELEASE
#include "../core/LibraryContainers.h"

namespace std {
template <class T> class allocator {
public:
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
    void deallocate(T *memory, size_t) { operator delete(memory); }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class FileStream {
public:
    FileStream(const char *path, int mode);
    ~FileStream();
    bool IsValid() const;
    int Read(void *data, int size);

private:
    char unknown_000[1404];
};

// One statistic: an event number and up to seven numbers and a text.
class TrackingLogEntry {
public:
    TrackingLogEntry(int event = 0) : event(event), time(0)
    {
        for (int i = 0; i < 7; ++i)
            parameters[i] = -1;
    }
    TrackingLogEntry(const TrackingLogEntry &other);

    void load(FileStream &stream);

    int event;
    int date;  // name inferred
    unsigned int time;
    int parameters[7];
    int source;
    int unknown_2c;
    GameString text;
};

typedef std::vector<TrackingLogEntry, std::allocator<TrackingLogEntry> > EntryList;

// Retail calls this copy.
namespace std {
template <> void EntryList::insert(iterator position, size_t count, const TrackingLogEntry &value);
}

class TrackingLog {
public:
    void LoadLog();

private:
    int unknown_00;
    EntryList entries;
};

// Name inferred. Retail reads the pointer at run time, as for a constant that the compiler sees
// only after its use.
namespace {
extern const char *const trackingLogFile;
}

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

namespace {
const char *const trackingLogFile = "tracklog.sav";
}
