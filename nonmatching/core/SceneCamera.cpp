// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/core/SceneCamera.cpp"

// Candidate for SceneCamera::update at 0x50967c, to be placed in
// src/game/core/SceneCamera.cpp. With operator+ written as a copy followed by three
// additions it has the retail size and differs in 5 of 59 words: registers s12
// and s14 are exchanged for the second GetPosition result and the offset's Y.
void SceneCamera::update(float)
{
    if (target) {
        if (followTarget)
            setPosition(target->GetPosition() + positionOffset);
        setLookAt(target->GetPosition() + (followTarget ? lookAtOffset : Vector3()));
    }
}

