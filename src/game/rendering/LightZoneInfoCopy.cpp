// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The copy constructor of a light zone, which retail generates in the file that keeps the zones in an array.
#include "LightZoneInfoLibrary.h"

// The original file also assigns light zones. This instance makes GCC number its temporaries as in that file.
template std::vector<LightValues> &std::vector<LightValues>::operator=(const std::vector<LightValues> &);

LightZoneInfo::LightZoneInfo(const LightZoneInfo &other)
    : unknown_00(other.unknown_00), name(other.name), unknown_08(other.unknown_08), lightNames(other.lightNames),
      times(other.times), unknown_24(other.unknown_24)
{
}
