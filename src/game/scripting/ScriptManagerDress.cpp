// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Changes the clothes of the main character in the running cinematic.
#include "ScriptManager.h"

bool ScriptManager::dressMainCharacter(const char *category, const char *module)
{
    bool dressed = false;
    for (unsigned int i = 0; i < gCineMeshes.size(); ++i) {
        const CineMeshMapping &mapping = gCineMeshes[i];
        if (mapping.target && mapping.isMainCharacter) {
            glitch::collada::CModularSkinnedMeshSceneNode *mesh = GetModularSkinMesh(mapping.target);
            if (mesh) {
                int categoryId = mesh->getCategoryId(category);
                int moduleId = mesh->getModuleId(module);
                if (categoryId >= 0 && moduleId >= 0)
                    mesh->setCategoryModule(categoryId, moduleId, true);
            }
            dressed = true;
        }
    }
    return dressed;
}
