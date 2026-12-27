// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

struct tm {
    int tm_sec;
    int tm_min;
    int tm_hour;
    int tm_mday;
    int tm_mon;
    int tm_year;
    int tm_wday;
    int tm_yday;
    int tm_isdst;
    long tm_gmtoff;
    const char *tm_zone;
};

extern "C" int atoi(const char *text);
extern "C" char *strchr(const char *text, int character);
extern "C" void *memset(void *memory, int value, unsigned int size);
extern "C" long mktime(tm *time);

// Converts "year-month-day hour:minute:second" to seconds since the start of 1970.
int GetSecondsFromTimeString(const String &text)
{
    tm time;
    memset(&time, 0, sizeof time);
    time.tm_year = 70;
    time.tm_mday = 1;
    static const long start = mktime(&time);

    const char *part = text.data();
    time.tm_year = atoi(part) - 1900;
    part = strchr(part, '-') + 1;
    time.tm_mon = atoi(part) - 1;
    part = strchr(part, '-') + 1;
    time.tm_mday = atoi(part);
    part = strchr(part, ' ') + 1;
    time.tm_hour = atoi(part);
    part = strchr(part, ':') + 1;
    time.tm_min = atoi(part);
    part = strchr(part, ':') + 1;
    time.tm_sec = atoi(part);
    return mktime(&time) - start;
}
