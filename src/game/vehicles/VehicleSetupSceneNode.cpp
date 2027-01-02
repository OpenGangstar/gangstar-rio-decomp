// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 101 words of Vehicle::setupSceneNode() differ.
//
// Vehicle::setupSceneNode finds the nodes and textures of a new pooled model once, so that
// grabSceneNode can take them from the cache. The shape of the texture search is adapted from Miami
// Vindication. The calls of getAbsoluteFilename are what remains of removed messages.

#define VEHICLE_INLINES_TEXTURE_COPY
#include "Vehicle.h"

namespace glitch {
namespace video {
class ITexture : public IReferenceCounted {};

// Names inferred.
struct SImage {
    unsigned char unknown_00[8];
    const char *fileName;
};

struct SSampler {
    SImage *image;
};
}

namespace collada {
struct SMaterialParameter {
    unsigned char unknown_00[8];
    int type;
    unsigned char unknown_0c[8];
    video::SSampler **sampler;
};

struct SMaterial {
    unsigned char unknown_00[16];
    int parameterCount;
    SMaterialParameter *parameters;
};
}
}

glitch::video::CTextureManager *GetTextureManager();

// The root node of a loaded model.
class RootSceneNode : public ISceneNode {
public:
    unsigned char unknown_0fc[40];
    glitch::collada::CColladaDatabase database;
    unsigned char unknown_128[36];
    struct {
        unsigned char unknown_00[8];
        CCarMorphingMesh *mesh;
    } *morphing;
};

// Positions in the cache, which grabSceneNode reads as a VehicleNodeCache.
enum {
    NODE_MORPHING_MESH = 0,
    NODE_DOOR_ANIMATORS = 1,
    NODE_DOOR_DUMMIES = 5,
    NODE_SEAT_DUMMIES = 9,
    NODE_TEXTURE = 13,
    NODE_DAMAGE_TEXTURE = 14,
    NODE_SKIN = 15,
    NODE_SHADOW = 16,
    NODE_EFFECTS_PARENT = 18,
    NODE_TURRET_PARENT = 23
};

static const int PARAMETER_SAMPLER = 13;

ISceneNode *Vehicle::setupSceneNode(int type, ISceneNode *node, int unknown, void **cache)
{
    ISceneNode *const result = LevelObject::setupSceneNode(type, node, unknown, cache);
    RootSceneNode *const root = static_cast<RootSceneNode *>(node);
    if (unknown_700)
        cache[NODE_MORPHING_MESH] = root->morphing->mesh;
    boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator> animator;
    for (int i = 0; i < doorCount; ++i) {
        cache[NODE_DOOR_DUMMIES + i] = root->getSceneNodeFromUID(DoorsAndSeats::getInstance()->getDoorDummy(doorsAndSeatsIndex, i)).get();
        if (*DoorsAndSeats::getInstance()->getAnimationFile(doorsAndSeatsIndex, i)) {
            animator = glitch::collada::CColladaDatabase::constructAnimator(
                DoorsAndSeats::getInstance()->getAnimationFile(doorsAndSeatsIndex, i), 0);
            animator->getTimelineController()->setLoop(false);
            animator->getTimelineController()->setCurrentTime(animator->getTimelineController()->endTime);
            root->addAnimator(animator);
            cache[NODE_DOOR_ANIMATORS + i] = animator.get();
        }
    }
    for (int i = 0; i < seatCount; ++i)
        cache[NODE_SEAT_DUMMIES + i] = root->getSceneNodeFromUID(DoorsAndSeats::getInstance()->getSeatDummy(doorsAndSeatsIndex, i)).get();
    cache[NODE_SKIN] = root->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
    shadowNode = 0;
    ISceneNode *const shadow = shadowNode = root->getSceneNodeFromUID("shadow-node").get();
    if (shadow)
        shadow->getParent()->slot_0d4(1);
    cache[NODE_SHADOW] = shadow;
    cache[NODE_EFFECTS_PARENT] = root->getSceneNodeFromUID("dummy_p_smoke_00-node").get();
    cache[NODE_TURRET_PARENT] = root->getSceneNodeFromUID("dummy_weapon_00-node").get();
    unknown_6c8 = true;
    root->database.file.operator->();  // only the check of the pointer remains in retail
    const glitch::collada::SMaterial *material = root->database.getMaterial("car_texture");
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    if (material) {
        for (int i = 0; i < material->parameterCount; ++i) {
            const glitch::collada::SMaterialParameter &parameter = material->parameters[i];
            if (parameter.type == PARAMETER_SAMPLER && *parameter.sampler) {
                texture = GetTextureManager()->getTexture((*parameter.sampler)->image->fileName, 0);
                break;
            }
        }
    } else {
        root->database.getAbsoluteFilename();
    }
    boost::intrusive_ptr<glitch::video::ITexture> damageTexture;
    material = root->database.getMaterial("car_texture_damage");
    if (material) {
        for (int i = 0; i < material->parameterCount; ++i) {
            const glitch::collada::SMaterialParameter &parameter = material->parameters[i];
            if (parameter.type == PARAMETER_SAMPLER && *parameter.sampler) {
                damageTexture = GetTextureManager()->getTexture((*parameter.sampler)->image->fileName, 0);
                break;
            }
        }
    } else {
        root->database.getAbsoluteFilename();
    }
    if (!texture.get())
        root->database.getAbsoluteFilename();
    if (!damageTexture.get())
        root->database.getAbsoluteFilename();
    cache[NODE_TEXTURE] = texture.get();
    cache[NODE_DAMAGE_TEXTURE] = damageTexture.get();
    return result;
}
