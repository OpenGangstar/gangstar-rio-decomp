// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Members without a known name are called unknown. The names of the two members of PhonePerf are inferred from use.
extern "C" char *strstr(const char *text, const char *part);
void GlitchFree(void *memory);
void operator delete(void *memory);

namespace std {
template <class T> struct char_traits;
template <class T> class allocator;

// The part of the libstdc++ string used here: the length is stored before the text.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;
    };

public:
    unsigned int size() const { return reinterpret_cast<const _Rep *>(data)[-1].length; }
    const T *c_str() const { return data; }

private:
    T *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

template <class T> class vector {
public:
    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};
}

namespace glf {
class ReadWriteMutexLock {
public:
    ~ReadWriteMutexLock();

private:
    unsigned char unknown_00[4];
};
}

struct TextureInfo {
    std::string name;
    int droppedMipmaps;
};

struct PhonePerf {
    unsigned char unknown_00[240];
    std::vector<TextureInfo> textures;
    int droppedMipmaps;
};

extern PhonePerf *gPhonePerf;

namespace glitch {
namespace video {
class CTextureMemoryPoolManager;

class ITexture {
public:
    virtual ~ITexture();

    int referenceCount;
    unsigned char unknown_08[4];
    const char *name;
    unsigned char unknown_10[8];
    int width;
    int height;
    unsigned char unknown_20[27];
    unsigned char mipmapCount;
};

struct SPolicyBuffer {
    ~SPolicyBuffer()
    {
        if (memory)
            GlitchFree(memory);
    }

    void *memory;
};

struct SPolicyData {
    SPolicyBuffer buffer;
    unsigned char unknown_04[20];
    glf::ReadWriteMutexLock lock;
};

// Return types are not part of the names: void stands where the type is unknown.
class ITexturePolicy {
public:
    virtual ~ITexturePolicy() {}
    virtual void getMipmapCountToSkip(const ITexture *texture) const = 0;
    virtual bool useOnlySmallSubstitute(const ITexture *texture) const = 0;
    virtual void addToStreamingQueueOnLoad(const ITexture *texture) const = 0;
    virtual bool useTextureStreaming(const ITexture *texture) const = 0;
    virtual int getMipmapCountForSubstitute(const ITexture *texture) const = 0;
    virtual void getMipmapNumberForSubstitute(const ITexture *texture) const;
    virtual void customSubstitute(const ITexture *texture) const = 0;
    virtual void add(ITexture *texture) = 0;
    virtual void remove(ITexture *texture) = 0;
    virtual void touch(ITexture *texture) = 0;
    virtual void clearSpace(unsigned int size) = 0;
};

class CDefaultTexturePolicy : public ITexturePolicy {
public:
    explicit CDefaultTexturePolicy(CTextureMemoryPoolManager *manager);
    virtual ~CDefaultTexturePolicy() { delete data; }
    virtual void getMipmapCountToSkip(const ITexture *texture) const;
    virtual bool useOnlySmallSubstitute(const ITexture *texture) const;
    virtual void addToStreamingQueueOnLoad(const ITexture *texture) const;
    virtual bool useTextureStreaming(const ITexture *texture) const;
    virtual int getMipmapCountForSubstitute(const ITexture *texture) const;
    virtual void customSubstitute(const ITexture *texture) const;
    virtual void add(ITexture *texture);
    virtual void remove(ITexture *texture);
    virtual void touch(ITexture *texture);
    virtual void clearSpace(unsigned int size);

protected:
    SPolicyData *data;
};
}
}

extern const glitch::video::ITexture *gLastTex;
extern TextureInfo *gLastTexInfo;

class CustomTexturePolicy : public glitch::video::CDefaultTexturePolicy {
public:
    explicit CustomTexturePolicy(glitch::video::CTextureMemoryPoolManager *manager);
    virtual ~CustomTexturePolicy();
    virtual bool useTextureStreaming(const glitch::video::ITexture *texture) const;
    virtual bool useOnlySmallSubstitute(const glitch::video::ITexture *texture) const;
    virtual int getMipmapCountForSubstitute(const glitch::video::ITexture *texture) const;
};

CustomTexturePolicy::CustomTexturePolicy(glitch::video::CTextureMemoryPoolManager *manager)
    : CDefaultTexturePolicy(manager)
{
}

bool CustomTexturePolicy::useTextureStreaming(const glitch::video::ITexture *) const { return false; }

bool CustomTexturePolicy::useOnlySmallSubstitute(const glitch::video::ITexture *texture) const
{
    PhonePerf *const performance = gPhonePerf;
    gLastTex = 0;
    gLastTexInfo = 0;
    const char *const name = texture->name;
    for (int i = 0; i < performance->textures.size(); ++i) {
        TextureInfo &info = performance->textures[i];
        if (info.name.size() && strstr(name, info.name.c_str())) {
            gLastTex = texture;
            gLastTexInfo = &info;
            if (info.droppedMipmaps == 0)
                return false;
            return texture->mipmapCount > 1;
        }
    }
    if (strstr(name, "splash") || performance->droppedMipmaps == 0)
        return false;
    return texture->mipmapCount > 1;
}

int CustomTexturePolicy::getMipmapCountForSubstitute(const glitch::video::ITexture *texture) const
{
    int levels = 0;
    for (int size = texture->width < texture->height ? texture->width : texture->height; size; size >>= 1)
        ++levels;
    const int mipmapCount = texture->mipmapCount;
    if (gLastTex == texture)
        return mipmapCount - gLastTexInfo->droppedMipmaps;
    return mipmapCount - gPhonePerf->droppedMipmaps;
}

CustomTexturePolicy::~CustomTexturePolicy() {}
