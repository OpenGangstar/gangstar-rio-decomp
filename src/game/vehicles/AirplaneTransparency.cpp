// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "Airplane.h"

// This function is in its own file because retail expands the operators of intrusive_ptr here
// and calls them in Airplane::spinWheels.

// A transparent vehicle draws its body with another technique.
void Airplane::setTransparent(bool transparent, float alpha)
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
