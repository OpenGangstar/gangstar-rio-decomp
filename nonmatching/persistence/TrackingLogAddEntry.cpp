// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 532 bytes, retail 568. Retail keeps the test for a count of zero in the
// allocation, computes the position of the new entry a second time and places the blocks that copy the
// string behind the growth of the vector. The other instructions are equal.
//
// Four attempts in round 11, none of them adopted. The length as the sum of size and maximum gives the same 532 bytes. With
// the library's length test and a single read of the size the function has 540 bytes, and GCC removes the test itself:
// a distance in bytes divided by 52 cannot reach max_size(). So retail may contain that test in the source. With the
// size read at every use, as in the library, size() stays a call (604 bytes). Retail has it expanded at every use.
//
// Kept apart from TrackingLog.cpp because the entries need the library containers in full.
//
// Round 14, five attempts, none adopted. With the library's own length function (size() and std::max() at every use) the test
// for a count of zero and the second computation of the position appear as in retail, but the three calls of size() stay
// (580 bytes), because the growth of the vector is expanded early and its blocks then count as cold. The expression written
// out in place of the calls gives 540 bytes. As a diagnosis, -fno-early-inlining or a larger hot-bb-frequency-fraction expands
// the calls and gives retail's sequence, but then the copy constructor of the new entry is expanded too (704 to 804 bytes).
// So retail expanded the three calls and not that constructor. The real library headers give 504 to 872 bytes.
//
// Round 15, six attempts, none adopted. In the inliner's dump the average growth is +2 for three calls of size(), 0 for two
// and -6 for one, and a rare call is expanded only without growth. Any form with at most two calls of one name is expanded early and
// gives 540 bytes. Retail needs three late expansions. hot-bb-frequency-fraction has no value between the calls
// of size() and the copy constructor: up to 2510 both stay calls (580 bytes), from 2600 the function has 752. With the bodies
// of _M_clone and _S_create visible the copy constructor matches retail's 384 bytes, so retail's file contained them, but then
// GCC expands _M_clone in AddEntry too (788 bytes). Explicit instances of _M_insert_aux, "used" on _M_check_len and limits for the
// growth of the file give 316 to 1140 bytes. The instances that retail keeps in this file are vector::insert,
// copy_backward and __uninitialized_move_a.
//
// Round 16: the function matches together with its neighbours in TrackingLogMergedAddEntry.cpp, which holds the explanation.

#define GAME_INLINE_STRING_GRAB
#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

namespace std {
template <class T> class allocator {
public:
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(operator new(count * sizeof(T))); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
    void deallocate(T *memory, size_t) { operator delete(memory); }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// One statistic: an event number and up to seven numbers and a text.
class TrackingLogEntry {
public:
    TrackingLogEntry(const TrackingLogEntry &other)
        : event(other.event), date(other.date), time(other.time), parameters(other.parameters), source(other.source),
          unknown_2c(other.unknown_2c), text(other.text)
    {
    }

    void debug() const;

    int event;
    long date;  // name inferred
    unsigned int time;
    struct Parameters {
        int values[7];
    } parameters;
    int source;
    int unknown_2c;
    GameString text;
};

typedef std::vector<TrackingLogEntry, std::allocator<TrackingLogEntry> > EntryList;

// Retail calls this copy.
namespace std {
template <class Input, class Output, class Alloc>
Output __uninitialized_move_a(Input first, Input last, Output result, Alloc &allocator);

template <>
inline TrackingLogEntry *__uninitialized_copy_a(TrackingLogEntry *first, TrackingLogEntry *last,
                                                TrackingLogEntry *result, allocator<TrackingLogEntry> &allocator)
{
    return std::__uninitialized_move_a(first, last, result, allocator);
}

// Retail has no test for the maximum size here.
template <> inline size_t EntryList::_M_check_len(size_t count, const char *) const
{
    const size_t oldSize = inlineSize();
    const size_t length = oldSize != 0 ? 2 * oldSize : count;
    return (length < oldSize || length > max_size()) ? max_size() : length;
}
}

int GetCurrentDate(long &date);

extern bool g_debugTracking;

class TrackingLog {
public:
    void AddEntry(TrackingLogEntry &entry);
    void SaveLog();

private:
    enum { MAX_ENTRIES = 1000 };

    int unknown_00;
    EntryList entries;
};

void TrackingLog::AddEntry(TrackingLogEntry &entry)
{
    if (entries.size() >= MAX_ENTRIES)
        return;
    GetCurrentDate(entry.date);
    entries.push_back(entry);
    SaveLog();
    if (g_debugTracking)
        entry.debug();
}
