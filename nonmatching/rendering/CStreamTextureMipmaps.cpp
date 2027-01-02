// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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

// NONMATCHING: 764 bytes, the right size. One difference is left, in the inlined append(): retail puts the test of the
// reference count at 0x1a8, out of line, and here it stands before the test of the two ends of the string at 0xb4. Every
// other block, register and stack slot agrees.
// Nested ifs with the texture first gave the order of the branches, and the thread kept in a variable the shared call of
// start(). Tried for the rest: about 100 forms of append(), its tests and its helpers, the string class as in
// libstdc++, and -fno-early-inlining, which puts this test in its place but moves the test after it.
// Closest lead: with the length check of append() in a function of its own (_M_check_length() in libstdc++) that is marked
// "used", GCC expands it late, and the test at 0x1a8 stands in retail's place; then only the two ways of the branch at
// 0xc4 are exchanged. isDisjunct() with "if (...) return true; return false;" corrects that branch, but moves its cold
// block to the end. The header keeps the old form until both fit. All attempts for this function are used up.
// Round 14, six attempts in scratch copies; the code is unchanged, because the better form changes the shared header.
// GameAllocator needs a written constructor, as in CStreamTextureConstructor.cpp. With that alone the test at 0x1a8 stands in
// retail's place. With a written copy constructor too, get_allocator() for the allocator in the copy constructor and the
// destructor of the string, and the copy constructor marked "used", registers and stack slots are retail's again; together
// with the "used" length check only the two ways of the branch at 0xc4 are exchanged (15 words, 0xb8 to 0x1dc).
// Without "used" on the copy constructor and with isDisjunct() as "if (...) return true; return false;" the block order is
// retail's, but the frame has 4 bytes more and the registers differ (41 words). The form between these two is missing.
bool CStreamTexture::loadHighResMipmaps(bool)
{
    if (materials.size() == 0)
        return false;
    const String path(texturePath);
    highResTexture = GetVideoDriver()->textureManager->getTexture(("( highRes )" + path).c_str(), 0);
    if (highResTexture) {
        if (hasLowResTextures && unknown_095 && state == 1) {
            state = 2;
            const LoadTexture task(this);
            LoadThread *const thread = new (STREAM_TEXTURE_FILE, 963, 1) LoadThread(task);
            s_reloadThread.reset(thread);
            thread->start();
        } else {
            state = 1;
        }
    } else {
        state = 0;
        const LoadTexture task(this);
        LoadThread *const thread = new (STREAM_TEXTURE_FILE, 971, 1) LoadThread(task);
        s_loadThread.reset(thread);
        thread->start();
    }
    return true;
}
