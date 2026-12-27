// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CStreamTexture.h"

// The unused result of setAlphaTexture() decides the order of the argument moves of its first call.
void CStreamTexture::updateLowResTexture(int index)
{
    if (!hasLowResTextures)
        return;
    lowResTexture = lowResTextures[index];
    lowResTexture->setAlphaTexture(TexturePointer(lowResTextures[previous(index)].get()), 0);
    if (highResTexture.get())
        highResTexture.get()->setAlphaTexture(TexturePointer(lowResTextures[previous(index)].get()), 0);
}
