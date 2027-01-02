// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// The cells in which the game looks up its objects.

#define GAME_LIBRARY_CONTAINERS
#define GAME_POINTER_DESTROY_LOOP // Gives the mla at +0x6c.
#include "GameObjectManager.h"

// Retail has a shared copy of this member (0x5e0e90), because other functions of the original file call it too.
// Without the instance, GCC expands the member in resize() early. The end of the column then gets its number before the
// new end, and the compares in the loop that destroys the surplus cells have swapped operands.
template size_t std::vector<Cell>::size() const;

// Gives the stack order of retail for the two empty values. Name inferred.
static inline void setColumnCount(std::vector<std::vector<Cell> > &grid, int count)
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
