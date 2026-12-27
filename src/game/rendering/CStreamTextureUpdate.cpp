// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CStreamTexture.h"

// Retail calls this constructor in update().
namespace boost {
template <> intrusive_ptr<glitch::video::ITexture>::intrusive_ptr(glitch::video::ITexture *object);
}

typedef List<MaterialSlot>::iterator SlotIterator;

// Both functions also have a separate copy in retail's object file. Because of that the compiler
// expands them late, which decides where the assertion and the call of setParameter() go.
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template void List<MaterialSlot>::remove(const MaterialSlot &);

// Sets the texture of a material that is still in use. The name is inferred.
static inline bool updateSlot(CStreamTextureManager *manager, MaterialSlot &slot, TexturePointer &texture)
{
    if (manager->HasMaterialReference(slot.material.get())) {
        slot.material->setParameter(slot.parameter, 0, texture);
        return true;
    }
    return false;
}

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
    ListNode *node = materials.begin().node;
    CStreamTextureManager *manager = CStreamTextureManager::Get();
    while (node != materials.end().node) {
        SlotIterator unused = node;
        if (updateSlot(manager, *SlotIterator(node), lowResTexture))
            unused = materials.end();
        node = node->next;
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
