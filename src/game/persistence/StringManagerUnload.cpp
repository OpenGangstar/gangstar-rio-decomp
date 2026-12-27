// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include "StringManagerLibrary.h"

// The assignment that loadPackSheet uses. It is a second caller of the string's internal helpers, and GCC
// expands helpers with one caller earlier than retail did.
template CaseInsensitiveString &CaseInsensitiveString::assign(const char *);

// Empties the texts of one sheet; the names of its strings stay.
void StringManager::unloadPackSheet(unsigned int pack, unsigned int sheet)
{
    if (isPackSheetLoaded(pack, sheet)) {
        for (unsigned int i = 0; i < sheets[sheet].strings.size(); ++i) {
            if (!sheets[sheet].strings[i].text.empty())
                sheets[sheet].strings[i].text.clear();
        }
        sheets[sheet].isLoaded = false;
    }
}
