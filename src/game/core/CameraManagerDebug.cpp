// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 7 of the 111 words of CameraManager::debug() differ.
// Debug drawing of src/game/core/CameraManager.cpp. Retail builds this function without early
// inlining of the vector operators.

#include "CameraManager.h"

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
