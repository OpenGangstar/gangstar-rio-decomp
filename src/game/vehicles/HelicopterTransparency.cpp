// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Apart from Helicopter.cpp because retail expands operator-> here and calls it in Helicopter::spinWheels.
#include "Helicopter.h"

// A transparent vehicle draws its body with another technique.
// A transparent vehicle draws its body with another technique.
void Helicopter::setTransparent(bool transparent, float alpha)
{
    const char *technique;
    if (transparent) {
        if (alpha > 1.0f) {
            alpha = 1.0f;
            technique = "BodyFade";
        } else if (alpha < 0.0f) {
            alpha = 0.0f;
            technique = "BodyFade";
        } else {
            technique = "BodyFade";
        }
    } else {
        alpha = 1.0f;
        technique = "Body";
    }
    if (isTransparent != transparent) {
        boost::intrusive_ptr<glitch::video::CMaterial> material =
            reinterpret_cast<glitch::collada::CRootSceneNode *>(sceneNode.get())
                ->getMaterial("car_texture_alpha", GetVideoDriver());
        if (material.get()) {
            unsigned char id = material.get()->renderer->getTechniqueID(technique);
            if (id != 255) {
                if (!gPhonePerf->unknown_109)
                    id += 6;
                material->technique = id;
            }
        }
    }
    GS3DStuff::SetAlpha(sceneNode.get(), "car_texture_alpha", alpha);
    Vehicle::setTransparent(transparent, alpha);
}
