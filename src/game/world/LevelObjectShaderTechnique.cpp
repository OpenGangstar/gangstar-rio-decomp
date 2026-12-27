// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=764
// The two parameters are fitted. They stand for the inlining limit of the large source file: retail calls operator->
// of the material 16 times and expands all copies of operator-> of the renderer.
// Separate from LevelObject.cpp because only this function needs the complete material declarations.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include "LevelObject.h"

extern "C" char *strstr(const char *text, const char *pattern);

typedef glitch::core::vector3d<float> Vector3;
using glitch::collada::CColladaFactory;

namespace boost {
// Not inlined in this function.
template <>
intrusive_ptr<glitch::scene::ISceneNode> &
intrusive_ptr<glitch::scene::ISceneNode>::operator=(const intrusive_ptr<glitch::scene::ISceneNode> &other);
}

inline CLightFactory *CLightFactory::getInstance()
{
    static CLightFactory sLightFactory(false);
    return &sLightFactory;
}

class CLightFactoryVBO : public CLightFactory {
public:
    static CLightFactoryVBO *getInstance();
};

CColladaFactory *GetFactoryFromName(const char *name);

struct MetatypeInfo {
    int unknown_00[4];
    int spawnType;
};

class GameObjectManager {
public:
    int GetMetatypeFromName(const char *name);
    int GetLodProfileFromName(const GameString &name) const;
    boost::intrusive_ptr<glitch::scene::ISceneNode> setupAndConstruct(int metatype, const Structs::GameObjectBasic &data,
                                                                      CColladaFactory *factory);
};

// The body of a caller that matches in LevelObjectLoad.cpp. It emits no code here. In the source file of retail it
// uses inline functions of the pointers as well, and so decides where the inliner stops in updateShaderTechnique().
extern inline __attribute__((gnu_inline, used)) void LevelObject::Load(const Structs::GameObjectBasic &data, CColladaFactory *)
{
    name.assign(data.unknown_04);
    setFrameActions(data.unknown_1c);
    setMapIcon(data.unknown_2c);
    flags = data.unknown_18;
    setMetatype(manager->GetMetatypeFromName(name.c_str()));
    lodGroup = manager->GetLodProfileFromName(data.unknown_28);

    CColladaFactory *factory = GetFactoryFromName(data.unknown_30.c_str());
    if (factory == CLightFactoryVBO::getInstance()) {
        CLightFactoryVBO::getInstance()->unknown_05 = false;
        CLightFactoryVBO::getInstance()->unknown_05 = false;
        const char *prefixes[] = {"car_", "boat_", "bike_", "heli_", "char_main_", "atv", "bus", "planesss", "tank"};
        for (int i = 0; i < 9; ++i) {
            const char *match = strstr(data.unknown_30.c_str(), prefixes[i]);
            if (match && (data.unknown_30.compare(match) == 0 || match[-1] == '/')) {
                CLightFactoryVBO::getInstance()->unknown_05 = true;
                factory = CLightFactoryVBO::getInstance();
            }
        }
    }
    sceneNode = manager->setupAndConstruct(metatype, data, factory);
    SetPosition(Vector3(data.unknown_38[2], data.unknown_38[3], data.unknown_38[4]));
    SetRotation(glitch::core::quaternion(data.unknown_38[7] / 2147483647.0, data.unknown_38[8] / 2147483647.0,
                                         data.unknown_38[9] / 2147483647.0, data.unknown_38[6] / 2147483647.0));
    if (sceneNode) {
        sceneNode->setScale(Vector3(1.0f, 1.0f, 1.0f));
        sceneNode->setVisible((flags & (FLAG_VISIBLE | FLAG_ENABLED)) == (FLAG_VISIBLE | FLAG_ENABLED));
        sceneNode->updateAbsolutePosition(false);
        setLodNodes();
    }
    setSpawnType(metatypeInfo->spawnType);
    if (factory == CLightFactory::getInstance())
        CLightFactory::getInstance()->unknown_05 = false;
}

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
