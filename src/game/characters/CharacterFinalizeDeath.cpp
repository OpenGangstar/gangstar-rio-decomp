// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define MATERIAL_DESTROYED_DIRECTLY
#include "CharacterInternal.h"

extern "C" char *strstr(const char *text, const char *part);

// Name inferred. "used" makes GCC expand it only after it has estimated the branches, as in retail.
// Stand-in for callers elsewhere in the retail file: without used Character::finalizeDeath does not match.
__attribute__((used)) inline bool contains(const char *text, const char *part)
{
    if (strstr(text, part))
        return true;
    return false;
}

void Character::finalizeDeath()
{
    stateFlags &= ~0x1000ULL;
    stateFlags |= 0x2000ULL;
    if (b_isBloodOn)
        triggerBloodPuddle();
    glitch::video::MaterialPointer material = sceneNode.get()->getMaterial(0);
    if (material && !contains(material->getName(), "char_"))
        material = sceneNode.get()->getMaterial(1).get();
    if (material && !isCurrentPlayer()) {
        const unsigned char technique = material->renderer->getTechniqueID("L1_----_Al_----_----_----_Dm");
        if (technique != 255)
            material->technique = technique;
    }
    if (GameObjectManager::isCop(metatype) && !info->isVehicle) {
        objectFlags &= ~32;
        MiniMap *map = CHudManager::getInstance()->miniMap;
        if (map)
            map->deregisterForMapTracking(this);
    }
}
