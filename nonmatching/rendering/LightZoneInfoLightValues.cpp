// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The light values of a zone at one time of the day.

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

template<class T> T lerp(const T &from, const T &to, float ratio);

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

class CubeMapValues {
public:
    CubeMapValues();
    CubeMapValues &operator=(const CubeMapValues &other);
    static void lerp(CubeMapValues &result, CubeMapValues &from, CubeMapValues &to, float ratio);

    bool enabled; // name inferred
    unsigned char unknown_01[19];
};

class SkyBoxColors {
public:
    SkyBoxColors();
    SkyBoxColors &operator=(const SkyBoxColors &other);
    static void lerp(SkyBoxColors &result, SkyBoxColors &from, SkyBoxColors &to, float ratio);

    bool enabled; // name inferred
    unsigned char unknown_01[35];
    int unknown_24;
    int unknown_28;
    int unknown_2c[3];
};

template<class T> class List {
public:
    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};

// The state of one light; the names are inferred.
class LightValues {
public:
    bool enabled;
    glitch::video::SColor first;
    glitch::video::SColor second;
    glitch::video::SColor third;
    glitch::core::vector3d<float> position;
};

// Settings of the zone for one time of the day; the member names are inferred.
class TimedValues {
public:
    int hour;
    long long time;
    List<LightValues> lights;
    unsigned char unknown_1c[80];
    SkyBoxColors skyBox;
    CubeMapValues cubeMap;
    unsigned char unknown_b8[32];
};

class LightZoneInfo {
public:
    void getCubeMapValues(long long time, CubeMapValues &values, int index);
    void getSkyboxValues(long long time, SkyBoxColors &values, int index);
    void getLightValues(int id, long long time, glitch::video::SColor &first, glitch::video::SColor &second,
                        glitch::video::SColor &third, glitch::core::vector3d<float> &position, int index);

private:
    int unknown_00;
    char *name;
    bool unknown_08;
    List<char *> lightNames;
    List<TimedValues> times;
};

// Not matching: 1,520 bytes against 1,516. The index and the scratch register of the zone
// count swap r2 and r3, so the block for a single time does not share one load and stays
// before the search loop instead of at the end.
void LightZoneInfo::getLightValues(int id, long long time, glitch::video::SColor &first,
                                   glitch::video::SColor &second, glitch::video::SColor &third,
                                   glitch::core::vector3d<float> &position, int index)
{
    if (id < 0 || id >= lightNames.size())
        return;
    const int count = times.size();
    switch (count) {
    case 0:
        first = glitch::video::SColor(0xffffffff);
        second = glitch::video::SColor(0xffffffff);
        third = glitch::video::SColor(0xffffffff);
        position = glitch::core::vector3d<float>(1.0f, 0.0f, 0.0f);
        break;
    default:
        if (index == -1) {
            int current;
            for (int i = 0; i < count; ++i) {
                if (times[i].time > time) {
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
                if (times[current].lights[id].enabled) {
                    if (unknown_08) {
                        first = times[current].lights[id].first;
                        second = times[current].lights[id].second;
                        third = times[current].lights[id].third;
                        position = times[current].lights[id].position;
                        return;
                    }
                    int next = (current + 1) % count;
                    while (next != current && !times[next].lights[id].enabled)
                        next = (next + 1) % count;
                    if (next != current) {
                        float ratio;
                        if (current < next) {
                            ratio = static_cast<float>(time - times[current].time)
                                / static_cast<float>(times[next].time - times[current].time);
                        } else {
                            if (time < times[next].hour * DayTime::OneHour)
                                time += DayTime::OneDay;
                            ratio = static_cast<float>(time - times[current].time)
                                / static_cast<float>(times[next].time - times[current].time + DayTime::OneDay);
                        }
                        lerpColor(first, times[current].lights[id].first, times[next].lights[id].first, ratio);
                        lerpColor(second, times[current].lights[id].second, times[next].lights[id].second, ratio);
                        lerpColor(third, times[current].lights[id].third, times[next].lights[id].third, ratio);
                        position = glitch::core::lerp(times[current].lights[id].position, times[next].lights[id].position, ratio);
                        return;
                    }
                    first = times[current].lights[id].first;
                    second = times[current].lights[id].second;
                    third = times[current].lights[id].third;
                    return;
                }
                if (--current == -1)
                    current = count - 1;
            }
        } else {
            first = times[index].lights[id].first;
            second = times[index].lights[id].second;
            third = times[index].lights[id].third;
            position = times[index].lights[id].position;
        }
        break;
    case 1:
        first = times[0].lights[id].first;
        second = times[0].lights[id].second;
        third = times[0].lights[id].third;
        position = times[0].lights[id].position;
        break;
    }
}
