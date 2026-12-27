// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The copy constructor is implicit in the original code. It is written out here to make GCC emit it.
#define TIMED_VALUES_COPY
#include "TimedValues.h"

TimedValues::TimedValues(const TimedValues &other)
    : hour(other.hour), time(other.time), lights(other.lights), enabled(other.enabled), color(other.color), vector(other.vector), toAmount(other.toAmount), fromAmount(other.fromAmount), fromFirst(other.fromFirst), toFirst(other.toFirst), second(other.second), third(other.third), skyBox(other.skyBox), cubeMap(other.cubeMap), spec(other.spec)
{
}

// The assignment is implicit too. The constructor of SColor in it is an inference: only an inline constructor in the
// last block gives retail's branch estimate for the test of self assignment in vector::operator=, because it
// leaves the return in a block of its own.
TimedValues &TimedValues::operator=(const TimedValues &other)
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
