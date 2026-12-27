// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
#include "../../src/game/rendering/CStreamTexture.h"

#define STREAM_TEXTURE_FILE \
    "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CStreamTexture.cpp"

void *CustomAlloc(size_t size, const char *file, int line, int tag);
inline void *operator new(size_t size, const char *file, int line, int tag)
{
    return CustomAlloc(size, file, line, tag);
}

namespace glitch {
namespace video {
class CTextureManager {
public:
    TexturePointer getTexture(const char *name, const char *alias);
};

class IVideoDriver {
public:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};
}
}

glitch::video::IVideoDriver *GetVideoDriver();

// Calls a function of the texture on another thread; the names are inferred.
struct LoadTexture {
    LoadTexture(CStreamTexture *texture) : texture(texture) {}
    CStreamTexture *texture;
};

class LoadThread {
public:
    LoadThread(const LoadTexture &task); // not named in retail (0x004a175c)
    virtual ~LoadThread();
    virtual void start();

private:
    int unknown_04[13];
};

// The names are inferred. Retail destroys both pointers at exit.
class ThreadPointer {
public:
    void reset(LoadThread *other)
    {
        if (other != thread) {
            delete thread;
            thread = other;
        }
    }
    LoadThread *operator->() const { return thread; }

private:
    LoadThread *thread;
};
static ThreadPointer s_loadThread;
static ThreadPointer s_reloadThread;

// NONMATCHING: 764 bytes, the right size; 100 words differ. Retail tests both ends of the string inline before it reserves
// the memory, and orders the stack slots of the four temporary allocators the other way round.
bool CStreamTexture::loadHighResMipmaps(bool)
{
    if (materials.size() == 0)
        return false;
    const String path(texturePath);
    highResTexture = GetVideoDriver()->textureManager->getTexture(("( highRes )" + path).c_str(), 0);
    if (!highResTexture.get()) {
        state = 0;
        const LoadTexture task(this);
        s_loadThread.reset(new (STREAM_TEXTURE_FILE, 971, 1) LoadThread(task));
        s_loadThread->start();
    } else if (hasLowResTextures && unknown_095 && state == 1) {
        state = 2;
        const LoadTexture task(this);
        s_reloadThread.reset(new (STREAM_TEXTURE_FILE, 963, 1) LoadThread(task));
        s_reloadThread->start();
    } else {
        state = 1;
    }
    return true;
}
