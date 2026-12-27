// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// This function has a file of its own because it needs the body of intrusive_ptr_add_ref, which
// the other functions of the class call out of line.
#include "CameraManager.h"

// The retail function has no symbol (0x386c40); its name is inferred.
__attribute__((visibility("hidden"))) int raiseReferences(int *references, int amount);

namespace glitch {

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object)
{
    raiseReferences(&object->references, 1);
}

}

// Hands the camera node of a cutscene to the cinematic camera. Without a node the camera of the
// scene becomes active again.
void CameraManager::setCinematicCameraNode(glitch::scene::ICameraSceneNode *node)
{
    if (node)
        node->updateAbsolutePosition(false);
    else
        Application::GetInstance()->device->sceneManager->setActiveCamera(sceneCamera);
    cinematicCamera->setCameraNode(node);
}
