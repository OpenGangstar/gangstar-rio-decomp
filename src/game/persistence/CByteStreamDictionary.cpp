// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The dictionary of CByteStream: copying it out and adding strings to it.
#include "CByteStream.h"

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

template <class String>
static inline bool sameText(const String &left, const String &right)
{
    const int length = right.size();
    if (left.size() != length)
        return false;
    if (left[0] != right[0])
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
