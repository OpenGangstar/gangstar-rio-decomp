// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/rendering/CStreamTexture.h"

// NONMATCHING: 408 bytes, 16 of 102 words differ: registers of the material list loop.
CStreamTexture::~CStreamTexture() {}

// NONMATCHING: 276 bytes, 2 of 69 words differ: order of two argument moves.
void CStreamTexture::updateLowResTexture(int index)
{
    if (!hasLowResTextures)
        return;
    lowResTexture = lowResTextures[index];
    lowResTexture->setAlphaTexture(TexturePointer(lowResTextures[previous(index)].get()), 0);
    if (highResTexture.get())
        highResTexture.get()->setAlphaTexture(TexturePointer(lowResTextures[previous(index)].get()), 0);
}
