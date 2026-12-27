// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The copy constructor is implicit in the original code. It is written out here to make GCC emit it.
#define TIMED_VALUES_COPY
#include "TimedValues.h"

TimedValues::TimedValues(const TimedValues &other)
    : hour(other.hour), time(other.time), lights(other.lights), enabled(other.enabled), color(other.color), vector(other.vector), toAmount(other.toAmount), fromAmount(other.fromAmount), fromFirst(other.fromFirst), toFirst(other.toFirst), second(other.second), third(other.third), skyBox(other.skyBox), cubeMap(other.cubeMap), spec(other.spec)
{
}
