// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The colours and post effects of a zone at one time of the day.

class DayTime {
public:
    static const int OneHour; // milliseconds
    static const int OneDay;
};

namespace glitch {

namespace core {

template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template<class T> class vector4d {
public:
    // The loop is unrolled in retail, but it still separates the copy from the calls after it when GCC
    // predicts branches.
    vector4d &operator=(const vector4d &other)
    {
        for (int i = 0; i < 4; ++i)
            values[i] = other.values[i];
        return *this;
    }

    T values[4];
};

template<class T> T lerp(const T &from, const T &to, float ratio);
template<> inline float lerp<float>(const float &from, const float &to, float ratio)
{
    return from + ratio * (to - from);
}

}

namespace video {

class SColor {
public:
    SColor(unsigned int color) : color(color) {}

    unsigned int color;
};

}

}

void lerpColor(glitch::video::SColor &result, const glitch::video::SColor &from, const glitch::video::SColor &to,
               float ratio);

class SpecValues {
public:
    SpecValues &operator=(const SpecValues &other);
    static void lerp(SpecValues &result, SpecValues &from, SpecValues &to, float ratio);

    unsigned char unknown_00[28];
};

// The member names are inferred.
class ZonePostEffectsParam {
public:
    float amount;
    glitch::core::vector3d<float> first;
    glitch::core::vector3d<float> second;
    glitch::core::vector3d<float> third;
};

template<class T> class List {
public:
    // Retail emits size() for other functions of the file and inlines it late; "used" stands for them.
    __attribute__((used)) unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};

class LightValues;

// Settings of the zone for one time of the day; the member names are inferred.
class TimedValues {
public:
    int hour;
    long long time;
    List<LightValues> lights;
    bool enabled;
    glitch::video::SColor color;
    glitch::core::vector4d<float> vector;
    float toAmount;
    float fromAmount;
    glitch::core::vector3d<float> fromFirst;
    glitch::core::vector3d<float> toFirst;
    glitch::core::vector3d<float> second;
    glitch::core::vector3d<float> third;
    unsigned char unknown_6c[76];
    SpecValues spec;
    int unknown_d4;
};

class LightZoneInfo {
public:
    void getTimedValues(long long time, glitch::video::SColor &color, glitch::core::vector4d<float> &vector,
                        ZonePostEffectsParam &effects, SpecValues &spec, float weight, int index);

private:
    int unknown_00;
    char *name;
    bool unknown_08;
    List<char *> lightNames;
    List<TimedValues> times;
};

void LightZoneInfo::getTimedValues(long long time, glitch::video::SColor &color,
                                   glitch::core::vector4d<float> &vector, ZonePostEffectsParam &effects,
                                   SpecValues &spec, float weight, int index)
{
    const int count = times.size();
    if (count == 0) {
        color = glitch::video::SColor(0xffffffff);
        for (int i = 0; i < 3; ++i)
            vector.values[i] = 1.0f;
        effects.amount = 0.5f;
        effects.first = glitch::core::vector3d<float>(0.2f, 0.2f, 0.2f);
        effects.second = glitch::core::vector3d<float>(0.7f, 0.55f, 0.5f);
        effects.third = glitch::core::vector3d<float>(0.8f, 0.8f, 0.8f);
    } else if (count == 1) {
        color = times[0].color;
        vector = times[0].vector;
        effects.amount = glitch::core::lerp(times[0].fromAmount, times[0].toAmount, weight);
        effects.first = glitch::core::lerp(times[0].fromFirst, times[0].toFirst, weight);
        effects.second = times[0].second;
        effects.third = times[0].third;
        spec = times[0].spec;
    } else if (index != -1) {
        color = times[index].color;
        vector = times[index].vector;
        effects.amount = glitch::core::lerp(times[index].fromAmount, times[index].toAmount, weight);
        effects.first = glitch::core::lerp(times[index].fromFirst, times[index].toFirst, weight);
        effects.second = times[index].second;
        effects.third = times[index].third;
        spec = times[index].spec;
    } else {
        int current;
        for (int i = 0; i < count; ++i) {
            if (times[i].enabled && times[i].time > time) {
                if (i == 0)
                    current = count - 1;
                else
                    current = i - 1;
                break;
            }
            if (i == count - 1)
                current = i;
        }
        while (true) {
            if (times[current].enabled) {
                if (unknown_08) {
                    color = times[current].color;
                    vector = times[current].vector;
                    effects.amount = glitch::core::lerp(times[current].fromAmount, times[current].toAmount, weight);
                    effects.first = glitch::core::lerp(times[current].fromFirst, times[current].toFirst, weight);
                    effects.second = times[current].second;
                    effects.third = times[current].third;
                    spec = times[current].spec;
                    return;
                }
                int next = (current + 1) % count;
                while (next != current && !times[next].enabled)
                    next = (next + 1) % count;
                if (next == current) {
                    color = times[current].color;
                    vector = times[current].vector;
                    effects.amount = glitch::core::lerp(times[current].fromAmount, times[current].toAmount, weight);
                    effects.first = glitch::core::lerp(times[current].fromFirst, times[current].toFirst, weight);
                    effects.second = times[current].second;
                    effects.third = times[current].third;
                    spec = times[current].spec;
                    return;
                }
                float ratio;
                if (next > current) {
                    ratio = static_cast<float>(time - times[current].time)
                        / static_cast<float>(times[next].time - times[current].time);
                } else {
                    if (time < times[next].hour * DayTime::OneHour)
                        time += DayTime::OneDay;
                    ratio = static_cast<float>(time - times[current].time)
                        / static_cast<float>(times[next].time - times[current].time + DayTime::OneDay);
                }
                lerpColor(color, times[current].color, times[next].color, ratio);
                for (int i = 0; i < 4; ++i)
                    vector.values[i] = glitch::core::lerp(times[current].vector.values[i], times[next].vector.values[i], ratio);
                effects.amount = glitch::core::lerp(glitch::core::lerp(times[current].fromAmount, times[next].fromAmount, ratio),
                                                    glitch::core::lerp(times[current].toAmount, times[next].toAmount, ratio), weight);
                effects.first = glitch::core::lerp(glitch::core::lerp(times[current].fromFirst, times[next].fromFirst, ratio),
                                                   glitch::core::lerp(times[current].toFirst, times[next].toFirst, ratio), weight);
                effects.second = glitch::core::lerp(times[current].second, times[next].second, ratio);
                effects.third = glitch::core::lerp(times[current].third, times[next].third, ratio);
                SpecValues::lerp(spec, times[current].spec, times[next].spec, ratio);
                return;
            }
            if (--current == -1)
                current = count - 1;
        }
    }
}
