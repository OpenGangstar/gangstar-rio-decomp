// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Collects gameplay statistics for the publisher's tracking server.
// Entry fields and event numbers follow the retail code; names marked
// "inferred" have no evidence beyond their use.

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);
void CustomFree(void *pointer, int pool);

#define TRACKING_LOG_FILE "../../project_vs2008/../sources_spec/Game/Persistence/TrackingLog.cpp"

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

int mstos(unsigned int milliseconds);
int mstos(double milliseconds);
int mstom(double milliseconds);

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

template <class T> class GameAllocator {
public:
    static void deallocate(void *pointer) { CustomFree(pointer, 0); }
};

namespace std {
template <class T> struct char_traits;

template <class T> class allocator {
public:
    static void deallocate(void *pointer);
};

// The reference-counted string of libstdc++, reduced to what this file needs.
template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int referenceCount;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        void _M_destroy(const Allocator &) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&referenceCount, -1) <= 0)
                    _M_destroy(allocator);
        }
        T *data() { return reinterpret_cast<T *>(this + 1); }
    };

    basic_string() : pointer(_Rep::_S_empty_rep().data()) {}
    ~basic_string() { (reinterpret_cast<_Rep *>(pointer) - 1)->_M_dispose(Allocator()); }

private:
    T *pointer;
};

template <class T, class Traits, class Allocator>
inline void basic_string<T, Traits, Allocator>::_Rep::_M_destroy(const Allocator &) throw()
{
    Allocator::deallocate(this);
}

typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <> void string::_Rep::_M_destroy(const allocator<char> &) throw();
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class FileStream {
public:
    FileStream(const char *path, int mode);
    ~FileStream();
    bool IsValid() const;
    int Write(const void *data, int size);
    void Close();

private:
    char unknown_000[1404];
};

namespace glwt {
class GlWebTools {
public:
    static GlWebTools *GetInstance();

    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void initialize();  // name inferred
    virtual void terminate();   // name inferred
};

class UrlConnectionObserver {
public:
    virtual ~UrlConnectionObserver();
};
}

class MyUrlConnectionObserver : public glwt::UrlConnectionObserver {
public:
    MyUrlConnectionObserver() {}
    virtual ~MyUrlConnectionObserver();
};

extern bool g_popUpPromoLink;
extern bool g_startFromPushNotificationPromoLink;

// One statistic: an event number and up to seven numbers and a text.
class TrackingLogEntry {
public:
    TrackingLogEntry(int event) : event(event), time(0)
    {
        for (int i = 0; i < 7; ++i)
            parameters[i] = -1;
    }

    void setStringParam(const char *text);
    void save(FileStream &stream);

    int event;
    int unknown_04;
    unsigned int time;
    int parameters[7];
    int source;
    int unknown_2c;
    GameString text;
};

// The parts of std::vector that this file uses.
class EntryStorage {
public:
    EntryStorage() : first(0), last(0), capacityEnd(0) {}
    ~EntryStorage() { release(first); }

    TrackingLogEntry *first;
    TrackingLogEntry *last;
    TrackingLogEntry *capacityEnd;

private:
    static void release(void *storage)
    {
        if (storage)
            operator delete(storage);
    }
};

class EntryList : public EntryStorage {
public:
    ~EntryList() { destroy(first, last); }
    int size() const { return last - first; }

private:
    static void destroy(TrackingLogEntry *entry, TrackingLogEntry *end)
    {
        for (; entry != end; ++entry)
            entry->~TrackingLogEntry();
    }
};

class TrackingLog {
public:
    static TrackingLog *GetInstance();
    TrackingLog();
    ~TrackingLog();

    static void TrackingSenderCallback(char *response, int size, void *context);
    static const char *GetURL();
    void Init();
    void AddEntry(TrackingLogEntry &entry);
    void AddEntryLaunchGame(double idleTime, int launches, int sessions, double playTime, bool notifications);
    void AddEntryResumeGame(unsigned int time, int first, int second);
    void AddEntryInterrupt();
    void AddEntryGameLaunchByPN(bool, double idleTime, double playTime, bool notifications);
    void AddEntryGameResumeByPN(bool, double idleTime, double playTime);
    void AddEntryInAppPurchase(const char *item, int amount, int currency);
    void AddEntryItemBought(int item, int price, int currency);
    void AddEntryClick(int button);
    void AddEntryInAppPurchaseSelect(const char *item, int, int);
    void AddEntryResetGame(int value);
    void AddEntryLevelUp(int level, int value);
    void AddEntryEarnAchievement(int achievement, int first, int second);
    void AddEntryGameStart(bool isNewGame);
    void AddEntryMission(int mission, int result, int first, int second, int time, float progress, int last);
    void AddEntryEarnSkillPoints(int points, int total);
    void AddEntryEquipItem(int item);
    void AddEntryResumeApplicationPN(bool promotion, unsigned int time);
    void AddEntryRateGame(int answer);
    void AddEntryAirplay(int event, double time);
    void AddEntryPNStatus(bool enabled);
    void SaveLog();
    void SendData();

    static TrackingLog *s_trackingLog;
    static char m_szRecievedResponse[];

private:
    std::string unknown_00;
    EntryList entries;
    int unknown_10;
    bool unknown_14;
    bool unknown_15;
};

// Names inferred. Retail reads both pointers at run time, as for constants that
// the compiler sees only after their use.
namespace {
extern const char *const trackingLogFile;
extern const char *const trackingUrl;
}
static glwt::UrlConnectionObserver *connectionObserver;

TrackingLog *TrackingLog::GetInstance()
{
    if (!s_trackingLog)
        s_trackingLog = new (TRACKING_LOG_FILE, 221) TrackingLog();
    return s_trackingLog;
}

TrackingLog::TrackingLog()
{
    m_szRecievedResponse[0] = 0;
    unknown_10 = 0;
    Init();
    connectionObserver = new (TRACKING_LOG_FILE, 232) MyUrlConnectionObserver();
    glwt::GlWebTools::GetInstance()->initialize();
}

TrackingLog::~TrackingLog()
{
    glwt::GlWebTools::GetInstance()->terminate();
    delete connectionObserver;
    connectionObserver = 0;
}

void TrackingLog::TrackingSenderCallback(char *, int, void *) {}

const char *TrackingLog::GetURL() { return trackingUrl; }

void TrackingLog::Init()
{
    unknown_14 = false;
    unknown_15 = false;
}

void TrackingLog::AddEntryLaunchGame(double idleTime, int launches, int sessions, double playTime, bool notifications)
{
    if (idleTime == 0.0) {
        TrackingLogEntry entry(20961);
        entry.parameters[0] = 20876;
        entry.parameters[1] = notifications ? 25532 : 25533;
        AddEntry(entry);
    } else {
        TrackingLogEntry entry(9171);
        entry.parameters[0] = mstos(idleTime);
        entry.parameters[1] = launches;
        entry.parameters[2] = sessions;
        entry.parameters[3] = mstom(playTime);
        AddEntry(entry);
    }
}

void TrackingLog::AddEntryResumeGame(unsigned int time, int first, int second)
{
    TrackingLogEntry entry(9173);
    entry.parameters[0] = mstos(time);
    entry.parameters[1] = first;
    entry.parameters[2] = second;
    AddEntry(entry);
}

void TrackingLog::AddEntryInterrupt()
{
    TrackingLogEntry entry(9172);
    AddEntry(entry);
}

void TrackingLog::AddEntryGameLaunchByPN(bool, double idleTime, double playTime, bool notifications)
{
    if (idleTime == 0.0) {
        TrackingLogEntry entry(20961);
        entry.parameters[0] = g_startFromPushNotificationPromoLink ? 9195 : 20876;
        entry.parameters[1] = notifications ? 25532 : 25533;
        AddEntry(entry);
    } else {
        TrackingLogEntry entry(9181);
        entry.parameters[0] = g_startFromPushNotificationPromoLink ? 9195 : 20876;
        entry.parameters[1] = mstos(idleTime);
        entry.parameters[2] = mstom(playTime);
        AddEntry(entry);
    }
}

void TrackingLog::AddEntryGameResumeByPN(bool, double idleTime, double playTime)
{
    TrackingLogEntry entry(20972);
    entry.parameters[0] = g_popUpPromoLink ? 9195 : 20876;
    entry.parameters[1] = mstos(idleTime);
    entry.parameters[2] = mstom(playTime);
    AddEntry(entry);
}

void TrackingLog::AddEntryInAppPurchase(const char *item, int amount, int currency)
{
    TrackingLogEntry entry(9176);
    entry.setStringParam(item);
    if (currency)
        entry.parameters[4] = amount;
    else
        entry.parameters[5] = amount;
    AddEntry(entry);
}

void TrackingLog::AddEntryItemBought(int item, int price, int currency)
{
    TrackingLogEntry entry(9175);
    entry.parameters[0] = item;
    entry.parameters[1] = price;
    entry.parameters[6] = currency;
    AddEntry(entry);
}

void TrackingLog::AddEntryClick(int button)
{
    TrackingLogEntry entry(9179);
    entry.parameters[0] = button;
    AddEntry(entry);
}

void TrackingLog::AddEntryInAppPurchaseSelect(const char *item, int, int)
{
    TrackingLogEntry entry(20962);
    entry.setStringParam(item);
    AddEntry(entry);
}

void TrackingLog::AddEntryResetGame(int value)
{
    TrackingLogEntry entry(20973);
    entry.parameters[0] = value;
    AddEntry(entry);
}

void TrackingLog::AddEntryLevelUp(int level, int value)
{
    TrackingLogEntry entry(20974);
    entry.parameters[0] = level;
    entry.parameters[1] = value;
    AddEntry(entry);
}

void TrackingLog::AddEntryEarnAchievement(int achievement, int first, int second)
{
    TrackingLogEntry entry(9178);
    entry.parameters[0] = achievement;
    entry.parameters[1] = first;
    entry.parameters[2] = second;
    AddEntry(entry);
}

void TrackingLog::AddEntryGameStart(bool isNewGame)
{
    TrackingLogEntry entry(9174);
    entry.parameters[0] = isNewGame ? 8939 : 8940;
    AddEntry(entry);
}

void TrackingLog::AddEntryMission(int mission, int result, int first, int second, int time, float progress, int last)
{
    TrackingLogEntry entry(13786);
    entry.parameters[0] = mission;
    entry.parameters[1] = result;
    entry.parameters[2] = first;
    entry.parameters[3] = second;
    entry.parameters[4] = mstos((unsigned int)time);
    entry.parameters[5] = (int)progress;
    entry.parameters[6] = last;
    AddEntry(entry);
}

void TrackingLog::AddEntryEarnSkillPoints(int points, int total)
{
    TrackingLogEntry entry(9177);
    entry.parameters[0] = points;
    entry.parameters[1] = total;
    AddEntry(entry);
}

void TrackingLog::AddEntryEquipItem(int item)
{
    TrackingLogEntry entry(20975);
    entry.parameters[0] = item;
    AddEntry(entry);
}

void TrackingLog::AddEntryResumeApplicationPN(bool promotion, unsigned int time)
{
    TrackingLogEntry entry(20972);
    entry.time = time / 1000;
    entry.source = promotion ? 9195 : 20876;
    AddEntry(entry);
}

void TrackingLog::AddEntryRateGame(int answer)
{
    TrackingLogEntry entry(20976);
    entry.parameters[0] = answer;
    AddEntry(entry);
}

void TrackingLog::AddEntryAirplay(int event, double time)
{
    TrackingLogEntry entry(20977);
    entry.parameters[0] = event;
    if (event == 20979)
        entry.parameters[1] = mstos(time);
    AddEntry(entry);
}

void TrackingLog::AddEntryPNStatus(bool enabled)
{
    TrackingLogEntry entry(20971);
    entry.parameters[0] = enabled ? 25532 : 25533;
    AddEntry(entry);
}

void TrackingLog::SaveLog()
{
    FileStream stream(trackingLogFile, 160);
    if (stream.IsValid()) {
        int count = entries.size();
        stream.Write(&count, 4);
        for (int i = 0; i < count; ++i)
            entries.first[i].save(stream);
        stream.Close();
    }
}

void TrackingLog::SendData() {}

namespace {
const char *const trackingLogFile = "tracklog.sav";
const char *const trackingUrl = "";
}
