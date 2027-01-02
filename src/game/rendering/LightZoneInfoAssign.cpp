// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=1833
//
// LightZoneInfo::operator=, a memberwise copy that the compiler writes itself. Retail generates it in a file with more functions.
//
// What the exact code depends on:
// - GCC expands the calls of the whole file in the order of their cost until the file reaches its limit. The limit has to fall
//   between the assignment of the name and the loop that assigns the names when the vector grows within its capacity: that
//   loop keeps the calls of _M_grab() and _M_dispose(). The two limits are fitted and stand in for the size of retail's file.
// - The types of the members of TimedValues count. Their assignments are calls or not, and GCC weighs them in the same order.
#define TIMED_VALUES_COPY
#include "TimedValues.h"

class LightZoneInfo {
public:
    LightZoneInfo();

private:
    int unknown_00;
    GameString name;
    bool unknown_08;
    std::vector<GameString> lightNames;
    std::vector<TimedValues> times;
    bool unknown_24;
};

// Implicit in the original code. Both are written out as in TimedValuesCopy.cpp, which explains the constructor of SColor.
inline TimedValues::TimedValues(const TimedValues &other)
    : hour(other.hour), time(other.time), lights(other.lights), enabled(other.enabled), color(other.color),
      vector(other.vector), toAmount(other.toAmount), fromAmount(other.fromAmount), fromFirst(other.fromFirst),
      toFirst(other.toFirst), second(other.second), third(other.third),
      skyBox(other.skyBox), cubeMap(other.cubeMap), spec(other.spec)
{
}

inline TimedValues &TimedValues::operator=(const TimedValues &other)
{
    hour = other.hour;
    time = other.time;
    lights = other.lights;
    enabled = other.enabled;
    color = glitch::video::SColor(other.color.color);
    vector = other.vector;
    toAmount = other.toAmount;
    fromAmount = other.fromAmount;
    fromFirst = other.fromFirst;
    toFirst = other.toFirst;
    second = other.second;
    third = other.third;
    skyBox = other.skyBox;
    cubeMap = other.cubeMap;
    spec = other.spec;
    return *this;
}

// Stand-ins: retail's file is larger, and other functions of it use these members. Only the matching bytes support them. Without
// any one of them the code differs.
extern template char *GameString::_Rep::_M_grab(const GameAllocator<char> &, const GameAllocator<char> &);
extern template void GameString::_Rep::_M_dispose(const GameAllocator<char> &);
extern template GameString::basic_string(const GameString &);
template GameString &GameString::operator=(const GameString &);
template void std::vector<TimedValues>::push_back(const TimedValues &);
// Makes GCC write and emit the assignment.
template std::vector<LightZoneInfo> &std::vector<LightZoneInfo>::operator=(const std::vector<LightZoneInfo> &);
