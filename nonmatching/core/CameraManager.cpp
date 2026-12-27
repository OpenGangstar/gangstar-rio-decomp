// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-early-inlining
// Unfinished functions of src/game/core/CameraManager.cpp.

#include "../../src/game/core/CameraManager.h"

// Differs in 8 of 42 words when intrusive_ptr_add_ref is inlined as in retail: retail keeps the
// scene manager in r6 and also saves r6, while GCC picks r4. Here the call stays out of line.
void CameraManager::setCinematicCameraNode(glitch::scene::ICameraSceneNode *node)
{
    if (node) {
        node->updateAbsolutePosition(false);
        cinematicCamera->setCameraNode(node);
    } else {
        Application::GetInstance()->device->sceneManager->setActiveCamera(sceneCamera);
    }
}
