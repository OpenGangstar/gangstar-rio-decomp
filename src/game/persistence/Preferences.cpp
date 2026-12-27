// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// The small functions of Preferences, adapted from gangstar-mv-decomp
// src/game/persistence/Preferences.cpp.

class Persistence {
public:
    Persistence();
    virtual ~Persistence();

private:
    unsigned char unknown_04[4];
};

class FileStream {
public:
    FileStream(const char *path, int mode);
    ~FileStream();
    bool isOpen() const { return open; }

    static void Delete(const char *path, int mode);

private:
    unsigned char unknown_000[4];
    bool open;
    char unknown_005[1399];
};

extern bool g_devCheat;

class Preferences : public Persistence {
public:
    Preferences();
    virtual ~Preferences();

    static const char *GetDefaultFilename();
    void DeleteFile(const char *path);
    bool Exist(const char *path);
};

// Name inferred. Retail reads the pointer at run time, as for a constant that the
// compiler sees only after its use.
namespace {
extern const char *const defaultFilename;
}

Preferences::Preferences() {}
Preferences::~Preferences() {}

const char *Preferences::GetDefaultFilename() { return defaultFilename; }

void Preferences::DeleteFile(const char *path)
{
    if (g_devCheat)
        FileStream::Delete(path, 128);
}

bool Preferences::Exist(const char *path)
{
    FileStream file(path, 129);
    return file.isOpen();
}

namespace {
const char *const defaultFilename = "Gangstar3.preferences";
}
