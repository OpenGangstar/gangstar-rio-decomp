// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-tree-copy-prop
// Separate from CCustomFileSystem.cpp: the additional flag only reproduces the operand order
// of one compare in the expanded list of folders.

#include "CCustomFileSystem.h"

CCustomFileSystem::~CCustomFileSystem()
{
}
