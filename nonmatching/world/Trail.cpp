// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished parts of src/game/world/Trail.cpp, which holds the declarations.
#include "../../src/game/world/Trail.cpp"

// Trail::Update() at 0x465364: 524 bytes, retail 528. The same operations, but retail
// places the path without a live pair before the vertex loop.
// Ages the points, counts the leading live ones, sets the drawn index range and fades the
// alpha of each vertex pair with the remaining life. The node is hidden without a live pair.
void Trail::Update()
{
    activePointCount = 0;
    for (int i = 0; i < trailPointCount; ++i) {
        points[i].remainingLife = glitch::core::max_(points[i].remainingLife - 1, 0);
        if (points[i].remainingLife <= 0)
            break;
        ++activePointCount;
    }

    const int activeIndexCount = (activePointCount - 1) * 6;
    bool visible = false;
    if (activeIndexCount > 0) {
        mesh->setRange(activeIndexCount, 0, vertexCount);
        glitch::video::SMapBufferWrite mapped(vertexBuffer, glitch::video::EBMA_WRITE);
        TrailVertex *vertices = static_cast<TrailVertex *>(mapped.data);
        for (int i = 0; i < trailPointCount; ++i) {
            const unsigned char alpha = static_cast<int>(
                color.a * (static_cast<float>(points[i].remainingLife) / trailLifetime));
            vertices[i * 2].color.a = alpha;
            vertices[i * 2 + 1].color.a = alpha;
        }
        visible = true;
    }
    meshSceneNode->setVisible(visible);
}
