// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Loading of the script names.
#include "ScriptManager.h"

class StreamReader {
public:
    static bool readStringEx(IStreamBase *stream, char *text, unsigned long long length);
};

// Retail's unit instantiates this member too, which delays its expansion inside the loop below.
template void GameString::resize(unsigned int, char);

void ScriptManager::loadScriptNames()
{
    if (scriptNames.size() != 0)
        return;
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open("./ScriptNames.pyarray");
    unsigned int count;
    readValue(stream, count);
    scriptNames.resize(count);
    int length;
    for (int i = 0; i < (int)count; ++i) {
        readValue(stream, length);
        scriptNames[i].resize(length);
        StreamReader::readStringEx(stream, scriptNames[i].begin(), length);
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}
