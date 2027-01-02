// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 182 words of LevelObject::Load() differ.
// The order of the cold blocks needs -fno-early-inlining: retail seems to have inlined the pointer
// and singleton functions only in the later inlining pass.
// Adapted in part from the Miami Vindication reconstruction of the same function. Partial layouts;
// members named unknown_ and most other member names are inferred.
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

// Positions are integers and rotations are fractions of the largest integer.
void LevelObject::Load(const Structs::GameObjectBasic &data, CColladaFactory *)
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
