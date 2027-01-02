// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/world/DayTime.cpp) and adapted to Rio's layout.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glf {

struct Calendar {
    int unknown_00;
    int unknown_04;
    int hour;
    int minute;
    int second;
    int millisecond;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

}

namespace glitch {
namespace scene {

class ITimelineController {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual float getClipLength(int clip);
};

class ISceneNodeAnimator {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual int getClipIndex(const char *name);
    virtual void unknown_40();
    virtual ITimelineController *const &getTimelineController();
};

struct AnimatorNode {
    AnimatorNode *next;
    AnimatorNode *previous;
    ISceneNodeAnimator *value;
};

struct AnimatorList {
    AnimatorNode *first;
};

class ISceneNode {
public:
    const AnimatorList &getAnimators() const;
};

class CLightSceneNode;

}
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

}

class CustomSkyBoxSceneNode {
public:
    void setNightState(bool night);
};

struct LightZoneInfo;

class EnvZone {
public:
    LightZoneInfo *getLightZone(bool unknown) const;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();
    EnvZone *getCurrentZone() const { return current; }

private:
    int unknown_00;
    EnvZone *current;
};

class LightsManager {
public:
    static LightsManager *GetInstance();

    unsigned char unknown_00[12];
    bool overrides_time;
    float hour; // +0x10
};

// Partial layout.
struct PhonePerf {
    unsigned char unknown_000[269];
    bool unknown_10d;
};

extern PhonePerf *gPhonePerf;

class Tweak {
public:
    virtual ~Tweak();
};

extern Tweak *g_dayTweak;

struct DayStateInfo {
    const char *name;
    int *start;
    int *duration;
};

extern DayStateInfo gDayStateInfos[4];

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class DayTime : public IUpdatable {
public:
    enum State { STATE_DAWN, STATE_DAY, STATE_DUSK, STATE_NIGHT };

    __attribute__((used)) static DayTime &Get()
    {
        static DayTime s_dayTime;
        return s_dayTime;
    }

    DayTime();
    virtual ~DayTime();
    virtual void update(double elapsed);
    static void init();
    static void deinit();
    void setTime(int hour, int minute);
    void getTime(glf::Calendar &calendar) const;
    int getHour() const;
    int getMinute() const;
    float getTime() const;
    bool TestTime(int hour, int minute) const;
    bool isDay() const;
    int getStateDuration(State state) const;
    void stateChange();
    void adjustTime();
    void UpdateNeonObjects();
    void UpdateInfo();
    LightZoneInfo *getLightZone();
    void ClearCinematicLightZone();
    void RemoveCineLights();
    void UpdateLightZone();

private:
    static float StartTime;
    static int DawnStart;
    static int NightStart;

    int unknown_004;
    int state;               // +0x08
    long long time;          // +0x10, milliseconds
    long long previous_time; // +0x18
    long long last_step;     // +0x20
    long long elapsed_time;  // +0x28
    float time_scale;        // +0x30
    bool paused;             // +0x34
    unsigned char unknown_035[7];
    int unknown_03c;
    unsigned char unknown_040;
    bool use_fixed_hour;     // +0x41
    float fixed_hour;        // +0x44
    int unknown_048;
    int unknown_04c;
    unsigned char unknown_050[280];
    glitch::scene::ISceneNode *light_node; // +0x168
    unsigned char unknown_16c[8];
    LightZoneInfo *light_zone;             // +0x174
    LightZoneInfo *cinematic_light_zone;   // +0x178
    int cinematic_light_zone_id;           // +0x17c
    boost::intrusive_ptr<CustomSkyBoxSceneNode> sky_box;
    unsigned char unknown_184[16];
    glitch::scene::CLightSceneNode **cine_lights_begin; // +0x194, a vector
    glitch::scene::CLightSceneNode **cine_lights_end;
    glitch::scene::CLightSceneNode **cine_lights_capacity;
    static const int OneMs;
    static const int OneSec;
    static const int OneMin;
    static const int OneHour;
    static const int OneDay;
    static const int SecondsPerDay;
    static const int Noon;
    static const int Midnight;
    static int DawnDuration;
    static int DuskDuration;
    static int DayDuration;
    static int NightDuration;
};

template <typename T>
static inline const T &minimum(const T &left, const T &right)
{
    return right < left ? right : left;
}

void DayTime::init()
{
    Get().unknown_03c = -1;
}

void DayTime::adjustTime()
{
    if (!light_node)
        return;
    glitch::scene::ISceneNodeAnimator *animator = light_node->getAnimators().first->value;
    glitch::scene::ITimelineController *timeline = animator->getTimelineController();
    long long lengths[4] = {0};
    long long total = 0;
    for (int i = 0; i < 4; ++i) {
        int clip = animator->getClipIndex(gDayStateInfos[i].name);
        lengths[i] = (long long)timeline->getClipLength(clip);
        total += lengths[i];
    }
    int start = (long long)(StartTime * 3600000.0f) % 86400000LL;
    for (int i = 0; i < 4; ++i) {
        *gDayStateInfos[i].start = start;
        *gDayStateInfos[i].duration = lengths[i] * 86400000LL / total;
        start += *gDayStateInfos[i].duration;
    }
}

void DayTime::deinit()
{
    delete g_dayTweak;
    g_dayTweak = 0;
    Get().unknown_04c = 0;
}

void DayTime::update(double elapsed)
{
    elapsed = minimum(elapsed, 100.0);
    adjustTime();
    elapsed_time = (long long)elapsed;
    if (!paused) {
        previous_time = time;
        if (use_fixed_hour) {
            time = (long long)(fixed_hour * 3600000.0f);
        } else if (LightsManager::GetInstance()->overrides_time) {
            time = (long long)(LightsManager::GetInstance()->hour * 3600000.0f);
        } else {
            last_step = (long long)(elapsed * 20.0 * time_scale);
            time += last_step;
        }
    }
    UpdateInfo();
}

void DayTime::setTime(int hour, int minute)
{
    time = (hour % 24) * 3600000 + (minute % 60) * 60000;
}

void DayTime::getTime(glf::Calendar &calendar) const
{
    calendar.unknown_00 = 0;
    calendar.unknown_18 = 0;
    calendar.unknown_1c = 0;
    calendar.unknown_20 = 0;
    calendar.hour = getHour();
    calendar.minute = (time % 3600000LL) / 60000LL;
    calendar.second = (time % 60000LL) / 1000LL;
    calendar.millisecond = time % 1000LL;
}

int DayTime::getHour() const
{
    return (time % 86400000LL) / 3600000LL;
}

int DayTime::getMinute() const
{
    return (time % 3600000LL) / 60000LL;
}

float DayTime::getTime() const
{
    return (float)(time % 86400000LL) / 3600000.0f;
}

bool DayTime::TestTime(int hour, int minute) const
{
    long long value = ((hour + minute / 60) % 24) * 3600000 + (minute % 60) * 60000;
    return previous_time <= value && value <= time;
}

bool DayTime::isDay() const
{
    const long long time_of_day = time % 86400000LL;
    return time_of_day >= DawnStart && time_of_day < NightStart;
}

void DayTime::UpdateNeonObjects()
{
}

int DayTime::getStateDuration(State state) const
{
    return *gDayStateInfos[state].duration;
}

void DayTime::stateChange()
{
    sky_box->setNightState(state == STATE_NIGHT);
}

LightZoneInfo *DayTime::getLightZone()
{
    return cinematic_light_zone ? cinematic_light_zone : light_zone;
}

void DayTime::ClearCinematicLightZone()
{
    cinematic_light_zone_id = -1;
    cinematic_light_zone = 0;
}

void DayTime::RemoveCineLights()
{
    cine_lights_end = cine_lights_begin;
}

void DayTime::UpdateLightZone()
{
    light_zone = EnvZoneMgr::Get()->getCurrentZone()->getLightZone(gPhonePerf->unknown_10d);
}

float DayTime::StartTime = 3.0f;
int DayTime::DawnDuration = 1;
int DayTime::DuskDuration = 1;
int DayTime::DayDuration = 1;
int DayTime::NightDuration = 1;

// Times in milliseconds.
const int DayTime::OneMs = 1;
const int DayTime::OneSec = 1000;
const int DayTime::OneMin = 60000;
const int DayTime::OneHour = 3600000;
const int DayTime::OneDay = 86400000;
const int DayTime::SecondsPerDay = 4320000; // retail's value, although a day has 86,400 seconds
const int DayTime::Noon = 43200000;
const int DayTime::Midnight = 0;
