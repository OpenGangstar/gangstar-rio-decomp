// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The destructor of a light zone. It releases the times, the light names and the name.
#include "LightZoneInfoLibrary.h"

LightZoneInfo::~LightZoneInfo()
{
}
