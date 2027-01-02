// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it CStreamTexture::attachMaterial() has 340 bytes in place of 344.
// Retail inlined the list search without the early inlining pass; the other functions of the class need that pass.
#include "CStreamTexture.h"

// The name is inferred.
static inline List<MaterialSlot>::iterator findSlot(List<MaterialSlot>::iterator first, List<MaterialSlot>::iterator last,
                                                    const MaterialSlot &slot)
{
    for (; first != last; ++first) {
        if (first->material.get() == slot.material.get() && first->parameter == slot.parameter)
            return first;
    }
    return last;
}

void CStreamTexture::attachMaterial(MaterialPointer material, unsigned char parameter)
{
    MutexLock lock(mutex);
    MaterialSlot slot(material, parameter);
    TexturePointer texture;
    material->getParameter(parameter, 0, texture);
    List<MaterialSlot>::iterator found = findSlot(materials.begin(), materials.end(), slot);
    if (found == materials.end())
        materials.push_back(slot);
}
