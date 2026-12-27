// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

class StringManager {
public:
    const char *getString(int id) const;
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

template <class T>
String ToString(const T &value);
String &ReplaceAll(String &text, const String &wanted, const String &replacement);

// Writes the amount of a shop item as text. A bundle packs its cash, in thousands, and its respect
// into one number; the meanings of the parts and of the text numbers are inferred.
String FormatAmount(const String &currency, int item, int amount, bool isBundle)
{
    if (amount <= 0)
        return "";

    const StringManager *strings = Application::s_application->strings;
    int id;
    if (isBundle) {
        id = 4339;
    } else {
        int first = 4320;
        if (currency.compare("cash") == 0)
            first = 4309;
        else if (amount == 1)
            first = 4315;
        id = first + item;
    }
    String text = strings->getString(id);
    int large = amount;
    int small = amount;
    if (isBundle) {
        large = amount / 1000000;
        small = amount % 1000000 * 1000;
    }
    ReplaceAll(text, "#####", ToString(large));
    ReplaceAll(text, "%%%%%", ToString(small));
    return text;
}
