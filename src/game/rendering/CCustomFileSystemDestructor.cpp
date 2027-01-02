// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-tree-copy-prop
// -fno-tree-copy-prop is fitted and stands for something in retail's source that is not known: without it 1 of the 43
// words of CCustomFileSystem::~CCustomFileSystem() differs.
// Separate from CCustomFileSystem.cpp: the additional flag only reproduces the operand order
// of one compare in the expanded list of folders.

#include "CCustomFileSystem.h"

CCustomFileSystem::~CCustomFileSystem()
{
}
