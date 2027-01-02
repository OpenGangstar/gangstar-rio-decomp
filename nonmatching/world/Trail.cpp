// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished parts of src/game/world/Trail.cpp, which holds the declarations.
// Trail::Update() at 0x465364: 2 of 132 words differ, the compare and branch of the loop that ages the points (+0x84):
// retail compares the number of points with the index, GCC the index with the number.
// The order of the blocks needs two things: the test of the index count is a bool helper that is expanded late, so that
// its success counts as 39%, and the operator-> of the mesh is shared with the rest of the file (explicit instance).
// Round 12, six attempts: forms of the visible flag and the loop (36); helpers for the test, the vertices and the count
// (10); explicit instances of operator-> (15); both together (48); helpers that hold the loop or the range (45); the
// helper below with the index count as a result (48). Written into Update() itself, the loop has retail's compare, but
// then the test is expanded too early. Next: the same helper with the operands of the loop's test exchanged.
#include "../../src/game/world/Trail.cpp"

template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;

// Ages the points and counts the leading live ones. Returns whether there is a segment to draw.
__attribute__((used)) inline bool Trail::agePoints(int &activeIndexCount)
{
    activePointCount = 0;
    for (int i = 0; i < trailPointCount; ++i) {
        points[i].remainingLife = glitch::core::max_(points[i].remainingLife - 1, 0);
        if (points[i].remainingLife <= 0)
            break;
        ++activePointCount;
    }
    activeIndexCount = (activePointCount - 1) * 6;
    return activeIndexCount > 0;
}

// Sets the drawn index range and fades the alpha of each vertex pair with the remaining life. The node is hidden
// without a live pair.
void Trail::Update()
{
    int activeIndexCount;
    bool visible = false;
    if (agePoints(activeIndexCount)) {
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
