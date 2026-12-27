// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=64
//
// Vehicle::setTransparent switches the materials of the vehicle, its interior and its turret between
// opaque and blended shader techniques, and then sets their alpha.
//
// Does not match yet: 2812 bytes, retail 2820. Retail moves the turret pointer to another register
// around the two material loops (two instructions), numbers the spill slots differently and places
// the failed assertion for the renderer in the first loop two blocks earlier. The other
// instructions are equal. The limits are fitted: one ~intrusive_ptr<CMaterial> stays a call.

#define VEHICLE_INLINES_MATERIAL_RELEASE
#define VEHICLE_TESTS_POINTERS
#include "../../src/game/vehicles/Vehicle.h"

extern "C" int strcmp(const char *left, const char *right);

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;
}

namespace boost {
template <> intrusive_ptr<glitch::video::CMaterial> &intrusive_ptr<glitch::video::CMaterial>::operator=(const intrusive_ptr &other);
}

typedef glitch::video::detail::IMaterialParameters<
    glitch::video::CMaterial, glitch::ISharedMemoryBlockHeader<glitch::video::CMaterial> > MaterialParameters;

void Vehicle::setTransparent(bool transparent, float alpha)
{
    const char *technique;
    const char *interiorTechnique;
    const char *bodyTechnique;
    if (transparent) {
        alpha = clamp(alpha, 0.0f, 1.0f);
        technique = "L1_----_Al_----_----_----_Dm";
        interiorTechnique = "InteriorFade";
        bodyTechnique = "BodyFade";
    } else {
        alpha = 1.0f;
        technique = "L1_----_----_----_----_----_----";
        interiorTechnique = "Interior";
        bodyTechnique = "Body";
    }
    glitch::collada::CSceneNode *const node = static_cast<glitch::collada::CSceneNode *>(sceneNode.get());
    glitch::collada::CSceneNode *const turret =
        turretWeapon ? static_cast<glitch::collada::CSceneNode *>(turretWeapon->sceneNode.get()) : 0;

    if (isTransparent != transparent) {
        for (int i = 0; i < node->getMaterialCount(); ++i) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(i);
            if (material && strcmp(material->getName(), "shadows") != 0
                && strcmp(material->getName(), "shadows_alpha") != 0) {
                const unsigned char id = material->renderer->getTechniqueID(technique);
                if (id != 255)
                    material->technique = id;
            }
        }
        if (unknown_568) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = unknown_568->getMaterial(0);
            if (material) {
                unsigned char id = material->renderer->getTechniqueID(bodyTechnique);
                if (id != 255) {
                    if (!gPhonePerf->unknown_109)
                        id += 6;
                    material->technique = id;
                }
            }
        }
        if (interior) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = interior->getParent()->getMaterial(0);
            if (material) {
                unsigned char id = material->renderer->getTechniqueID(interiorTechnique);
                if (id != 255) {
                    if (!gPhonePerf->unknown_109)
                        id += 6;
                    material->technique = id;
                }
            }
        }
        if (turret) {
            glitch::collada::CRootSceneNode *const root = reinterpret_cast<glitch::collada::CRootSceneNode *>(turret);
            boost::intrusive_ptr<glitch::video::CMaterial> material = root->getMaterial("car_texture", 0);
            if (!material)
                material = root->getMaterial("guns", 0);
            if (material) {
                unsigned char id = material->renderer->getTechniqueID(bodyTechnique);
                if (id != 255) {
                    material->technique = id;
                } else {
                    id = material->renderer->getTechniqueID(technique);
                    if (id != 255)
                        material->technique = id;
                }
            }
        }
        isTransparent = transparent;
    }
    if (node) {
        for (int i = 0; i < node->getMaterialCount(); ++i) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(i);
            if (material) {
                const unsigned short id = material->renderer->getParameterID("Object_Alpha", 0);
                if (id != 0xffff)
                    reinterpret_cast<MaterialParameters *>(material.operator->())->setParameter<float>(id, 0, alpha);
            }
        }
    }
    if (turret) {
        for (int i = 0; i < turret->getMaterialCount(); ++i) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = turret->getMaterial(i);
            if (material) {
                const unsigned short id = material->renderer->getParameterID("Object_Alpha", 0);
                if (id != 0xffff)
                    reinterpret_cast<MaterialParameters *>(material.operator->())->setParameter<float>(id, 0, alpha);
            }
        }
    }
}
