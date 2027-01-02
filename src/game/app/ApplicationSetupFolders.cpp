// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
//
// Application::SetupFolders: chooses the screen profile and the resource folders. Member names are inferred
// from use; unknown_ members and virtual functions are named after their offset.

extern "C" {
void __assert2(const char *file, int line, const char *function, const char *condition);
char *strstr(const char *text, const char *part);
int chdir(const char *path);
}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    int m_references;
};

namespace core {

template <class T>
struct rect {
    T getWidth() const { return right - left; }
    T getHeight() const { return bottom - top; }

    T left;
    T top;
    T right;
    T bottom;
};

}

namespace video {

class IRenderTarget : public IReferenceCounted {
public:
    const core::rect<int> &getViewport() const { return m_viewport; }

private:
    int unknown_08[3];
    core::rect<int> m_viewport;
};

class IVideoDriver : public IReferenceCounted {
public:
    const boost::intrusive_ptr<IRenderTarget> &getCurrentRenderTarget() const { return m_renderTargetsEnd[-1]; }

private:
    unsigned char unknown_008[172];
    boost::intrusive_ptr<IRenderTarget> *m_renderTargetsEnd;
};

}

namespace io {

class IFileSystem : public IReferenceCounted {
public:
    virtual void unknown_v008(); virtual void unknown_v00c(); virtual void unknown_v010();
    virtual void unknown_v014(); virtual void unknown_v018(); virtual void unknown_v01c();
    virtual void unknown_v020(); virtual void unknown_v024(); virtual void unknown_v028();
    virtual void unknown_v02c(); virtual void unknown_v030();
    virtual bool changeWorkingDirectoryTo(const char *path);
};

}

class IDevice : public IReferenceCounted {
public:
    video::IVideoDriver *getVideoDriver() const { return m_videoDriver; }
    io::IFileSystem *getFileSystem() const { return m_fileSystem; }

private:
    video::IVideoDriver *m_videoDriver;
    unsigned char unknown_0c[32];
    io::IFileSystem *m_fileSystem;
};

}

namespace glf {

namespace ios {
enum openflag { OPEN_2048 = 2048 };
}

namespace fs {
bool ResolvePath(const char *path, ios::openflag flags, char *result, unsigned int size);
}

int VJoinPath(char *path, unsigned int size, unsigned int count, ...);

class App {
public:
    virtual ~App();

private:
    unsigned char unknown_00004[96916];
};

class Console {
public:
    static void Println(const char *format, ...);
};

}

class FileSystemBase {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual const char *getRootPath();

    static FileSystemBase *s_fileSystemBase;
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    int getTextureFormat() const { return m_textureFormat; }

private:
    unsigned char unknown_00[208];
    int m_textureFormat;
};

// The owner of the archives. Its class is unknown.
class ArchiveManager {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c(); virtual void unknown_v070(); virtual void unknown_v074();
    virtual void unknown_v078();
    virtual bool addArchive(const char *name, bool ignoreCase, bool ignorePaths);
};

struct PhonePerf {
    unsigned char unknown_000[267];
    bool unknown_10b;
    unsigned char unknown_10c[4];
    bool useZipArchives;
};

// Emitting this member on its own delays its inlining, which gives the block order of retail.
// Stand-in for uses elsewhere in the retail file: without it Application::SetupFolders has 2864 bytes in place of 2912.
template glitch::video::IRenderTarget *boost::intrusive_ptr<glitch::video::IRenderTarget>::operator->() const;
extern int g_myScreenHeight;
extern bool gIsIPad3;
extern float gIPad3Scale;
extern bool gIsIPhone5;
extern bool gUseZip;
extern int s_useTexFormat;
extern PhonePerf *gPhonePerf;

const char *AndroidGetDeviceModel();
const char *getAndroidObbFileName(const char *name);
const char *getAndroidObbPatchFileName(const char *name);
bool LoadPerfProfiles(const char *path);
void ChoosePerfProfile(int profile);
void LoadRescaleForIPhone5Data();
void AddZipFileArchives(glitch::io::IFileSystem *fileSystem);

// Unnamed in retail, at 0x391058; the name and the meaning of the parameters are inferred. Returns the
// number of folders added so far.
int addResourceFolders(glitch::io::IFileSystem *fileSystem, int count, const char *folder, const char *profile,
                       bool unknown);

class Application : public glf::App {
public:
    void SetupFolders(const boost::intrusive_ptr<glitch::IDevice> &device);

    static Application *s_application;

private:
    unsigned char unknown_17a98[52];
    ArchiveManager *m_archives;
};

void Application::SetupFolders(const boost::intrusive_ptr<glitch::IDevice> &device)
{
    char workingDirectory[512];
    char path[512];
    glf::fs::ResolvePath(".", glf::ios::OPEN_2048, workingDirectory, sizeof(workingDirectory));
    chdir(workingDirectory);
    const char *root = FileSystemBase::s_fileSystemBase->getRootPath();
    device->getFileSystem()->changeWorkingDirectoryTo(root);

    int width = device->getVideoDriver()->getCurrentRenderTarget()->getViewport().getWidth();
    int height = device->getVideoDriver()->getCurrentRenderTarget()->getViewport().getHeight();
    g_myScreenHeight = height;
    if (width < height) {
        const int swapped = width;
        width = height;
        height = swapped;
    }
    const float ratio = width / height;

    const char *profile;
    // The order of the cases follows from the order of the string literals in retail.
    switch (width) {
    case 432:
        profile = "androidWQVGA432";
        break;
    case 854:
        profile = "androidWVGA854";
        break;
    case 400:
        profile = "androidWQVGA400";
        break;
    case 320:
        profile = "androidQVGA";
        break;
    case 1280:
        profile = "androidWXGA";
        break;
    case 1443:
        gIPad3Scale = 1.41f;
        gIsIPad3 = true;
        // Falls through.
    case 1024:
        if (height == 552)
            profile = "i705";
        else
            profile = "ipad";
        break;
    case 1794:
    case 1920:
    case 2220:
    case 2246:
    case 2400:
    case 2560:
    case 2672:
    case 2678:
    case 2880:
        if (strstr(AndroidGetDeviceModel(), "tf700t"))
            profile = "ipad";
        else
            profile = "nexus10";
        if (width == 1920 || strstr(AndroidGetDeviceModel(), "htc6435lvw")
            || strstr(AndroidGetDeviceModel(), "htl21"))
            profile = "DroidDNA";
        if (strstr(AndroidGetDeviceModel(), "me302c") || strstr(AndroidGetDeviceModel(), "lenovo k900_row"))
            profile = "nexus10";
        break;
    case 2048:
        gIsIPad3 = true;
        gIPad3Scale = 2.0f;
        profile = "ipad";
        break;
    case 960:
    case 1136:
        if (height < 550)
            profile = "androidWVGA540";
        else
            profile = "iphone4";
        break;
    case 800:
        if (strstr(AndroidGetDeviceModel(), "htc desire x") || strstr(AndroidGetDeviceModel(), "htc desire sv"))
            profile = "iphone4";
        else
            profile = "androidWVGA854";
        break;
    case 480:
        profile = "androidQVGA480";
        break;
    default:
        if (width >= 1794 && ratio >= 1.85f)
            profile = "nexus10";
        else
            profile = "iphone4";
        break;
    }
    if (height == 540 && width > 854 && width < 960)
        profile = "androidWVGA540";
    glf::Console::Println("screen width,height %d,%d\n", width, height);
    glf::Console::Println("profile name %s\n", profile);

    glitch::io::IFileSystem *fileSystem = device->getFileSystem();
    s_useTexFormat = CStreamTextureManager::Get()->getTextureFormat();
    const char *packFolder = 0;
    switch (CStreamTextureManager::Get()->getTextureFormat()) {
    case 0: {
        const char *patch = getAndroidObbPatchFileName("Gangstar3PVR_patch.obb");
        s_application->m_archives->addArchive(patch, true, false);
        s_application->m_archives->addArchive("_packRes.obb", true, false);
        s_application->m_archives->addArchive("_packPC.obb", true, false);
        packFolder = "_packPc";
        break;
    }
    case 1: {
        const char *archive = getAndroidObbFileName("Gangstar3PVR.obb");
        const char *patch = getAndroidObbPatchFileName("Gangstar3PVR_patch.obb");
        s_application->m_archives->addArchive(patch, true, false);
        s_application->m_archives->addArchive(archive, true, false);
        packFolder = "_packIos";
        break;
    }
    case 2: {
        const char *archive = getAndroidObbFileName("Gangstar3ETC.obb");
        s_application->m_archives->addArchive(archive, true, false);
        packFolder = "_packEtc";
        break;
    }
    case 3: {
        const char *patch = getAndroidObbPatchFileName("Gangstar3ETC_patch.obb");
        const char *archive = getAndroidObbFileName("Gangstar3ETC.obb");
        s_application->m_archives->addArchive(patch, true, false);
        s_application->m_archives->addArchive(archive, true, false);
        packFolder = "_packEtc";
        break;
    }
    }

    const char *profiles = "_packRes/PhonePerformanceProfiles.gmap";
    if (!LoadPerfProfiles(profiles)) {
        glf::VJoinPath(path, sizeof(path), 2, ".", profiles);
        if (!LoadPerfProfiles(path)) {
            glf::VJoinPath(path, sizeof(path), 2, workingDirectory, profiles);
            if (!LoadPerfProfiles(path)) {
                glf::VJoinPath(path, sizeof(path), 2, "/sdcard/gameloft/games/GloftG4HM", profiles);
                LoadPerfProfiles(path);
            }
        }
    }
    ChoosePerfProfile(-1);
    const int count = addResourceFolders(fileSystem, 0, packFolder, profile, gPhonePerf->unknown_10b);
    addResourceFolders(fileSystem, count, "_packRes", profile, gPhonePerf->unknown_10b);
    if (gPhonePerf->useZipArchives && gUseZip)
        AddZipFileArchives(fileSystem);
    if (ratio >= 1.85f) {
        gIsIPhone5 = true;
        LoadRescaleForIPhone5Data();
    }
}
