// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector

extern "C" char *strcpy(char *destination, const char *source);
extern "C" int strcmp(const char *first, const char *second);
extern "C" unsigned int strlen(const char *text);
extern "C" char *strstr(const char *text, const char *part);
extern "C" int sprintf(char *destination, const char *format, ...);

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
void operator delete(void *memory) throw();

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace glf {

class IOStream {
public:
    IOStream();
    virtual ~IOStream();

private:
    unsigned char unknown_04[28];
};

}

class MyIoStream : public glf::IOStream {
public:
    MyIoStream() : file(0) {}
    virtual ~MyIoStream();
    bool Open(const char *name, const char *mode);

private:
    void *file;
};

namespace gameswf {

int Strcpy_s(char *destination, unsigned int size, const char *source);

// Short texts live in the object; a size byte of -1 marks one on the heap.
class String {
public:
    const char *c_str() const { return size == -1 ? heap.text : &size + 1; }
    char *data() { return size == -1 ? heap.text : &size + 1; }
    int length() const { return size == -1 ? heap.size - 1 : size - 1; }
    void resize(int length);

    String &operator=(const char *text)
    {
        resize(strlen(text));
        Strcpy_s(data(), length() + 1, text);
        hash = -1;
        return *this;
    }

private:
    union {
        char size;
        struct {
            int unknown_00;
            int size;
            int capacity;
            char *text;
        } heap;
    };
    int hash : 24;
    int unknown_13 : 8;
};

struct FontDescriptor {
    String name;
};

struct FontInfos {
    String file;
    bool found; // name inferred
};

struct TextureInfos;

// Names and parameters of the virtual functions come from retail's vtables; their return types are inferred.
class HostInterface {
public:
    virtual ~HostInterface() {}
    virtual bool getFont(const FontDescriptor &descriptor, FontInfos &infos);
    virtual bool getTexture(const char *name, TextureInfos &infos);
    virtual glf::IOStream *getFile(const char *name, const char *mode);
    virtual void logMessage(bool error, const char *message); // The name of the first parameter is a guess.
};

}

class FileSystemBase {
public:
    virtual ~FileSystemBase();
    virtual const char *getRootPath() const; // return type inferred
    virtual const char *getResourcesPath() const; // return type inferred

    static FileSystemBase *s_fileSystemBase;
};

class StringManager {
public:
    const char *getFontName() const;
    static bool isAsian(int language);
    static bool isRussian(int language);
    static bool isJapanese(int language);
    static bool isChinese(int language);
    static bool isKorean(int language);

    unsigned char unknown_00[28];
    int language;
};

class InGameAppStore {
public:
    int ReturnAppStoreLanguageIfPossible();
};

class Application {
public:
    static Application *s_application;

unsigned char unknown_00[97000];
StringManager *strings;;
unsigned char unknown_17aec[16];
InGameAppStore *store;;
};

char *StrToLower(char *text);

class MyHostInterface : public gameswf::HostInterface {
public:
    __attribute__((used)) virtual ~MyHostInterface() {}
    virtual glf::IOStream *getFile(const char *name, const char *mode);
    virtual bool getFont(const gameswf::FontDescriptor &descriptor, gameswf::FontInfos &infos);
    virtual bool getTexture(const char *name, gameswf::TextureInfos &infos);
};

bool MyHostInterface::getFont(const gameswf::FontDescriptor &descriptor, gameswf::FontInfos &infos)
{
    char name[256];
    char path[256];
    strcpy(name, descriptor.name.c_str());
    const char *root = FileSystemBase::s_fileSystemBase->getResourcesPath();
    sprintf(path, "%s%s.ttf", root, StrToLower(name));
    infos.found = true;

    StringManager *strings = Application::s_application->strings;
    const char *font = strings->getFontName();
    if (!StringManager::isAsian(strings->language) && !StringManager::isRussian(strings->language)) {
        if (strcmp(name, "underwood champion") == 0)
            font = "font_cinematic.ttf";
        else
            font = strings->getFontName();
    }
    if (strcmp(name, "lgm unifont") == 0 || strcmp(name, "gnu unifont") == 0) {
        int language;
        if (Application::s_application->store)
            language = Application::s_application->store->ReturnAppStoreLanguageIfPossible();
        else
            language = strings->language;
        if (StringManager::isJapanese(language))
            font = "font_japanese.ttf";
        else if (StringManager::isChinese(language))
            font = "font_chinese.ttf";
        else if (StringManager::isKorean(language))
            font = "font_korean.ttf";
        else if (StringManager::isRussian(language))
            font = "font_russian.ttf";
        else
            font = "fontall.ttf";
    }
    sprintf(path, "%s%s", root, font);
    infos.file = path;
    return true;
}

glf::IOStream *MyHostInterface::getFile(const char *name, const char *mode)
{
    char path[256];
    strcpy(path, name);
    char *extension = strstr(path, ".swf");
    if (extension)
        strcpy(extension, ".abc");
    MyIoStream *stream =
        new ("../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp", 355, 1) MyIoStream();
    stream->Open(path, mode);
    return stream;
}
