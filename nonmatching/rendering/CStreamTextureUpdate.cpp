// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/rendering/CStreamTexture.h"

// Retail calls this constructor in update().
namespace boost {
template <> intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(glitch::video::ITexture *object);
}

// The part of libstdc++'s vector that updateMaterials() uses.
template <class T> class Vector {
public:
    Vector() : first(0), last(0), limit(0) {}
    ~Vector()
    {
        if (first)
            ::operator delete(first);
    }
    size_t size() const { return last - first; }
    T &operator[](size_t index) { return first[index]; }
    void push_back(const T &value)
    {
        if (limit != last) {
            ::new (static_cast<void *>(last)) T(value);
            ++last;
        } else {
            grow(value);
        }
    }

private:
    static T *copy(T *from, T *to, T *result)
    {
        for (; from != to; ++from, ++result)
            ::new (static_cast<void *>(result)) T(*from);
        return result;
    }
    size_t grownSize() const
    {
        const size_t largest = size_t(-1) / sizeof(T);
        const size_t length = size() != 0 ? 2 * size() : 1;
        if (length < size())
            return largest;
        return length < largest ? length : largest;
    }
    void grow(const T &value)
    {
        const size_t length = grownSize();
        const size_t before = last - first;
        T *storage = length != 0 ? static_cast<T *>(::operator new(length * sizeof(T))) : 0;
        ::new (static_cast<void *>(storage + before)) T(value);
        T *finish = copy(first, last, storage) + 1;
        if (first)
            ::operator delete(first);
        first = storage;
        last = finish;
        limit = storage + length;
    }

    T *first;
    T *last;
    T *limit;
};

typedef List<MaterialSlot>::iterator SlotIterator;

// Sets the texture of a material that is still in use. The name is inferred.
static inline bool updateSlot(CStreamTextureManager *manager, MaterialSlot &slot, TexturePointer &texture)
{
    if (manager->HasMaterialReference(slot.material.get())) {
        slot.material->setParameter(slot.parameter, 0, texture);
        return true;
    }
    return false;
}

// NONMATCHING: 1,012 bytes, retail has 1,020: registers, and retail places the call of setParameter() and the
// growth of the vector behind the loop. That size needs LIST_RELEASE_IN_LINE before the include, which makes
// update() longer than retail. This function has to stay in the file of update(): with two callers GCC inlines List::remove() late,
// and that keeps the pointer to the value in a register, as in retail.
void CStreamTexture::updateMaterials(TexturePointer &texture)
{
    MutexLock lock(mutex);
    Vector<SlotIterator> unused;
    SlotIterator slot = materials.begin();
    CStreamTextureManager *manager = CStreamTextureManager::Get();
    while (slot != materials.end()) {
        SlotIterator current = slot;
        switch (manager->HasMaterialReference(slot->material.get())) {
        case false:
            break;
        default:
            slot->material->setParameter(slot->parameter, 0, texture);
            current = materials.end();
            break;
        }
        ++slot;
        if (current != materials.end())
            unused.push_back(current);
    }
    if (unused.size() == materials.size()) {
        materials.clear();
    } else {
        for (unsigned int i = 0; i < unused.size(); ++i)
            materials.remove(*unused[i]);
    }
}

// NONMATCHING: retail has 660 bytes. Retail places the call of setParameter() behind the loop and swaps the
// operands of the following comparison; the rest is equal.
bool CStreamTexture::update()
{
    if (state != 1)
        return false;
    if (unknown_080) {
        updateMaterials(highResTexture);
        return true;
    }
    updateMaterials(lowResTexture);
    MutexLock lock(mutex);
    SlotIterator slot = materials.begin();
    CStreamTextureManager *manager = CStreamTextureManager::Get();
    while (slot != materials.end()) {
        SlotIterator unused = slot;
        if (updateSlot(manager, *slot, lowResTexture))
            unused = materials.end();
        ++slot;
        if (unused != materials.end())
            materials.remove(*unused);
    }
    if (glitch::video::ITexture *texture = highResTexture.get()) {
        CStreamTextureManager::Get()->memoryUsage -= memorySize;
        memorySize = 0;
        texture->setAlphaTexture(TexturePointer(0), 0);
        highResTexture = 0;
        alphaTexture = 0;
    }
    state = -1;
    return true;
}
