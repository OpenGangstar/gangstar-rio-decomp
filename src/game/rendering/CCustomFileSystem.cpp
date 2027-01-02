// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// The file system of the engine with two additions: archives that are read
// through CCustomPakReader, and a list of folders that are searched when a
// file name alone was not found. The class views are partial and members
// without a name in the binary are named after their use.

#include "CCustomFileSystem.h"

CCustomFileSystem::CCustomFileSystem(glf::Fs &fs) : glitch::io::CGlfFileSystem(fs)
{
}

glf::Stream *CCustomFileSystem::openFile(const char *name, const char *mode)
{
    glf::ios::openflag flags = glf::ios::BINARY;
    for (; *mode; ++mode) {
        if (*mode == 'r')
            flags = flags | glf::ios::READ;
        else if (*mode == 'w')
            flags = flags | glf::ios::WRITE;
        else if (*mode == 'a')
            flags = flags | glf::ios::APPEND;
    }
    glf::FileStream *stream =
        new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CCustomFileSystem.cpp", 66, 1)
            glf::FileStream(name, flags);
    if (!stream || stream->IsOpened())
        return stream;
    delete stream;
    return 0;
}

int CCustomFileSystem::addFolderFileArchive(const char *name, bool ignoreCase, bool ignorePaths)
{
    folders.push_back(name);
    return glitch::io::CGlfFileSystem::addFolderFileArchive(name, ignoreCase, ignorePaths);
}

// Looks for the file under its full path first, without the name of the pack
// folder, and then for the file name alone.
boost::intrusive_ptr<glitch::io::IReadFile> CCustomFileSystem::createAndOpenFile(const char *name)
{
    RWLock.writeLock(0);
    char path[256];
    strcpy(path, name);
    if (glf::Stricmp(name, gPackFilenames[0]) != 0) {
        const char *pack = gPackFilenames[0];
        char *found = strstr(path, pack);
        // Fitted branch hint: without it CCustomFileSystem::createAndOpenFile does not match.
        if (__builtin_expect(found != 0, false))
            strcpy(path, found + strlen(pack) + 1);
    }
    char normalized[256];
    glf::NormalizePath(normalized, sizeof(normalized), path);
    boost::intrusive_ptr<glitch::io::IReadFile> file = CreateAndOpenFile(normalized);
    if (!file) {
        const char *slash = strrchr(normalized, '/');
        const char *base;
        if (slash)
            base = slash + 1;
        else
            base = normalized + 1;
        file = CreateAndOpenFile(base);
    }
    RWLock.writeUnlock();
    return file;
}
