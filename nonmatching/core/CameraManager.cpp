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

// Differs in 8 of 111 words from +0x10c: retail loads the parts of the second end point in the
// order X, Y, Z, this build in the order Y, Z, X.
// Unit vector between two points in the horizontal plane.
static inline vector3df getHeading(const vector3df &to, const vector3df &from)
{
    vector3df heading(to.X - from.X, to.Y - from.Y, 0.0f);
    float length = heading.X * heading.X + heading.Y * heading.Y + heading.Z * heading.Z;
    if (length != 0.0f) {
        length = 1.0f / sqrtf(length);
        heading.X *= length;
        heading.Y *= length;
        heading.Z *= length;
    }
    return heading;
}

// Draws the camera heading in green and an up marker in red above the player.
void CameraManager::debug(glitch::video::IVideoDriver *)
{
    vector3df playerPosition = Player::s_player->GetPosition();
    sceneCamera->getPosition();
    const vector3df heading = getHeading(sceneCamera->getTarget(), sceneCamera->getPosition());
    vector3df start(playerPosition.X, playerPosition.Y, playerPosition.Z + 200.0f);
    GS3DStuff::draw3DLineBuffered(start, start + heading * 100.0f, glitch::video::SColor(255, 0, 255, 0));
    GS3DStuff::draw3DLineBuffered(start, start + vector3df(0.0f, 0.0f, 100.0f),
                                  glitch::video::SColor(255, 255, 0, 0));
}
