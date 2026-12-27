// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The constructor, kept apart because it only needs a small part of the declarations of
// CStreamTextureManager.cpp. Partial layouts; member names are inferred.

extern "C" {
const unsigned char *glGetString(unsigned int name);
char *strstr(const char *text, const char *pattern);
int strcasecmp(const char *left, const char *right);
}

const char *AndroidGetDeviceModel();

extern bool gUseFixedDepthField;
extern int gUseAndroidProfile;

namespace glf {

enum MutexType { MUTEX_TYPE_0, MUTEX_TYPE_1 };

class Mutex {
public:
    explicit Mutex(MutexType type);
    ~Mutex();

private:
    int unknown_00[12];
};

}

namespace std {

struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;
};

template <typename T> class list {
public:
    list()
    {
        header.next = &header;
        header.previous = &header;
    }

private:
    _List_node_base header;
};

template <typename T> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

}

class CStreamTexture;
class MaterialPointer;

class CStreamTextureManager {
public:
    CStreamTextureManager();

private:
    typedef std::list<CStreamTexture *> TextureList;
    typedef std::list<MaterialPointer> MaterialList;
    typedef std::vector<CStreamTexture *> TextureVector;

    bool unknown_00;
    int unknown_04;
    bool unknown_08;
    glf::Mutex highResMutex;
    TextureList texturesToLoad;
    TextureList texturesToUnload;
    TextureList texturesToReload;
    glf::Mutex updatedMutex;
    TextureList updatedTextures;
    MaterialList materials;
    glf::Mutex texturesMutex;
    TextureVector textures;
    int unknown_d0;
};

// Differs from retail in 17 of 239 words, first at +0xc0: retail places the block that stores
// profile 4 directly before the return and the block for profile 5 behind the one for profile 7;
// here the two are exchanged, which also swaps the two registers of the array copies.
// Tried: early returns, else-if chains and inverted conditions for every test, loops with index,
// iterator, break, continue and flag, an inline search helper, explicit || lists, both array orders.
// Chooses the graphics profile from the model of the device and the name of the renderer.
CStreamTextureManager::CStreamTextureManager()
    : unknown_00(false),
      unknown_08(false),
      highResMutex(glf::MUTEX_TYPE_1),
      updatedMutex(glf::MUTEX_TYPE_1),
      texturesMutex(glf::MUTEX_TYPE_1)
{
    enum { GL_RENDERER = 0x1f01 };

    const char *renderer = reinterpret_cast<const char *>(glGetString(GL_RENDERER));
    const char *model = AndroidGetDeviceModel();
    if (strstr(model, "su660"))
        gUseFixedDepthField = true;
    unknown_d0 = 3;

    const char *profile0Models[] = { "sgh-i997", "gt-i9210", "sc-02c", "sgh-i777", "sgh-t989" };
    const char *profile4Models[] = { "xoom", "mz617", "mz601", "mz604" };
    for (unsigned int i = 0; i < sizeof(profile4Models) / sizeof(profile4Models[0]); ++i) {
        if (!strcasecmp(model, profile4Models[i])) {
            gUseAndroidProfile = 4;
            return;
        }
    }
    if (strcasecmp(model, "droid x2")) {
        const char *profile6Models[] = { "nexus s",  "shw-m200k", "shw-m200s", "lg-p990",  "lg-p999", "lg-su660",
                                         "gt-i8150", "shw-m110s", "shw-m190s", "lg-ms840", "st25i" };
        for (unsigned int i = 0; i < sizeof(profile6Models) / sizeof(profile6Models[0]); ++i) {
            if (!strcasecmp(model, profile6Models[i])) {
                gUseAndroidProfile = 6;
                return;
            }
        }
        if (!strcasecmp(renderer, "Mali-400 MP") || !strcasecmp(renderer, "Adreno (TM) 320")) {
            if (strcasecmp(model, "gt-p6810"))
                gUseAndroidProfile = 1;
            else
                gUseAndroidProfile = 2;
        } else if (!strcasecmp(renderer, "NVIDIA Tegra 3")) {
            gUseAndroidProfile = 7;
        } else if (!strcasecmp(model, "sph-d710")) {
            gUseAndroidProfile = 1;
        } else {
            for (unsigned int i = 0; i < sizeof(profile0Models) / sizeof(profile0Models[0]); ++i) {
                if (!strcasecmp(model, profile0Models[i])) {
                    gUseAndroidProfile = 0;
                    return;
                }
            }
            if (!strcasecmp(renderer, "Adreno 200") || !strcasecmp(renderer, "Adreno (TM) 200")
                || !strcasecmp(renderer, "Adreno (TM) 205") || !strcasecmp(renderer, "Adreno 205"))
                gUseAndroidProfile = 6;
        }
    } else {
        gUseAndroidProfile = 5;
    }
}
