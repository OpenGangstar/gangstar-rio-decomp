namespace glf {
enum MemHint { MemHint_Unknown = 0 };
}

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

void *GlfAlloc(unsigned int size, glf::MemHint)
{
    return CustomAlloc(size);
}

void *GlfAlloc(unsigned int size)
{
    return CustomAlloc(size, "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Utils/Memory.cpp", 1641, 0);
}
