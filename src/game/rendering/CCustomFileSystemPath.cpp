// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-tree-ccp
// -fno-tree-ccp is fitted and stands for something in retail's source that is not known: without it 2 of the 53 words
// of CCustomFileSystem::getAbsolutePath() differ.
// CCustomFileSystem::getAbsolutePath, apart from CCustomFileSystem.cpp because the operand
// order of one comparison needs other flags.

#include "CCustomFileSystem.h"

GlitchString CCustomFileSystem::getAbsolutePath(const GlitchString &name) const
{
    if (name.find("file://") != GlitchString::npos) {
        const unsigned char *text = reinterpret_cast<const unsigned char *>(name.c_str());
        size_t start = name.size();
        if (start) {
            do {
                if (text[start - 1] == '/')
                    break;
            } while (--start);
        }
        const size_t &begin = start;
        GlitchString result = name.substr(begin);
        return GlitchString(result);
    }
    return name;
}
