// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-tree-copyrename
// initGrid has the right size, but 7 of 153 words differ from +0x6c: retail uses mla for the new end
// of the columns, loads the first cell of the empty column into two registers at +0xd4 and has the
// other operand order in two compares of the second loop. An inline function for the columns gives
// the stack order of retail for the two empty values.
// Also tried: iterators, other loop counters, explicit empty values, wrappers around each part, pairs of
// optimization flags and limits on the size of functions.

#define GAME_LIBRARY_CONTAINERS
#define GAME_POINTER_DESTROY_LOOP
#include "../../src/game/world/GameObjectManager.h"

static inline void setColumnCount(std::vector<std::vector<Cell> > &grid, int count) // Name inferred.
{
    grid.resize(count);
}

void GameObjectManager::initGrid(const glitch::core::rect<float> &area, int rowCount, int columnCount)
{
    const size_t rows = rowCount;
    gridArea = area;
    setColumnCount(grid, columnCount);
    for (int i = 0; i < grid.size(); ++i)
        grid[i].resize(rows);
}
