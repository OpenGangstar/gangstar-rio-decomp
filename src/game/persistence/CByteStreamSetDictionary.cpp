// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// In a file of its own because GCC picks other registers once a second function shares the string helpers.
#include "CByteStream.h"

void CByteStream::SetDictionary(std::vector<glitch::core::stringc> &narrow,
                                std::vector<glitch::core::stringw> &wide, bool usesWide)
{
    hasDictionary = true;
    narrowStrings.clear();
    wideStrings.clear();
    narrowStrings.resize(narrow.size());
    wideStrings.resize(wide.size());
    for (unsigned int i = 0; i < narrow.size(); ++i)
        narrowStrings[i] = narrow[i];
    for (unsigned int i = 0; i < wide.size(); ++i)
        wideStrings[i] = wide[i];
    usesWideStrings = usesWide;
}
