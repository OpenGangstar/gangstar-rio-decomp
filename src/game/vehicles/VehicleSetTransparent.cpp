// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::setTransparent switches the materials of the vehicle, its interior and its turret between
// opaque and blended shader techniques, and then sets their alpha.

#define VEHICLE_EXPANDS_MATERIAL_RELEASE
#define VEHICLE_FORWARDS_TO_RENDERER
#define VEHICLE_TESTS_POINTERS
#include "Vehicle.h"

extern "C" int strcmp(const char *left, const char *right);

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;
}

typedef glitch::video::detail::IMaterialParameters<
    glitch::video::CMaterial, glitch::ISharedMemoryBlockHeader<glitch::video::CMaterial> > MaterialParameters;

// Three stand-ins: with an explicit instance GCC expands these members later than the inline ones around them, which decides
// the order of the blocks. The match needs each of the three; what stood for them in the original file is not known.
template glitch::collada::CResFile *boost::intrusive_ptr<glitch::collada::CResFile>::operator->() const;

template boost::intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template boost::intrusive_ptr<glitch::video::CMaterial> &boost::intrusive_ptr<glitch::video::CMaterial>::operator=(const intrusive_ptr &other);

void Vehicle::setTransparent(bool transparent, float alpha)
{
    const char *technique;
    const char *bodyTechnique;
    const char *interiorTechnique;
    if (transparent) {
        alpha = clamp(alpha, 0.0f, 1.0f);
        technique = "L1_----_Al_----_----_----_Dm";
        bodyTechnique = "BodyFade";
        interiorTechnique = "InteriorFade";
    } else {
        alpha = 1.0f;
        technique = "L1_----_----_----_----_----_----";
        bodyTechnique = "Body";
        interiorTechnique = "Interior";
    }
    glitch::collada::CSceneNode *const node = static_cast<glitch::collada::CSceneNode *>(sceneNode.get());
    glitch::collada::CSceneNode *const turret =
        turretWeapon ? static_cast<glitch::collada::CSceneNode *>(turretWeapon->sceneNode.get()) : 0;

    if (isTransparent != transparent) {
        for (int i = 0; i < node->getMaterialCount(); ++i) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(i);
            // Fitted type: the pointer is read as an integer, which adds no test. GCC then cannot tell that the release behind
            // "continue" gets a pointer that is not null, and retail keeps that null test.
            const unsigned int tested = *reinterpret_cast<const unsigned int *>(&material);
            // The two ways to read the pointer, get() and operator->(), are fitted too: with one way for both the code differs.
            if (!tested || strcmp(material.get()->getName(), "shadows") == 0
                || strcmp(material->getName(), "shadows_alpha") == 0)
                continue;
            // Fitted test: GCC removes it. It lowers the estimated frequency of the technique block, which decides the order
            // of the cold blocks.
            if (material) {
                const unsigned char id = material->getTechniqueID(technique);
                if (id != 255)
                    material->technique = id;
            }
        }
        if (unknown_568) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = unknown_568->getMaterial(0);
            if (material) {
                unsigned char id = material->getTechniqueID(bodyTechnique);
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
                unsigned char id = material->getTechniqueID(interiorTechnique);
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
                unsigned char id = material->getTechniqueID(bodyTechnique);
                if (id != 255) {
                    material->technique = id;
                } else {
                    id = material->getTechniqueID(technique);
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
                const unsigned short id = material->getParameterID("Object_Alpha", 0);
                if (id != 0xffff)
                    reinterpret_cast<MaterialParameters *>(material.operator->())->setParameter<float>(id, 0, alpha);
            }
        }
    }
    if (turret) {
        for (int i = 0; i < turret->getMaterialCount(); ++i) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = turret->getMaterial(i);
            if (material) {
                const unsigned short id = material->getParameterID("Object_Alpha", 0);
                if (id != 0xffff)
                    reinterpret_cast<MaterialParameters *>(material.operator->())->setParameter<float>(id, 0, alpha);
            }
        }
    }
}
