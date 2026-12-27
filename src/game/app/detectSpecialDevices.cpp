// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include <stddef.h>

extern "C" int strcmp(const char *left, const char *right);

namespace std {
template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
public:
    basic_string(const basic_string &other);
    ~basic_string();
    int compare(const Char *text) const;
};

template <typename Char, typename Traits, typename Alloc>
inline bool operator==(const basic_string<Char, Traits, Alloc> &left, const Char *right)
{
    return left.compare(right) == 0;
}
}

template <typename T>
class GameAllocator;

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

extern bool g_isHTCFlyer;
extern bool g_isLGGpad83;
extern bool g_isLGNexus4;
extern bool g_isLGK530F;

// Parameter meanings follow the compared names: device model, then manufacturer.
void detectSpecialDevices(GameString model, const char *manufacturer);

void detectSpecialDevices(GameString model, const char *manufacturer)
{
    if (model == "pg41200" && strcmp(manufacturer, "htc") == 0)
        g_isHTCFlyer = true;
    else if (model == "lg-v510" && strcmp(manufacturer, "lge") == 0)
        g_isLGGpad83 = true;
    else if (model == "nexus 4" && strcmp(manufacturer, "lge") == 0)
        g_isLGNexus4 = true;
    else if (model == "lg-k530" && strcmp(manufacturer, "lge") == 0)
        g_isLGK530F = true;
}
