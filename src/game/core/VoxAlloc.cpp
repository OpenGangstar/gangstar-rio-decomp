// Allocation hooks that the Vox sound engine calls.

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int type);

namespace vox {
enum VoxMemHint {
    VOX_MEM_HINT_DEFAULT
};
}

void *VoxAlloc(unsigned int size, const char *file, const char *, int line)
{
    return CustomAlloc(size, file, line, 0);
}

void *VoxAlloc(unsigned int size, vox::VoxMemHint, const char *file, const char *, int line)
{
    return CustomAlloc(size, file, line, 0);
}

void *VoxAlloc(unsigned int size, vox::VoxMemHint)
{
    return CustomAlloc(size);
}

void *VoxAlloc(unsigned int size)
{
    return CustomAlloc(size, "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Utils/Memory.cpp", 1555, 0);
}
