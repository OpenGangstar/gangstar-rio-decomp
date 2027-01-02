// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// NONMATCHING: initGrid has the right size, but 2 of 153 words differ: the two compares of "first != last" in the
// loop that destroys the surplus cells of a column (+0x1b0 and +0x1d8) have their operands swapped. GCC orders the
// operands of a compare by the numbers of their SSA names. Here the end of the column is number 38, given when size()
// reads it, and the new end is 47 (dump uncprop); in retail the end must have the higher number.
// The loop over pointers (GAME_POINTER_DESTROY_LOOP) gives the mla at +0x6c. The inline function for the columns
// gives the stack order of retail for the two empty values. Tried: wrappers around each part and around both, types
// of the counts and of the loop counter, explicit empty values, forms of resize, erase and the destroying loop in
// the container header, and single optimization flags.
// Round 8: a scratch copy with the original headers of libstdc++ 4.4.3 gives the same 612 bytes with the same two
// swapped compares, so the containers are right and the cause is in initGrid() itself. Nine forms of its loop, three
// of Cell and five single flags do not change them. Three attempts in round 8.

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
