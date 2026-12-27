// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Does not match yet: 42 words, because the assignment block is not moved behind the loop.
//
// Vehicle::setShaderTechniques switches the car materials between two sets of shader techniques.

#define VEHICLE_INLINES_MATERIAL_RELEASE
#include "../../src/game/vehicles/Vehicle.h"

extern "C" char *strstr(const char *text, const char *part);

void Vehicle::setShaderTechniques(bool high)
{
    unknown_1ab = high;
    const int offset = high ? -6 : 6;
    enableSkinning(false);
    glitch::collada::CSceneNode *const node = static_cast<glitch::collada::CSceneNode *>(sceneNode.get());
    for (int i = 0; i < node->getMaterialCount(); ++i) {
        boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(i);
        if (material.get() && strstr(material->renderer->name, "CarShader")) {
            const unsigned char technique = material->technique;
            if (technique != 255 && ((high && technique > 5) || (!high && technique <= 5)))
                material->technique = technique + offset;
        }
    }
}
