// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The time-dependent values of a light zone. LightZoneInfo.cpp holds the
// functions of the class that manage its lists.

class DayTime {
public:
    static const int OneHour; // milliseconds
    static const int OneDay;
};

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

// Settings of the zone for one time of the day; the member names are inferred.
class TimedValues {
public:
    int hour;
    long long time;
    unsigned char unknown_10[92];
    SkyBoxColors skyBox;
    CubeMapValues cubeMap;
    unsigned char unknown_b8[32];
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

class LightZoneInfo {
public:
    void getCubeMapValues(long long time, CubeMapValues &values, int index);
    void getSkyboxValues(long long time, SkyBoxColors &values, int index);

private:
    int unknown_00;
    char *name;
    bool unknown_08;
    List<char *> lightNames;
    List<TimedValues> times;
};

void LightZoneInfo::getCubeMapValues(long long time, CubeMapValues &values, int index)
{
    CubeMapValues defaults;
    const int count = times.size();
    if (count == 0) {
        values = defaults;
    } else if (count == 1) {
        if (times[0].cubeMap.enabled)
            values = times[0].cubeMap;
        else
            values = defaults;
    } else if (index != -1) {
        values = times[index].cubeMap;
    } else {
        int start;
        for (int i = 0; i < count; ++i) {
            if (times[i].cubeMap.enabled && times[i].time > time) {
                if (i == 0)
                    start = count - 1;
                else
                    start = i - 1;
                break;
            }
            if (i == count - 1)
                start = i;
        }
        int current = start;
        do {
            if (times[current].cubeMap.enabled) {
                if (!unknown_08) {
                    int next = (current + 1) % count;
                    while (next != current && !times[next].cubeMap.enabled)
                        next = (next + 1) % count;
                    if (next != current) {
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
                        CubeMapValues::lerp(values, times[current].cubeMap, times[next].cubeMap, ratio);
                        return;
                    }
                }
                values = times[current].cubeMap;
                return;
            }
            if (--current == -1)
                current = count - 1;
        } while (current != start);
        values = defaults;
    }
}

void LightZoneInfo::getSkyboxValues(long long time, SkyBoxColors &values, int index)
{
    SkyBoxColors defaults;
    const int count = times.size();
    if (count == 0) {
        values = defaults;
    } else if (count == 1) {
        if (times[0].skyBox.enabled)
            values = times[0].skyBox;
        else
            values = defaults;
    } else if (index != -1) {
        values = times[index].skyBox;
    } else {
        int start;
        for (int i = 0; i < count; ++i) {
            if (times[i].skyBox.enabled && times[i].time > time) {
                if (i == 0)
                    start = count - 1;
                else
                    start = i - 1;
                break;
            }
            if (i == count - 1)
                start = i;
        }
        int current = start;
        do {
            if (times[current].skyBox.enabled) {
                if (!unknown_08) {
                    int next = (current + 1) % count;
                    while (next != current && !times[next].skyBox.enabled)
                        next = (next + 1) % count;
                    if (next != current) {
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
                        SkyBoxColors::lerp(values, times[current].skyBox, times[next].skyBox, ratio);
                        if (time > DayTime::OneHour * 18 && time < DayTime::OneHour * 19) {
                            values.unknown_24 = times[current].skyBox.unknown_24;
                            values.unknown_28 = times[current].skyBox.unknown_28;
                        }
                        return;
                    }
                }
                values = times[current].skyBox;
                return;
            }
            if (--current == -1)
                current = count - 1;
        } while (current != start);
        values = defaults;
    }
}
