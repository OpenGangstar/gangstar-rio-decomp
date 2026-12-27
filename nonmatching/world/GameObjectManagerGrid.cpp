// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// initGrid has the right size, but 32 of 153 words differ from +0x28: retail puts the empty column
// at sp+8 and the empty cell at sp+20 (reversed here), uses mla at +0x70 and swaps three compares.

#define GAME_LIBRARY_CONTAINERS
#include "../../src/game/world/GameObjectManager.h"

void GameObjectManager::initGrid(const glitch::core::rect<float> &area, int rowCount, int columnCount)
{
    gridArea = area;
    grid.resize(columnCount);
    for (int i = 0; i < grid.size(); ++i)
        grid[i].resize(rowCount);
}
