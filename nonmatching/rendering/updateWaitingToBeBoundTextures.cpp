// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=69
#define GAME_VECTOR_FILL
#define GAME_VECTOR_SIZE_CALLED
// Not matching: 1,788 bytes, retail 1,824. One copy constructor of the texture pointer seems to be a call in retail
// and is inlined here. Retail also places the test of unknown_36 after the loop, reloads the list for each size, and gives the stack slots other offsets.
// Round 9: six forms (unsigned index, negated test, no texture variable, while loop, i -= 1, explicit instance of the copy
// constructor). The instance is nearest in size (1,800 bytes) but 641 instructions differ, 638 before. Retail calls
// the copy constructor for the value that resize() inserts and frees; the stores before that call are its two other
// members.
// Round 10 (one attempt, 39 forms): "used" on ten small functions, alone and in pairs, with and without the two limits.
// Without the limits the size is 1,516 to 1,540 bytes, so they are still needed. "used" on isBound() is nearest (1,784
// bytes) in differing lines; "used" on the pointer's constructor from an object gives 1,812 bytes. Neither is adopted.
// The library moves the elements with this function; without rvalue references it only copies.
#define __uninitialized_copy_a __uninitialized_move_a
#include "../../src/game/core/LibraryContainers.h"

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
extern template intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(const intrusive_ptr &);
extern template intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace glitch {
namespace video {
// Partial layout.
class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    bool isBound() const { return (unknown_38 & 8) && !(unknown_36 & 2); } // Name inferred.
    void removeFromTextureManager() const;

    unsigned char unknown_08[0x2e];
    unsigned short unknown_36; // Flags; the meaning of bit 1 is unknown.
    unsigned char unknown_38;  // Flags; bit 3 seems to mark a bound texture.
    unsigned char unknown_39[0x17];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (atomicSubtract(&texture->referenceCount, 1) == 0) {
        delete texture;
    } else if (texture->referenceCount == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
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

extern template WaitingTexture *std::__uninitialized_move_a<WaitingTexture *, WaitingTexture, GameAllocator<WaitingTexture> >(
    WaitingTexture *, WaitingTexture *, WaitingTexture *, GameAllocator<WaitingTexture> &);

// The size of the list below. The compiler specialised it for that list, so that it takes no argument.
// Not named in retail (0x4a19c0); the name is inferred.
size_t getWaitingTextureCount() __attribute__((pure, visibility("hidden")));

namespace std {
template <>
inline size_t WaitingTextureList::size() const { return getWaitingTextureCount(); }
}

extern WaitingTextureList gTexturesToCheckIfBinded;
extern glf::Mutex gTexturesToCheckMutex __attribute__((visibility("hidden"))); // Not named in retail; at 0x101f99c.

// Closes the source files of the textures that have been bound, and forgets those textures.
void updateWaitingToBeBoundTextures()
{
    gTexturesToCheckMutex.Lock();
    for (int i = 0; i < gTexturesToCheckIfBinded.inlineSize(); ++i) {
        WaitingTexture &waiting = gTexturesToCheckIfBinded[i];
        const glitch::video::ITexture *texture = waiting.third.get();
        if (!texture || texture->isBound()) {
            if (waiting.second)
                waiting.second->close();
            waiting.third = 0;
            gTexturesToCheckIfBinded[i] = gTexturesToCheckIfBinded[gTexturesToCheckIfBinded.inlineSize() - 1];
            gTexturesToCheckIfBinded.resize(gTexturesToCheckIfBinded.inlineSize() - 1);
            --i;
        }
    }
    gTexturesToCheckMutex.Unlock();
}
