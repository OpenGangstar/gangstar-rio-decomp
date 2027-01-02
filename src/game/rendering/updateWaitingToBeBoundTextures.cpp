// FLAGS: -O2 -ftree-vectorize -fgcse-after-reload -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=640
// The flags are fitted and only the matching bytes support them: with -O3 GCC keeps the ends of the list in registers over the loop test, which
// retail reads again. The limit of 640 (630 to 652 give the same code) stands for the size of the original file.
#define GAME_COPY_TWO_ITERATORS
#define GAME_VECTOR_FILL
#define GAME_VECTOR_FILL_INLINE
#define __uninitialized_copy_a __uninitialized_move_a
#include "../core/LibraryContainers.h"

namespace glitch {
class IReferenceCountedBase {
public:
    mutable int volatile referenceCount;
};

// Not named in retail.
int atomicAdd(int volatile *value, int amount);
int atomicSubtract(int volatile *value, int amount); // The count that is left.

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object)
{
    atomicAdd(&object->referenceCount, 1);
}

namespace video {
class ITexture;
void intrusive_ptr_release(const ITexture *texture);
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    T *get() const { return px; }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }

private:
    T *px;
};
// Stand-ins: retail calls its own copies of these two in the rare blocks.
extern template intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(const intrusive_ptr &);
extern template intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace glitch {
namespace video {
// Partial layout.
class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    // Name inferred. Compared with the mask, not with 0: GCC estimates the two differently.
    bool hasFlags(unsigned int mask) const { return (unknown_38 & mask) == mask; }
    // Name inferred. Stand-in: "used" keeps GCC from expanding it before it estimates the branches.
    __attribute__((used)) bool isBound() const { return hasFlags(8) && !(unknown_36 & 2); }
    // Name inferred. Fitted: written with an early return, which GCC estimates at 39 percent instead of 20.
    bool isLast() const
    {
        if (referenceCount != 1)
            return false;
        return true;
    }
    void removeFromTextureManager() const;

    unsigned char unknown_08[0x2e];
    unsigned short unknown_36; // Flags; the meaning of bit 1 is unknown.
    unsigned char unknown_38;  // Flags; bit 3 seems to mark a bound texture.
    unsigned char unknown_39[0x17];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (atomicSubtract(&texture->referenceCount, 1) != 0) {
        if (texture->isLast()) {
            boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
            texture->removeFromTextureManager();
        }
    } else {
        delete texture;
    }
}
}
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

class CStreamTexture;

class MemoryMappedFileRead {
public:
    void close();
};

template <class A, class B, class C>
struct tuple3 {
    tuple3() : first(), second(), third() {}
    A first;
    B second;
    C third;
};

typedef tuple3<CStreamTexture *, MemoryMappedFileRead *, boost::intrusive_ptr<glitch::video::ITexture> > WaitingTexture;
typedef std::vector<WaitingTexture, GameAllocator<WaitingTexture> > WaitingTextureList;

// Stand-ins. _M_fill_insert() has to be expanded late: its throw is then no exit of the loop below. The other one only avoids a second copy.
extern template void std::vector<WaitingTexture, GameAllocator<WaitingTexture> >::_M_fill_insert(iterator, size_t, const WaitingTexture &);
extern template WaitingTexture *std::__uninitialized_move_a<WaitingTexture *, WaitingTexture *, GameAllocator<WaitingTexture> >(
    WaitingTexture *, WaitingTexture *, WaitingTexture *, GameAllocator<WaitingTexture> &);

extern WaitingTextureList gTexturesToCheckIfBinded;
extern glf::Mutex gTexturesToCheckMutex __attribute__((visibility("hidden"))); // Not named in retail; at 0x101f99c.

// Closes the source files of the textures that have been bound, and forgets those textures.
void updateWaitingToBeBoundTextures()
{
    gTexturesToCheckMutex.Lock();
    for (int i = 0; i < gTexturesToCheckIfBinded.size(); ++i) {
        WaitingTexture &waiting = gTexturesToCheckIfBinded[i];
        const glitch::video::ITexture *texture = waiting.third.get();
        if (!texture || texture->isBound()) {
            if (waiting.second)
                waiting.second->close();
            waiting.third = 0;
            gTexturesToCheckIfBinded[i] = gTexturesToCheckIfBinded[gTexturesToCheckIfBinded.size() - 1];
            gTexturesToCheckIfBinded.resize(gTexturesToCheckIfBinded.size() - 1);
            --i;
        }
    }
    gTexturesToCheckMutex.Unlock();
}
