// FLAGS: -O3 -fno-strict-aliasing
namespace glitch {
namespace io {

class IFileSystem {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    // Flag meanings are inferred from Irrlicht's IFileSystem::addZipFileArchive.
    virtual bool addZipFileArchive(const char *filename, bool ignoreCase, bool ignorePaths, bool unknown);
};

}
}

extern const char *gPackFilenames[];

void AddZipFileArchives(glitch::io::IFileSystem *fileSystem)
{
    fileSystem->addZipFileArchive(gPackFilenames[0], true, false, true);
}
