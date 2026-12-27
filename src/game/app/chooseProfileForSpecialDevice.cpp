// FLAGS: -fno-strict-aliasing -fsigned-char
namespace std {
template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
public:
    basic_string &operator=(const Char *text);
};
}

template <typename T>
class GameAllocator;

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

extern bool g_isHTCFlyer;
extern bool g_isLGGpad83;
extern bool g_isLGNexus4;
extern bool g_isLGK530F;

void chooseProfileForSpecialDevice(GameString &profile)
{
    if (g_isHTCFlyer)
        profile = "TabletLow1";
    else if (g_isLGGpad83)
        profile = "TabletMed";
    else if (g_isLGNexus4)
        profile = "TabletMed";
    else if (g_isLGK530F)
        profile = "TabletMed";
}
