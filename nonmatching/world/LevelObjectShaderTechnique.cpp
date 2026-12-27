// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=446
// Not matching: 2280 bytes, retail 2340. The two parameters stand for the inlining limit of the large source file, as in
// CStreamTextureManagerLightmap.cpp. Retail calls operator-> of the material 16 times and expands all eight cold copies
// of operator-> of the renderer; here the eighth stays a call. One step later the unused body is dropped, and the freed
// allowance expands one copy of the material's operator as well. Everything else agrees.
// Separate from LevelObject.cpp because only this function needs the complete material declarations.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include "../../src/game/world/LevelObject.h"

extern "C" int strcmp(const char *left, const char *right);

namespace glitch {
namespace video {

class CMaterialRenderer : public IReferenceCounted {
public:
    unsigned char getTechniqueID(const char *name) const;
    const char *getName() const { return name; }

private:
    const char *name;
};

// The retail functions have no symbols (0x386c78 and 0x386c40); their names are inferred.
__attribute__((visibility("hidden"))) int lowerReferences(const CMaterial *material, int amount);
__attribute__((visibility("hidden"))) int raiseReferences(const CMaterial *material, int amount);

class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;
    void grab() const { raiseReferences(this, 1); }

    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
    unsigned char getTechnique() const { return technique; }
    void setTechnique(unsigned char id) { technique = id; }

    unsigned char technique;
};

// Two references remain when only the root scene node still shares the material.
inline void intrusive_ptr_release(CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (lowerReferences(material, 1) == 0)
    {
        material->~CMaterial();
        operator delete(material);
    }
}

typedef boost::intrusive_ptr<CMaterial> MaterialPointer;

}

namespace collada {

struct SCollada {
    unsigned char unknown_00[100];
    int materialCount;
};

struct SColladaHeader {
    unsigned char unknown_00[32];
    SCollada *collada;
};

class CResFile : public IReferenceCounted {
public:
    unsigned char unknown_08[8];
    SColladaHeader *header;
};

class CRootSceneNode : public scene::ISceneNode {
public:
    int getMaterialTotal() const { return file->header->collada->materialCount; } // Name inferred.

private:
    unsigned char unknown_fc[0x124 - 0xfc];
    boost::intrusive_ptr<CResFile> file;
};

}
}


// Exchanges the techniques for one and two lights ("L1" and "L2") of all multilight materials.
void LevelObject::updateShaderTechnique(glitch::collada::CRootSceneNode *root, bool inside)
{
    if (!root)
        return;
    for (int i = 0; i < root->getMaterialTotal(); ++i) {
        glitch::video::MaterialPointer material = root->getMaterial(i);
        if (material && material->renderer && material->renderer->getName()
            && strcmp(material->renderer->getName(), "Multilight-fx") == 0) {
            const unsigned char technique = material->getTechnique();
            if (inside) {
                if (material->renderer->getTechniqueID("L1_----_----_----_----_----_----") == technique)
                    material->setTechnique(material->renderer->getTechniqueID("L2_----_----_----_----_----_----"));
                if (material->renderer->getTechniqueID("L1_----_----_----_Nm_----_----") == technique)
                    material->setTechnique(material->renderer->getTechniqueID("L2_----_----_----_Nm_----_----"));
                if (material->renderer->getTechniqueID("L1_----_At_----_Nm_----_----") == technique)
                    material->setTechnique(material->renderer->getTechniqueID("L2_----_At_----_Nm_----_----"));
                if (material->renderer->getTechniqueID("L1_----_Al_----_Nm_----_----") == technique)
                    material->setTechnique(material->renderer->getTechniqueID("L2_----_Al_----_Nm_----_----"));
            } else {
                if (material->renderer->getTechniqueID("L2_----_----_----_----_----_----") == technique)
                    material->setTechnique(material->renderer->getTechniqueID("L1_----_----_----_----_----_----"));
                if (material->renderer->getTechniqueID("L2_----_----_----_Nm_----_----") == technique)
                    material->setTechnique(material->renderer->getTechniqueID("L1_----_----_----_Nm_----_----"));
                if (material->renderer->getTechniqueID("L2_----_At_----_Nm_----_----") == technique)
                    material->setTechnique(material->renderer->getTechniqueID("L1_----_At_----_Nm_----_----"));
                if (material->renderer->getTechniqueID("L2_----_Al_----_Nm_----_----") == technique)
                    material->setTechnique(material->renderer->getTechniqueID("L1_----_Al_----_Nm_----_----"));
            }
        }
    }
}
