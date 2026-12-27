// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-fre -fira-coalesce
// MenuMgr::LoadFlash, apart from MenuMgr.cpp because it needs a fuller vector. The layout is that of MenuMgr.cpp.
// Two flags are fitted: -fno-tree-fre keeps the repeated block that computes the allocation size, and -fira-coalesce
// keeps the grown length and its limit in one register.
#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

class MenuMgr;

class MenuFlash {
public:
    MenuFlash(MenuMgr &menu, const char *name, const char *file);
    virtual ~MenuFlash();
    void RegisterFlushTextCallback();

private:
    unsigned char unknown_04[276];
};

struct SwfInfo {
    const char *name;
    const char *file;
};

class MenuMgr {
public:
    void LoadFlash(unsigned int count, SwfInfo *files);

private:
    unsigned char unknown_00[164];
    std::vector<MenuFlash *, GameAllocator<MenuFlash *> > flashes;
};

void MenuMgr::LoadFlash(unsigned int count, SwfInfo *files)
{
    for (unsigned int i = 0; i < count; ++i) {
        flashes.push_back(new ("../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp", 627, 1)
                              MenuFlash(*this, files[i].name, files[i].file));
        flashes[i]->RegisterFlushTextCallback();
    }
}
