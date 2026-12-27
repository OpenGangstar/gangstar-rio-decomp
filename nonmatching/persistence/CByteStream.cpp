// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished. Retail was compared with the candidates in the ways listed below.
#include "../../src/game/persistence/CByteStream.h"

// Same instructions and size; four words differ (first at +0x24): the stack slots +0x14 and +0x18
// for usesWide and for the address of the temporary allocator are swapped. Tried: other loop
// counters, explicit instances of clear, the destructors and assign, and other forms of _M_grab.
void CByteStream::GetDictionary(std::vector<glitch::core::stringc> &narrow,
                                std::vector<glitch::core::stringw> &wide, bool &usesWide)
{
    narrow.clear();
    wide.clear();
    narrow.resize(narrowStrings.size());
    wide.resize(wideStrings.size());
    for (unsigned int i = 0; i < narrowStrings.size(); ++i)
        narrow[i] = narrowStrings[i];
    for (unsigned int i = 0; i < wideStrings.size(); ++i)
        wide[i] = wideStrings[i];
    usesWide = usesWideStrings;
}

// SetStringC and SetStringW have the retail size and instructions with other registers (22 and 21
// words): retail keeps the length in ip and the characters of the inner loop in r6 and r9. Tried:
// about 30 forms of the comparison loop, inline and written out in the function.
template <class String>
static inline bool sameText(const String &left, const String &right)
{
    const int length = right.size();
    if (left.size() != length || left[0] != right[0])
        return false;
    for (int i = 1; i < length; ++i) {
        if (left[i] != right[i])
            return false;
    }
    return true;
}

int CByteStream::SetStringC(const glitch::core::stringc &text)
{
    if (text.size() == 0 || text[0] == 0)
        return -1;
    for (unsigned int i = 0; i < narrowStrings.size(); ++i) {
        if (sameText(narrowStrings[i], text))
            return i;
    }
    narrowStrings.push_back(text);
    return narrowStrings.size() - 1;
}

int CByteStream::SetStringW(const glitch::core::stringw &text)
{
    if (text.size() == 0 || text[0] == 0)
        return -1;
    for (unsigned int i = 0; i < wideStrings.size(); ++i) {
        if (sameText(wideStrings[i], text))
            return i;
    }
    wideStrings.push_back(text);
    return wideStrings.size() - 1;
}
